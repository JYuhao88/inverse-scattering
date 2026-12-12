"""Outward integer intervals for the one-body radius 5/2 complex direction gap.

Reuses the real Gram and center sums. All perturbations are enclosed before
subtracting the value row, and the tangent cost is lowered separately.
"""
import argparse
import csv
from collections import Counter
from fractions import Fraction as F
from math import prod

import round21_radius_integer as ar

s = F(1, 100000)
h = ar.en(s)
E = ar.E + h * 200


def inflate(x, err):
    ar.demand(err.l >= 0, "negative error")
    e = ar.It(-err.h, err.h)
    return x + ar.Z(e, e)


def box(rb, ub):
    r, S, U, rho, tau, A, B, C, q, j, p = ar.radial(rb)
    z, P, dP = ar.angular(ub)
    e = ar.trig(r * (z - ar.one))
    w = (ar.one - z) * (ar.one + z)
    r2h = r.sq() * h
    eps = r2h * 101 / 100
    V = inflate(e*r + ar.center*ar.pair(q, P), eps)
    rest = E - V.sq() / S
    if rest.h < 0:
        return "value", -rest.h
    N = e.rot()*r.sq() + ar.center*ar.pair(q, dP)
    n_upper = max(abs(N.r.l), abs(N.r.h)) + max(abs(N.i.l), abs(N.i.h))
    loss = ar.It(n_upper, n_upper) * eps * (r + ar.one) * 4
    rest = rest - (w*N.sq()*2 - loss)/U
    if rest.h < 0:
        return "tangent", -rest.h
    x = e*ar.Z(r*w, z*2)*r.sq() + ar.center*ar.pair(j, P)
    y = e*ar.Z(ar.one, r*(z-ar.one))*r.sq() + ar.center*ar.pair(p, P)
    X = inflate(x, eps*(r.sq()+r*4+ar.one*2)) - V*rho
    Y = inflate(y, eps*r*(ar.one+r)*2) - tau*V
    p0 = X.sq()-rest*A
    p2 = Y.sq()-rest*C
    if p0.l>0 and p2.l>0:
        p1 = X.dot(Y)-rest*B
        if p1.l>0:
            return "linear", min(p0.l,p1.l,p2.l)
        det = p0*p2-p1.sq()
        if det.l>0:
            return "quadratic", min(p0.l,p2.l,det.l)
    return None


def certify(ledger=None):
    c = F(1001, 1000)
    partial = sum(F(ar.C[l].h, ar.S)*l*(l+1)*c**l for l in range(16))
    start = 2*ar.a*90*(ar.a**2*c/ar.b)**16*16*17/prod(range(1,32,2))
    ratio = ar.a**2*c/ar.b*F(18,16*33)
    ar.demand(ratio<1 and partial + start/(1-ratio)<100, "angular moment")
    ar.demand(ar.E.h < 8*ar.S, "real wave budget")
    print("angular moment upper <=", -(-(partial+start/(1-ratio))*100//1), "/100")
    ar.demand(2*ar.a**33 < prod(range(1,32,2))*prod(range(1,34,2)), "small j at 16")
    S0 = ar.radial((ar.b,ar.b))[1]
    ar.demand((E*S0*4).h < 140*ar.S and 140 < 144*(1-12*s)**2, "free sphere")
    print("direction bound",s,flush=True)
    stack = [((ar.b,F(12)),(F(-1),F(1)),0)]
    counts = Counter()
    minimum = {}
    if ledger:
        ledger.writerow(["depth", "i", "j", "type", "margin_lo_times_2pow48"])
    while stack:
        rb,ub,depth = stack.pop()
        result = box(rb,ub)
        if result:
            kind,margin = result
            if ledger:
                i = (rb[0]-ar.b)*(1<<depth)/(12-ar.b)
                j = (ub[0]+1)*(1<<depth)/2
                lower = margin*(1<<48)//ar.S
                ar.demand(i.denominator==j.denominator==1 and lower>0, "cell")
                ledger.writerow([depth, i, j, kind, lower])
            counts[depth,kind] += 1
            minimum[kind] = min(margin,minimum.get(kind,margin))
            continue
        ar.demand(depth<11, ("unresolved",rb,ub))
        for x in ar.split(rb):
            for y in ar.split(ub):
                stack.append((x,y,depth+1))
    ar.demand(sum(v*F(1,4**d) for (d,_),v in counts.items())==1, "coverage")
    for d in sorted({d for d,_ in counts}):
        print(d,*(counts[d,k] for k in ["value","tangent","linear","quadratic"]))
    for k,v in sorted(minimum.items()):
        ar.demand(v>0,"strict witness")
        print(k,"minimum relevant strict bound >= ", v*10**12//ar.S, "/ 10^12")
    print("certified",sum(counts.values()),"cells")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=argparse.FileType("w", encoding="utf-8"))
    args = parser.parse_args()
    certify(csv.writer(args.output, lineterminator="\n") if args.output else None)
