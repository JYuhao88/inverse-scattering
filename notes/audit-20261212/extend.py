"""Reconcile the bounded audit follow-up with receipts and the native ledger."""
import json
import re

from rebuild import HERE, LAST, PROJECT, REPO, ID, sha, proof_node, stable, structural_checks

END = "0e02bd7967cd9f13"
RUNS = REPO / "experiments/danus/signed-runs"


def main():
    base = json.loads((HERE/"graph.js").read_text().removeprefix("const snapshot = ").rstrip(";\n"))
    ledger = [json.loads(line) for line in (PROJECT/"global_memory/verification.jsonl").read_text().splitlines()]
    keys = [r["id"] for r in ledger]
    rows = ledger[keys.index(LAST)+1:keys.index(END)+1]
    stored = {}
    for pattern in ("pivot-*/**/receipt.json", "round1-*/**/receipt.json"):
        for receipt in RUNS.glob(pattern):
            detail = json.loads(receipt.read_text())
            stored[detail["verification_id"]] = (receipt.parent, detail)
    nodes, failures = [], []
    ids = {n["id"] for n in base["nodes"]}
    for row in rows:
        archive, info = stored[row["id"]]
        raw = json.loads((archive/"verification.jsonl").read_text())
        summary = json.loads((archive/"verification.json").read_text())
        assert raw == row and row["verification_report"] == summary["verification_report"]
        assert summary["verdict"] == row["verdict"] == info["verdict"]
        assert info.get("fact_id") == row["fact_id"] and info["predecessors"] == row["links"]["predecessors"]
        path = "../../" + str(archive.relative_to(REPO))
        if row["verdict"] == "correct":
            assert not row["write_error"] and row["fact_id"] not in ids
            ids.add(row["fact_id"])
            report = {stable(summary["verification_report"]): [(info["run_id"], "correct")]}
            node = proof_node(row, ids, report, len(base["nodes"])+len(nodes)+1)
            assert node["sha256"] == sha((archive/(node["id"]+".md")).read_bytes()) and node["hashOK"]
            node.update(archive=path, summary=summary["verification_report"]["summary"])
            nodes.append(node)
        else:
            failures.append(dict(id=row["id"], author=row["author"], date=row["timestamp_utc"],
                                 claim=row["claim"], parents=row["links"]["predecessors"],
                                 report=row["verification_report"], archive=path, runs=[info["run_id"]]))
    stats = structural_checks(base["nodes"] + nodes, len(base["nodes"]))
    assert not stats["laterParent"] and not stats["hashMismatch"]
    files = [REPO/"InverseScattering"/(stem+".lean") for stem in
             ("WallAccess", "DifferentialCore", "StationaryFactor")]
    files += [REPO/"InverseScattering.lean"]
    repo = []
    for f in files:
        body = f.read_text()
        imports = re.findall(r"(?m)^(?:public )?import (?:all )?(InverseScattering\.[\w.]+)", body)
        repo.append(dict(file=str(f.relative_to(REPO)), tracked=True, sha256=sha(f.read_bytes()),
                         links=sorted({m.replace(".", "/")+".lean" for m in imports}),
                         ids=sorted(set(ID.findall(body)) & ids)))
    data = dict(nodes=nodes, failures=failures, repo=repo, stats=stats)
    (HERE/"round.js").write_text("const followup = " + stable(data) + ";\n")
    print(stats["nodes"], "nodes,", stats["edges"], "edges,", len(nodes), "new,", len(failures), "rejections")


if __name__ == "__main__":
    main()
