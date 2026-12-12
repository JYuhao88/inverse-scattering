"""Replay check_window_dyadic's CSV with Lean's kernel. Write Lean to stdout."""
import csv
from fractions import Fraction as Q
import sys


def coord(x):
    t = x*(2**20)
    assert t.denominator == 1 and t >= 0
    return int(t)


def parse(rows, a, b, c, d):
    key = (a,b,c,d)
    if key in rows:
        u,v = rows.pop(key)
        return f"(.cell {a} {b} {c} {d} {u} {v})"
    assert b-a>1 and d-c>1
    m,n = (a+b)//2,(c+d)//2
    pieces = [parse(rows,l,r,i,j) for l,r in [(a,m),(m,b)] for i,j in [(c,n),(n,d)]]
    return "(.split\n"+"\n".join(pieces)+")"


with open(sys.argv[1]) as f:
    data = list(csv.DictReader(f))
print("""import InverseScattering.DyadicFluxCover
open InverseScattering
set_option maxHeartbeats 8000000
set_option maxRecDepth 6000""")
for s, name in [("1","positiveFlux"),("-1","negativeFlux")]:
    rows = {}
    ts = set()
    for row in data:
        if row["sigma"]!=s or row["test"]=="far":
            continue
        key = tuple(coord(Q(row[n])+(1 if n.startswith("eta") else 0))
                    for n in ("x_min","x_max","eta_min","eta_max"))
        assert key not in rows
        rows[key] = tuple(int(row[n]) for n in ("delta_norm2_lower_D","C_norm2_upper_D"))
        ts.add(int(row["T_lower_D"]))
    t, = ts
    tree = parse(rows,2**16,2**19,0,2**21)
    assert not rows
    print(f"def {name} : FluxTree := {tree}")
    print(f"theorem {name}_ok : FluxTree.check {t} {2**192} {name} 65536 524288 0 2097152 = true := by decide +kernel")
    print(f"#print axioms {name}_ok")
