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
n = 1 << 22
scale = n*n
baseline = Q("1.0232")
capacity = Q(77, 125)
# E <= baseline + strength. The chosen strength threshold leaves a strict gap.
target = Q(".600")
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
    second = root_upper(61*U*X*scale//100)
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
