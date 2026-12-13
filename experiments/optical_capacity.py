"""Exact rational enclosure of the two radial Kato multipliers.

Run through experiments/run_remote.py on orbenchtest. The interpolated
quantity is t H(t), so the bound also covers t approaching 0. All step
sizes and interval endpoints are rational. No floating-point comparisons.
"""
from fractions import Fraction as Q
from math import factorial, lcm

N = 10000
U = 10**16


def require(test, message):
    if not test:
        raise ArithmeticError(message)


def sine_bounds(n):
    # Taylor through degree 49 at n/N with Lagrange remainder.
    num = p = n
    den = N
    for j in range(3, 50, 2):
        f = N**2 * j * (j-1)
        p *= -n**2
        num = f*num + p
        den *= f
    require(U*n**50 <= factorial(50)*N**50, n)
    lower = num*U // den
    return lower-1, lower+2


def check(radii, weights, limit, optical):
    # Radii in tenths. The positive weights are normalized by Z.
    R = [r*(N//10) for r in radii]
    common = lcm(*R)
    # b_j / common = weight_j / radius_j
    b = [q*N*(common//r) for q, r in zip(weights, R)]
    require(sum(b) <= 2*sum(weights)*common, "second derivative budget")
    zlo = sum(c*sn[r][0] for c, r in zip(b, R))
    zhi = sum(c*sn[r][1] for c, r in zip(b, R))
    require(zlo > 0, "normalization")
    mass = Q(sum(weights)*common*U, zlo)
    require(mass < (Q(161, 100) if optical else Q(234, 100)), "mass")
    if optical:
        require(sum(c*sn[2*r][0] for c, r in zip(b, R)) > 0, "angular minimum")
        square = sum(Q(c*N*sn[r][1]**2, r) for c, r in zip(b, R))
        require(square < Q(667, 1000)*U*zlo, "constant spherical mode")
    # On each mesh interval |(t H)''| <= 2 sum a_j/r_j < 10.
    # Bound the interpolation remainder by 5*t/N and use H <= (1+a)/t outside.
    require(1 + mass < 4*limit, "tail")
    target = limit-Q(5,N)
    maximum = Q(0)
    for n in range(1, 4*N+1):
        value = 2*zhi
        for r, c in zip(R, b):
            v = primitive[n+r][1] - primitive[abs(n-r)][0]
            if n < r:
                v -= 2*sn[r-n][0]
            value += c*v
        maximum = max(maximum, Q(N*value, 2*zlo*n))
    print("radii/10", radii, "weights", weights)
    print("mass upper", mass, "mesh upper", maximum, "required", target)
    require(maximum <= target, "kernel")
    print("H <=", limit)


# J(x) is the integral of |cos| from 0 to x. The floor is checked
# using the elementary bounds 3.1415926 < pi < 3.1415927.
sn = [sine_bounds(j) for j in range(13*N//2 + 1)]
primitive = []
for j, (lo, hi) in enumerate(sn):
    def half_turns(p):
        return (2*j*10**7 + p*N)//(2*p*N)
    n = half_turns(31415926)
    require(n == half_turns(31415927), "cosine sign")
    if n % 2:
        lo, hi = -hi, -lo
    primitive.append((2*n*U+lo, 2*n*U+hi))

check(list(range(3,20,2)), [3843,6165,7898,9252,10319,11097,10359,8146,93877],
      Q(1047,1000), True)
check([5,10,15,20,25], [11613,26900,34888,21742,138449], Q(990,1000), False)
print("Both rational enclosures passed.")
