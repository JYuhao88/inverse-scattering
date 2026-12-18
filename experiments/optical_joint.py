"""Round 312. Exact dyadic cover for the joint source and directional bounds.

Inputs (proved separately): s<=.252, a<=1.61, .6660<=m<=.6661,
P<=.2446, HS_0^2<=u+6*D, and the inequalities of rounds 126-127.
No floating point arithmetic. This file only verifies the final maximization.
"""
from fractions import Fraction as Q
from math import isqrt


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


# pi > 3.14159 and the two-mode volume bound in round 97.
s, a = Q(".252"), Q("1.61")
m, m_min, p_max = Q(".6661"), Q(".6660"), Q(".2446")
require((s * Q("3.14159"))**3 * Q("2.02") > 1, "s")
require(p_max < Q(".368") * m_min and a*s < Q(".61") * m_min, "ratios")
# W=w/m. Keep the degree one and two deficits from W(1).
# W(1) < 2.42 and 3P/m > 1.10, (15/2)Q_2/m > .42.
require(3*Q(".2445") > Q("1.10")*m and 15*Q(".0376") > 2*Q(".42")*m,
        "Legendre deficits")
require(a < Q("2.42")*m_min, "peak")
def inverse_integral(B):
    # t=1-omega.d, dt/2. A concave denominator has minimum at an endpoint.
    cells = 2048
    def denom(j):
        t = Q(2*j, cells)
        return B-Q("2.42")+Q("1.1")*t+Q(".42")*t*(2-t)
    return sum(1/min(denom(j), denom(j+1)) for j in range(cells))/cells


# Each affine envelope uses rho >= z and Cauchy with weight B-W.
envelopes = []
for b in [243, 245, 250, 260, 280, 320, 400]:
    c = 1/inverse_integral(Q(b,100))
    slope = 1000*c.numerator//c.denominator
    envelopes.append((10*b, slope))
print("angular envelopes in thousandths", envelopes, flush=True)
n = 1 << 22
scale = n*n
baseline = Q("1.0232")
capacity = Q(307, 500)
# E <= baseline + strength. The chosen strength threshold leaves a strict gap.
target = Q(".605")
require(baseline + target < 1 / capacity, "strict gap")
print("checking", target, "for capacity >", capacity, flush=True)


def ceil_scaled(r):
    return -((-r.numerator*scale)//r.denominator)


def root_upper(value):
    require(value >= 0, "negative radicand")
    return isqrt(value) + 1


principal = ceil_scaled(a*a*s*s)
coefficient = ceil_scaled(a*m*s)
extra = ceil_scaled(Q(".046")*s)
bound = target.numerator * scale // target.denominator
counts = [0]*23


def cover(u, x, z, side, depth):
    # Coordinates use denominator n. All other bounds use denominator scale=n^2.
    U, X, Z = u+side, x+side, z+side
    t = min(n, root_upper((scale+2*n*U)//3))
    first = -u*x + root_upper(U*(t-u)*(scale-x*x))
    q = min([2420*n] + [b*n-c*z for b,c in envelopes])
    second = root_upper(252*q*U*X*n//1000000)
    diagonal = (368*n + 632*Z)*X//1000 + 1
    f = max(0, diagonal + 2*min(first, second))
    loss = max(0, z*z - U*n)//6
    upper = root_upper(principal*scale + coefficient*f) + (extra*X//n + 1) - loss
    if upper <= bound:
        counts[depth] += 1
        return
    require(side > 1, ("unresolved box", u, x, z, n))
    half = side//2
    for i in (u, u+half):
        for j in (x, x+half):
            for k in (z, z+half):
                cover(i, j, k, half, depth+1)


cover(0, 0, 0, n, 0)
require(sum(c * 8**(22-i) for i,c in enumerate(counts)) == 8**22, "coverage")
print("verified box counts by depth", counts)
print("total", sum(counts), "upper bound", baseline+target,
      "capacity strictly above", capacity)
