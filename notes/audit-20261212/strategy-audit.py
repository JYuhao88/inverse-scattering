"""Replay declared and textual dependencies through the frozen R78 checkpoint.
No inference of theorem validity from signatures, and no native graph changes.
Run from this folder with the sibling Danus environment.
"""
import collections, hashlib, json, re
from graphlib import TopologicalSorter, CycleError
from pathlib import Path

here = Path(__file__).resolve().parent
project = here.parents[2] / "danus-single-wave/runtime/projects/single-wave-uniqueness"
end = "6099ff578ad77f19"
def records(name):
    src = (here / (name+".js")).read_text()
    return json.loads(src.split(" = ",1)[1].rstrip(";\n"))
rows = records("graph")["nodes"] + records("round")["nodes"]
rows = rows[:[n["review"] for n in rows].index(end)+1]
data = {n["id"]:n for n in rows}
assert len(data)==len(rows)==2575
index = {n["id"]:i for i,n in enumerate(rows)}
ledger = []
with (project/"global_memory/verification.jsonl").open() as f:
    for line in f:
        obj=json.loads(line)
        if obj.get("fact_id") in data and obj["id"]==data[obj["fact_id"]]["review"]:
            ledger.append(obj)
        if obj["id"]==end: break
assert set(r["fact_id"] for r in ledger)==set(index)
declared = {}
extended = {}
missing = []
changed = []
groups = collections.defaultdict(list)
for r in ledger:
    a=r["fact_id"]
    n=data[a]
    path=project/"fact_graph/facts"/(a+".md")
    raw=path.read_bytes()
    body=raw.decode()
    if hashlib.sha256(raw).hexdigest()!=n["sha256"] or not n["hashOK"]:
        changed.append(a)
    assert r["links"]["predecessors"]==n["parents"]
    declared[a]=set(n["parents"])
    main = body.split("\n## statement\n",1)[1].split("\n## intuition\n",1)[0]
    ids=set(re.findall(r"(?<![0-9a-f])[0-9a-f]{16}(?![0-9a-f])",main,re.I))
    missing.extend((a,b) for b in ids-set(index))
    extended[a]=declared[a] | ((ids & set(data)) - {a})
    groups[re.sub(r'\s+',' ',n['claim']).strip()].append(a)
assert not changed
def check(adj):
    try:
        tuple(TopologicalSorter(adj).static_order())
        cycle=[]
    except CycleError as exc:
        cycle=exc.args[1]
    return dict(edges=sum(map(len,adj.values())),roots=sum(not v for v in adj.values()),
                cycle=cycle, forward=[(a,b) for a in sorted(adj) for b in sorted(adj[a]) if index[b]>=index[a]])
reach={}
for a in TopologicalSorter(declared).static_order():
    reach[a]=set().union(declared[a],*(reach[x] for x in declared[a]))
outsiders={a:sorted(extended[a]-reach[a]) for a in index if extended[a]-reach[a]}
counts=collections.Counter(b for a in declared for b in declared[a])
corrections = {}
for old,review,repair in [
        ("b232897859757808","70d321d5bb03bf81","036cabad74149995"),
        ("99289cbc8fafac4b","aa1c5703dc5c23a3","aa1c5703dc5c23a3")]:
    descendants = [k for k in index if old in reach[k]]
    corrections[old] = dict(review=review,repair=repair,
        graph_descendants=len(descendants),
        also_reaching_repair=sum(repair in reach[k] or k==repair for k in descendants),
        direct_children=sorted(k for k in index if old in declared[k]))
out=dict(corrections=corrections,through=end,nodes=len(rows),changed=changed,verified_ledger_links=len(ledger),
         declared=check(declared),including_mentioned_ids=check(extended),
         omitted_parents_outside_closure=outsiders,unknown_ids=sorted(missing),
         duplicate_statements=[v for v in groups.values() if len(v)>1],
         hubs=sorted(counts.items(),key=lambda x:(-x[1],x[0]))[:12])
(here/"strategy-through-78.json").write_text(json.dumps(out,indent=2,ensure_ascii=False)+"\n")
print({k: v if k in ["nodes","changed","verified_ledger_links","declared","including_mentioned_ids"] else len(v) for k,v in out.items()})
