"""Rational checks for the single-body optical estimate of round 125.

The constant C and positivity of W come from the first kernel in
optical_capacity.py. This file verifies additional angular moments and
the two affine minorants. Run on the project DevCloud host.
"""
from fractions import Fraction as F
from math import factorial, comb


def check(test, name):
    if not test:
        raise ArithmeticError(name)
    print("verified", name)


def bernstein_positive(coefficients, end, parts):
    """Check positivity in the Bernstein basis on equal subintervals."""
    degree = len(coefficients) - 1
    width = F(end, parts)
    for k in range(parts):
        x = k * width
        powers = [sum(F(coefficients[j]) * comb(j, i) * x**(j-i)
                      for j in range(i, degree+1)) * width**i
                  for i in range(degree+1)]
        for l in range(degree+1):
            if sum(powers[i]*F(comb(l, i), comb(degree, i))
                   for i in range(l+1)) <= 0:
                return False
    return True


def trig(x, parity):
    # Alternating tail after the term indexed by 15 or 16.
    return tuple(sum((-1)**j * x**(2*j+parity) / factorial(2*j+parity)
                     for j in range(n+1)) for n in (15, 16))


weights = [3843, 6165, 7898, 9252, 10319, 11097, 10359, 8146, 93877]
totals = [[F(0), F(0)] for _ in range(3)]
lo = hi = F(0)
for i, q in enumerate(weights):
    r = F(3+2*i, 10)
    s, S = trig(r, 1)
    c, C = trig(r, 0)
    j = [(s/r, S/r)]
    j.append(((j[0][0]-C)/r, (j[0][1]-c)/r))
    j.append((3*j[1][0]/r-j[0][1], 3*j[1][1]/r-j[0][0]))
    lo += q*j[0][0]
    hi += q*j[0][1]
    for value, sums in zip(j, totals):
        if not 0 < value[0] <= value[1]:
            raise ArithmeticError((r, value))
        for h in (0, 1):
            sums[h] += q*value[h]**2

bounds = [(F(n,10000), F(n+1,10000)) for n in (6660, 2445, 376)]
for i, ((x,y), (l,u)) in enumerate(zip(totals, bounds)):
    check(l < x/hi <= y/lo < u, f"angular eigenvalue {i} in ({l},{u})")
a = F("1.61")
m, M = bounds[0]
p, P = bounds[1]
q, Q = bounds[2]
check((1+2*q/M)/3 - (P/m)**2 > F(".235") and
      (1-Q/m)/3 > F(".235"), "covariance")
tail = a-m-3*p
check(tail**2 < 5*m*m*F(".145")**2, "angular residual")
check(F(1,4) + (3*P/(2*m))**2 < F(".755")**2, "large argument")
check(bernstein_positive([F(".116"), -F(".306"), 0, F(1,3), 0, -F(2,45)],
                         2, 128), "uniform sphere minorant")
check(bernstein_positive([F(".07"), -F(".1875"), 0, F(".235"), 0, -F(".235")/3],
                         1, 128), "weighted sphere minorant")
check(F(".235")*F(5,6)**2 > F(".1875")-F(".07")/2, "middle argument")

s, h = 1/F("3.958"), F("1.047")
check(a*(a*s*s+M*s) < (F("1.71")-h)**2, "initial energy")
k = F(".6435")
check((M-P)**2*(1-F(".306")+F(".116")*F("1.71")) < (k-P)**2,
      "ordinary operator")
check(M**2*(1-F(".1875")+F(".07")*F("1.71")) < k*k,
      "weighted operator")
check(a*(a*s*s+k*s) < (F(250,147)-h)**2, "capacity > 147/250")
