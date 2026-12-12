"""Read-only audit of the existing Danus graph. Run with the sibling Danus venv."""
import hashlib
import json
import re
import sys
import subprocess
from collections import Counter, defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
DANUS = REPO.parent / "danus-single-wave"
PROJECT = DANUS / "runtime/projects/single-wave-uniqueness"
sys.path.insert(0, str(DANUS))
from danus.core.factgraph import parse_frontmatter
from danus.core.schema import compute_fact_id

BASE = "c74b9086b8a2f801"
LAST = "351eff8cd9067183"
CUTOFF = "2026-12-05T20:28:00"
ID = re.compile(r"[a-f0-9]{16}")


def sha(data):
    return hashlib.sha256(data).hexdigest()


def stable(value):
    return json.dumps(value, sort_keys=True, ensure_ascii=False, separators=(",", ":"))


def normalize(text):
    return " ".join(text.split())


def read_memory():
    memory = {}
    for path in sorted((PROJECT / "global_memory").glob("*.jsonl")):
        rows = [json.loads(line) for line in path.read_text().splitlines()]
        memory[path.stem] = [r for r in rows if r["timestamp_utc"] < CUTOFF]
    assert memory["verification"][-1]["id"] == LAST
    return memory


def report_index():
    reports = defaultdict(list)
    failed = []
    for path in sorted((DANUS / "runtime/verifier-home/results").glob("2026120*T*")):
        if path.name[:15] > "20261205T202759":
            continue
        result = path / "verification.json"
        if not result.is_file():
            failed.append(path.name)
            continue
        record = json.loads(result.read_text())
        reports[stable(record.get("verification_report"))].append((path.name, record.get("verdict")))
    return reports, failed


def proof_node(record, ids, reports, order):
    fid = record["fact_id"]
    path = PROJECT / "fact_graph/facts" / (fid + ".md")
    body = path.read_text()
    assert body.splitlines()[1] == "fact_id: " + fid
    assert "\nproblem_id: single-wave-uniqueness\n" in body
    header = parse_frontmatter(body)
    parents = header["predecessors"]
    assert parents == record["links"]["predecessors"]
    assert all(p in ids for p in parents)
    statement, text = body.split("\n## statement\n", 1)[1].split("\n## proof\n", 1)
    proof = text.split("\n## intuition\n", 1)[0]
    assert normalize(statement) == normalize(record["claim"]), fid
    fingerprint = compute_fact_id(problem_id=PROJECT.name, predecessors=parents,
                                  glossary_introduces=header["glossary_introduces"],
                                  statement=statement, proof=proof)
    citations = set(ID.findall(statement + "\n" + proof)).intersection(ids)
    extra = sorted(citations.difference(parents, [fid]))
    report = record["verification_report"]
    assert not report.get("gaps") and not report.get("critical_errors"), fid
    return dict(id=fid, order=order, author=record["author"], date=record["timestamp_utc"],
                review=record["id"], claim=statement.strip(), parents=parents,
                mentions=extra, hashOK=fingerprint == fid, sha256=sha(path.read_bytes()),
                external=len(header["external_refs"]), source=record["links"]["source_id"],
                runs=[name for name, verdict in reports.get(stable(report), []) if verdict == "correct"])


def structural_checks(nodes, baseline):
    by_id = {n["id"]: n for n in nodes}
    ancestors = {}
    visiting = set()

    def visit(i):
        if i in ancestors:
            return ancestors[i]
        assert i not in visiting, "cycle: " + i
        visiting.add(i)
        node = by_id[i]
        result = set(node["parents"])
        for p in node["parents"]:
            result.update(visit(p))
        node["depth"] = max([by_id[p]["depth"] + 1 for p in node["parents"]] or [0])
        ancestors[i] = result
        visiting.remove(i)
        return result

    for i in by_id:
        visit(i)
    for n in nodes:
        n["outside"] = sorted(set(n["mentions"]) - ancestors[n["id"]])
    children = Counter(p for n in nodes for p in n["parents"])
    counted = Counter(normalize(n["claim"]) for n in nodes)
    return dict(nodes=len(nodes), edges=sum(children.values()),
                roots=sum(not n["parents"] for n in nodes),
                leaves=len(nodes)-len(children), depth=max(n["depth"] for n in nodes),
                postAuthors=Counter(n["author"] for n in nodes[baseline:]),
                newEdges=sum(len(n["parents"]) for n in nodes[baseline:]),
                laterParent=sum(by_id[p]["order"] >= n["order"] for n in nodes for p in n["parents"]),
                sameClaimGroups=sum(v > 1 for v in counted.values()),
                extraMentions=sum(len(n["mentions"]) for n in nodes),
                outsideClosure=sum(len(n["outside"]) for n in nodes),
                unmatchedReports=sum(not n["runs"] for n in nodes),
                hashMismatch=[n["id"] for n in nodes if not n["hashOK"]],
                hubs=children.most_common(10))


def repo_graph(ids):
    entries = []
    # Freeze the tracked source revision. Three contemporary untracked notes
    # are included if present and individually hashed in the snapshot.
    revision = "967db3b"
    files = subprocess.check_output(["git", "ls-tree", "-r", "--name-only", revision],
                                    cwd=REPO, text=True).splitlines()
    files = [f for f in files if f in ("README.md", "InverseScattering.lean")
             or (f.startswith("notes/") and f.endswith(".md"))
             or (f.startswith("InverseScattering/") and f.endswith(".lean"))]
    extras = ["notes/" + name + ".md" for name in ("current-volume-and-nested-corrections",
              "separating-sphere-phase-rank", "spheroidal-pocket-opening-detuning")]
    proc = subprocess.Popen(["git", "cat-file", "--batch"], cwd=REPO,
                            stdin=subprocess.PIPE, stdout=subprocess.PIPE)
    for filename in sorted(files + extras):
        p = REPO / filename
        if filename in extras:
            if not p.exists():
                continue
            body = p.read_text()
        else:
            proc.stdin.write((revision + ":" + filename + "\n").encode())
            proc.stdin.flush()
            size = int(proc.stdout.readline().split()[-1])
            body = proc.stdout.read(size).decode()
            assert proc.stdout.read(1) == b"\n"
        if p.suffix == ".lean":
            deps = [m.replace(".", "/") + ".lean" for m in
                    re.findall(r"(?m)^(?:public )?import (?:all )?(InverseScattering\.[\w.]+)", body)]
        else:
            links = re.findall(r"\]\(([^)#\s]+)", body)
            deps = []
            for link in links:
                if "://" in link or not link.endswith((".md", ".lean", ".json", ".log")):
                    continue
                target = (p.parent / link).resolve()
                if target.is_relative_to(REPO) and target.is_file() and HERE not in target.parents:
                    deps.append(str(target.relative_to(REPO)))
        entries.append(dict(file=filename, tracked=filename in files, sha256=sha(body.encode()),
                            links=sorted(set(deps)), ids=sorted(set(ID.findall(body)) & ids)))
    proc.stdin.close()
    assert proc.wait() == 0
    return entries


def main():
    memory = read_memory()
    reports, failed = report_index()
    ledger = memory["verification"]
    good = [r for r in ledger if r["verdict"] == "correct"]
    assert all(r["fact_id"] and not r["write_error"] for r in good)
    ids = {r["fact_id"] for r in good}
    assert len(ids) == len(good)
    nodes = [proof_node(row, ids, reports, k) for k, row in enumerate(good, 1)]
    baseline = next(n["order"] for n in nodes if n["id"] == BASE)
    stats = structural_checks(nodes, baseline)
    stats["records"] = {k: len(v) for k, v in memory.items()}
    stats["baseline"] = baseline
    stats["memorySha256"] = {k: sha(stable(v).encode()) for k, v in memory.items()}
    stats["unsuccessfulRuns"] = failed
    stats["runReports"] = sum(map(len, reports.values()))
    failures = []
    for row in ledger:
        if row["verdict"] == "correct":
            continue
        report = row["verification_report"]
        failures.append(dict(id=row["id"], date=row["timestamp_utc"], author=row["author"],
                             claim=row["claim"], report=report, parents=row["links"]["predecessors"],
                             runs=[n for n,v in reports.get(stable(report),[]) if v==row["verdict"]]))
    history = {k: memory[k] for k in ("dead_end", "counterexample", "obstacle", "plan")}
    repo = repo_graph(ids)
    reviews = {r["id"]: r["verification_report"] for r in good}
    for n in nodes:
        n["summary"] = reviews[n["review"]].get("summary", "")
    data = dict(stats=stats, nodes=nodes, failures=failures, history=history, repo=repo)
    # A direct script import lets the graph open from a local file without a web server.
    (HERE / "graph.js").write_text("const snapshot = " + stable(data).replace(str(REPO.parent.parent), "$RESEARCH") + ";\n")
    print(json.dumps({k:v for k,v in stats.items() if k not in ("memorySha256","unsuccessfulRuns")}, indent=2)[:2500])
    print("repo", len(repo), "review folders without final report", len(failed))
    print("no matching report for rejection", sum(not n["runs"] for n in failures))


if __name__ == "__main__":
    main()
