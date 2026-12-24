"""Pressure zeros at transverse, movable sensors. DevCloud python-flint.
The floating point search is used only to name dyadic test points.
"""
from flint import acb, arb, ctx
from scipy.optimize import brentq
import numpy as np

ctx.prec = 224
B, N = 48, 184
r = arb(B)
i = acb(0, 1)
u = (i*r).exp()
h = [-i*u/r, -(1+i/r)*u/r]
for l in range(1, N):
    h.append((2*l+1)*h[-1]/r-h[-2])
assert -h[N].imag > -h[N-1].imag and -h[N-1].imag > 0
assert (2*N+1) > 3*B
# Degree through N-1. Bound each omitted coefficient times (l+1)^4.
tail = 3*(2*N+1)*arb(N+1)**4/(r*r*(-h[N].imag))
assert tail < arb(2)**(-160)
c = [-i*(2*l+1)*i**l/(h[l]*(r*r)) for l in range(N)]
M1, M2 = [tail+sum(abs(z)*arb(l+1)**p for l,z in enumerate(c))
          for p in (2,4)]
print("B N bits tail M1 M2", B, N, ctx.prec, tail, M1, M2, flush=True)

def at(t):
    p, q, dp, dq = arb(1), t, arb(0), arb(1)
    v, dv = c[0]+c[1]*q, c[1]
    for l in range(1, N-1):
        dp, dq = dq, ((2*l+1)*(q+t*dq)-l*dp)/(l+1)
        p, q = q, ((2*l+1)*t*q-l*p)/(l+1)
        v += c[l+1]*q
        dv += c[l+1]*dq
    return v, dv

coeff = np.array([float(z.real) for z in c])
coeff[1] -= 1
def f(x):
    return np.polynomial.legendre.legval(x, coeff)
grid = np.linspace(-.86, -.12, 1601)
vals = f(grid)
width = arb(2)**(-39)
sites = []
for j in np.flatnonzero(vals[1:]*vals[:-1] < 0):
    t0 = brentq(f, grid[j], grid[j+1], xtol=1.e-15)
    a = round(t0*2**42)
    t = a*arb(2)**(-42)
    assert t-width > -1 and t+width < 0
    v, dv = at(t)
    slope = abs(dv.real-1)-tail-M2*width
    scale = slope*width
    if not (slope > 1 and abs(v.real-t)+tail < scale):
        print("discard slope", a, slope, v.real-t, flush=True)
        continue
    y = (v.imag+arb(0,(tail+M1*width).upper()))/4
    z = t+arb(0,width)
    delta = 1-y*y-z*z
    if not delta > arb(1)/100:
        print("discard margin", a, delta, flush=True)
        continue
    if sites:
        assert z > sites[-1][1]
    sites.append((y,z))
    print("cert",a,"slope>",slope.lower().str(9),"z",z.str(12),
          "y",y.str(12),"x^2",delta.str(10),"det ratio",(y/z).str(9),flush=True)
assert len(sites) >= 3
dets = [abs(y*w-z*v).lower() for j,(y,z) in enumerate(sites) for v,w in sites[j+1:]]
assert max(dets) > arb(1)/100
print("pairs",len(sites),"det min max",min(dets),max(dets),flush=True)
