"""Emit or replay the 3238 dyadic witnesses for the kR <= 5/2 proof.

Use the same interpreter and directory as round21_radius_integer.py.
  python experiments/round21_radius_ledger.py --output proof.csv
  python experiments/round21_radius_ledger.py --verify proof.csv
With neither option, emit CSV to stdout. Status and diagnostics go to stderr.
All *_lo and *_hi columns are signed integer numerators over 2^bits.
At depth h, cells (i,j) start at the lower end of each original side:
 r = 449/100 + (751/100) [i,i+1]/2^h, z = -1 + 2 [j,j+1]/2^h.
The first (far) row uses r=b for the global cutoff 4 E S(b)<144.
The replay recomputes the canonical partition, including all bounds, and
checks the complete ordered table; no external numerical packages are used.
"""
import argparse
import contextlib
import csv
import sys
from collections import Counter
from fractions import Fraction as F

# The interval module prints its independently verified tail bound on import.
with contextlib.redirect_stdout(sys.stderr):
    import round21_radius_integer as ar


COLUMNS = (
    "depth", "i", "j", "type", "bits", "S_lo", "U1_lo", "E_hi",
    "four_E_S_hi", "far_margin_lo", "value_margin_lo", "tangent_margin_lo",
    "p0_lo", "p1_lo", "p2_lo", "det_lo",
)
BITS = ar.S.bit_length() - 1
ar.demand(ar.S == 1 << BITS, "dyadic lattice")


def numerators(precision, raw):
    divisor = 1 << (BITS - precision)
    return {
        key: (-(-x // divisor) if key.endswith("_hi") else x // divisor)
        for key, x in raw.items()
    }


def record(depth, i, j, label, raw, strict):
    # Keep small decimal strings without ever rounding a bound inward.
    for bits in (48, 96, BITS):
        values = numerators(bits, raw)
        if all(values[key] > 0 for key in strict):
            if label == "linear":
                ar.demand(values["p1_lo"] >= 0, "linear sign")
            return dict(depth=depth, i=i, j=j, type=label, bits=bits, **values)
    raise ArithmeticError(("insufficient margins", depth, i, j, label))


def far():
    s0, u1 = ar.radial((ar.b, ar.b))[1:3]
    majorant = ar.E * s0 * 4
    raw = dict(S_lo=s0.l, U1_lo=u1.l, E_hi=ar.E.h,
               four_E_S_hi=majorant.h, far_margin_lo=144*ar.S-majorant.h)
    return record(-1, -1, -1, "far", raw, ("S_lo", "U1_lo", "far_margin_lo"))


def classify(rb, ub, depth, i, j):
    r, s0, u1, rho, tau, A, B, D, q, jets, p = ar.radial(rb)
    u, P, dP = ar.angular(ub)
    z = ar.trig(r*(u-ar.one))
    v = z*r + ar.center*ar.pair(q, P)
    value = ar.E - v.sq()/s0
    w = (ar.one-u)*(ar.one+u)
    tangent = z.rot()*r.sq() + ar.center*ar.pair(q, dP)
    rest = value - w*tangent.sq()*2/u1
    x = z*ar.Z(r*w, u*2)*r.sq() + ar.center*ar.pair(jets, P) - v*rho
    y = z*ar.Z(ar.one, r*(u-ar.one))*r.sq() + ar.center*ar.pair(p, P) - tau*v
    p0 = x.sq() - rest*A
    p2 = y.sq() - rest*D
    p1 = x.dot(y) - rest*B
    det = p0*p2 - p1.sq()
    raw = dict(S_lo=s0.l, U1_lo=u1.l, E_hi=ar.E.h,
               value_margin_lo=-value.h, tangent_margin_lo=-rest.h,
               p0_lo=p0.l, p1_lo=p1.l, p2_lo=p2.l, det_lo=det.l)
    strict = ["S_lo", "U1_lo"]
    if value.h < 0:
        label = "value"
        strict.append("value_margin_lo")
    elif rest.h < 0:
        label = "tangent"
        strict.append("tangent_margin_lo")
    elif p0.l > 0 and p2.l > 0 and p1.l >= 0:
        label = "linear"
        strict.extend(("p0_lo", "p2_lo"))
        if p1.l > 0:
            strict.append("p1_lo")
    elif p0.l > 0 and p2.l > 0 and det.l > 0:
        label = "quadratic"
        strict.extend(("p0_lo", "p2_lo", "det_lo"))
    else:
        label = None
    ar.demand(label == ar.test(rb, ub), ("standalone test disagrees", depth, i, j))
    if label is None:
        return None
    return record(depth, i, j, label, raw, strict)


def rows():
    yield far()
    counts = Counter()
    stack = [(0, 0, 0)]
    while stack:
        h, i, j = stack.pop()
        dr = (12-ar.b)/(1 << h)
        dz = F(2, 1 << h)
        rb = (ar.b+i*dr, ar.b+(i+1)*dr)
        ub = (-1+j*dz, -1+(j+1)*dz)
        row = classify(rb, ub, h, i, j)
        if row is None:
            ar.demand(h < 11, ("uncertified cell", h, i, j))
            for x in (1, 0):
                for y in (1, 0):
                    stack.append((h+1, 2*i+x, 2*j+y))
        else:
            counts[h, row["type"]] += 1
            yield row
    ar.demand(sum(counts.values()) == 3238, "leaf count")
    ar.demand(sum(F(v, 4**h) for (h, name), v in counts.items()) == 1, "coverage")
    for h in sorted({h for h, name in counts}):
        print(h, *(counts[h, key] for key in ("value","tangent","linear","quadratic")),
              file=sys.stderr)
    print("verified 1 far row and 3238 closed cells; exact area fraction 1",
          file=sys.stderr)


def emit(file):
    writer = csv.DictWriter(file, fieldnames=COLUMNS, lineterminator="\n")
    writer.writeheader()
    for row in rows():
        writer.writerow(row)


def replay(file):
    source = csv.reader(file, strict=True)
    ar.demand(next(source, None) == list(COLUMNS), "invalid header")
    for index, row in enumerate(rows(), start=2):
        actual = next(source, None)
        expected = [str(row.get(key, "")) for key in COLUMNS]
        ar.demand(actual == expected, ("ledger mismatch", index, row["depth"],
                                       row["i"], row["j"]))
    ar.demand(next(source, None) is None, "extra rows")
    print("all entries replayed exactly", file=sys.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--output", type=argparse.FileType("w", encoding="utf-8"))
    mode.add_argument("--verify", type=argparse.FileType("r", encoding="utf-8"))
    args = parser.parse_args()
    if args.verify:
        replay(args.verify)
    else:
        emit(args.output or sys.stdout)
