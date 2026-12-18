"""Negative scalar flux on the central probe, with the monopole removed.

The analytic argument in round-119-ball.md treats b < 4 and b >= 24.
Here t = pi is used only in modes of degree >= 1.
"""
from flint import arb, ctx

ctx.prec = 160
STOP = 24


def modes(x, n):
    s, c = x.sin(), x.cos()
    j0, y0 = s / x, -c / x
    yield j0, y0
    j1, y1 = (j0 - c) / x, (y0 - s) / x
    for ell in range(1, n + 1):
        yield j1, y1
        j0, j1 = j1, (2 * ell + 1) * j1 / x - j0
        y0, y1 = y1, (2 * ell + 1) * y1 / x - y0


PROBE = list(modes(arb.pi(), STOP))
for j, y in PROBE[1:]:
    assert j > 0
for j, y in PROBE[2:]:
    assert y < 0


def certifies(b, top):
    """Tail degrees > top are nonpositive since b <= top.

    Uncomputed remaining terms up to top have individual upper bound
    (2*l+1)/2 for l >= 2. Early exit is valid even if cancellation
    would make longer forward recurrences numerically inaccurate.
    """
    seq = modes(b, top)
    j0, y0 = next(seq)
    w0 = j0 * j0 + y0 * y0
    upper = arb(0)
    for ell, (j, y) in enumerate(seq, start=1):
        norm = j * j + y * y
        if not norm > 0 or not w0 > 0:
            return False
        jt, yt = PROBE[ell]
        ratio = yt / jt
        det = y0 * j - j0 * y if ell % 2 == 0 else y0 * y + j0 * j
        weight = det**2 / (w0 * norm)
        term = (2 * ell + 1) * (ratio * j**2 - j * y) / norm
        cap = (2 * ell + 1) * (max(0, ratio.upper()) + arb(1)/2)
        upper += min(cap.upper(), (term * weight).upper())
        remainder = ((top + 1)**2 - (ell + 1)**2) * arb(1)/2
        if upper + remainder < -arb(1)/10:
            return ell
    return False


def check(lo, step, top, depth):
    level = certifies(lo.union(lo + step), top)
    if level:
        return 1, depth, level
    if depth >= 22:
        raise ArithmeticError((lo, step))
    a = check(lo, step/2, top, depth+1)
    b = check(lo + step/2, step/2, top, depth+1)
    return a[0]+b[0], max(a[1], b[1]), max(a[2], b[2])


if __name__ == "__main__":
    for n in range(4, STOP):
        result = check(arb(n), arb(1), n+1, 0)
        print(f"[{n},{n+1}] boxes, max depth, max mode: {result}", flush=True)
    print("On [4,24] the projected scalar flux is strictly below -1/10.")
