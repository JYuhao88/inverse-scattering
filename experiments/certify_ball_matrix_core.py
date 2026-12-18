"""Two-phase flux of a ball against a probe with one low Dirichlet mode."""
from flint import arb, ctx
from certify_ball_phase_core import modes

ctx.prec = 384
STOP = 32
T = arb(4)
PROBE = list(modes(T, STOP))
assert PROBE[0][0] < 0 and PROBE[1][0] > 0
for j, y in PROBE[3:]:
    assert j > 0 and y < 0, (j, y)


def certifies(b, top):
    a = c = d = arb(0)
    for ell, (j, y) in enumerate(modes(b, top)):
        norm = j**2 + y**2
        if not norm > 0:
            return False
        jt, yt = PROBE[ell]
        term = (2*ell+1) * ((yt/jt) * j**2 - j*y) / norm**2
        x, z = (y, j) if ell % 2 == 0 else (-j, y)
        a += term*x*x
        c += term*x*z
        d += term*z*z
        if ell < 2:
            continue
        # Each uncomputed mode through top is bounded above by (2*l+1)/2 times I.
        tail = ((top+1)**2 - (ell+1)**2) * arb(1)/2
        h = tail + arb(1)/100
        if a+h < 0 and (a+h)*(d+h)-c**2 > 0:
            return ell
    return False


def check(lo, step, top, depth):
    level = certifies(lo.union(lo+step), top)
    if level:
        return 1, depth, level
    if depth >= 18:
        raise ArithmeticError((lo, step))
    a = check(lo, step/2, top, depth+1)
    b = check(lo+step/2, step/2, top, depth+1)
    return a[0]+b[0], max(a[1], b[1]), max(a[2], b[2])
if __name__ == "__main__":
    assert list(modes(arb(22)/5, 1))[1][0] > 0
    for n in range(4, STOP):
        lo = arb(n) if n > 4 else arb(22)/5
        result = check(lo, n+1-lo, n+1, 0)
        print(f"[{lo},{n+1}] boxes, max depth, max mode: {result}", flush=True)
    print("On [22/5,32] matrix strictly below -I/100, t =", T)
