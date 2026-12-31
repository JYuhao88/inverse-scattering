"""Finite checks for the divisor trace. No inference from sampled roots."""
from flint import arb, acb, ctx

if not __debug__:
    raise RuntimeError("assertions required")
ctx.prec = 256
I = acb(0, 1)
a = acb(2, 1)
pi = arb.pi()
for n in (1, 2, 3, 4, 37, 101, 1003, 10004, 1000001):
    sign = (-1)**n
    w = (a * sign / (I*pi*n)).sqrt()
    t = sign/w
    P = a*t/w
    assert (P - I*pi*n).contains(0)
    for eps in (-1, 1):
        r = (eps*P).exp() - w*t
        assert r.contains(0) and abs(r) < arb("1e-56")
    h = -1/(P*P)
    assert (h-1/(pi*n)**2).contains(0)
    assert h.real > 0
    # -wt on both lines, det of (F+, F-) derivatives in w,t
    p = P/w
    q = a/w
    det = (-p*sign-t)*(-q*sign-w) - (q*sign-w)*(p*sign-t)
    assert not det.contains(0)
    assert (det-4*P*sign).contains(0)
print("9 escaping isolated pairs: both signs, positive trace and nonzero complex Jacobian")
# Exact compact interval for the normalized real part inside the closed sector
x = arb(0, "0.5")
floor = 1-2*x*x
assert floor > arb("0.49")
print("sector normalized numerator for all |x|<=1/2:", floor)
# Three-sheet algebraic cover: two factors can vanish on different sheets
for m in (2, 3, 7, 12):
    z = acb(3, 2)
    prod = acb(1)
    root = (z.log()/m).exp()
    for j in range(m):
        u = root * (I*2*pi*j/m).exp()
        prod *= 2-u
    err = prod - (2**m-z)
    assert err.contains(0) and abs(err)<arb("1e-60")
print("cyclic norm-product tests at four ramification orders")
