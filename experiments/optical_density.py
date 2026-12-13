"""Bound the radial Kato multiplier used for multi-branch pockets.

Run through experiments/run_remote.py on orbenchtest. The density with
respect to volume is b(r)/(4 pi r Z), with integer weights b on disjoint
intervals of width 1/10. Z normalizes the integral of sinc to one.
"""
from fractions import Fraction as Q
from math import factorial

N = 10000
U = 10**16
weights = [80000*i for i in range(1, 11)] + [
    684329, 275386, 462603, 346870, 294263, 246307, 183249,
    1440000, 1520000, 1600000, 563601]
cells = [(i*N//10, (i+1)*N//10, b) for i, b in enumerate(weights, 1)]


def require(condition, what):
    if not condition:
        raise ArithmeticError(what)


def trig(n, first):
    # Taylor polynomial of degree <= 49. Error bounded by the first
    # omitted term of the alternating tail, which is decreasing there.
    p = num = n**first
    den = N**first
    for j in range(first+2, 50, 2):
        f = N**2 * j * (j-1)
        p *= -n**2
        num = f*num + p
        den *= f
    require(U*n**(50+first) <= factorial(50+first)*N**(50+first), n)
    low = num*U//den
    return low-1, low+2


def second_primitive(n):
    # Integral from 0 to t of J(s)=integral from 0 to s of |cos|.
    # On half-turn j it is 1 - (-1)^j cos t + 2 j t - pi j^2.
    def half_turns(p):
        return (2*n*10**7 + p*N)//(2*p*N)
    j = half_turns(31415926)
    require(j == half_turns(31415927), "half-turn")
    x = U + 2*j*n*(U//N)
    lo, hi = cosine[n]
    if j % 2 == 0:
        lo, hi = -hi, -lo
    return x+lo-j*j*31415927*(U//10**7), x+hi-j*j*31415926*(U//10**7)


cosine = [trig(n, 0) for n in range(62*N//10+1)]
integral = [second_primitive(n) for n in range(len(cosine))]
zlo = sum(b*(cosine[l][0]-cosine[r][1]) for l, r, b in cells)
zhi = sum(b*(cosine[l][1]-cosine[r][0]) for l, r, b in cells)
require(zlo > 0, "normalization")
mass = Q(sum(b*(r*r-l*l) for l, r, b in cells)*U, 2*N*N*zlo)
density = max(Q(b*U*N, l*zlo) for l, _, b in cells)
require(mass <= Q(1687, 1000) and density <= Q(801, 1000), "mass or density")
require(sum(b*(cosine[2*l][0]-cosine[2*r][1]) for l, r, b in cells) > 0,
        "angular transform at two")
require(5*trig(44*N//10, 1)[0] > 22*cosine[44*N//10][1], "sinc monotonicity")
# |d(sin^2 t/t)/dt| <= 3. Use upper endpoints with a Lipschitz error.
total = 0
for l, r, b in cells:
    for n in range(l, r):
        lo, hi = trig(n, 1)
        bound = max(abs(lo), abs(hi))**2*N//(n*U)+1+3*U//N
        total += bound*b
mode = Q(total, N*zlo)
require(mode <= Q(648, 1000), "constant mode")


def endpoint(n, r):
    # Twice the primitive in r of the two terms contributing to
    # t*(H(t)-1/t) at fixed t=n/N, multiplied by Z.
    lo, hi = integral[n+r]
    p, q = integral[abs(r-n)]
    if r >= n:
        lo, hi = lo-q, hi-p
    else:
        lo, hi = lo+p, hi+q
    p, q = cosine[max(0, r-n)]
    return lo+2*p, hi+2*q


# Each shell term has a derivative jump of -2/r at t=r per unit
# weight. The radial density makes these jumps an L-infinity term.
require(sum(b*(r-l)*U for l, r, b in cells) + max(weights)*N*U <= 5*N*zlo,
        "curvature including the diagonal contribution")
target = Q(104, 100) - Q(5, N)
maximum = Q(0)
for n in range(1, 4*N+1):
    num = 2*zhi
    for l, r, b in cells:
        num += b*(endpoint(n, r)[1]-endpoint(n, l)[0])
    maximum = max(maximum, Q(num*N, 2*n*zlo))
print("rational bounds for mass, density times 4 pi, constant mode", mass, density, mode)
print("mesh upper", maximum, "required", target)
require(maximum <= target and 1+mass < 4, "mesh or tail")
print("H <= 1.040 passed.")
