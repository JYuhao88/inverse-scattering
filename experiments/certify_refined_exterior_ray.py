"""Enclose a finite outgoing trial on the entire ray (r,0,0), r >= radius.

Every real unit-direction incident plane wave has modulus one. The scattered trial on this ray
is exp(i r) times a polynomial in 1/r for k=1. Bernstein convex hulls give
rigorous bounds on the whole compact inverse-radius interval, including zero.
"""

from math import comb

from certify_refined_farfield import legendre
from flint import acb, arb, fmpq


def verify_equatorial_ray(coefficients, radius):
    """Return an Arb upper bound on the equatorial scattered trial modulus."""
    if not radius > 0 or not coefficients:
        raise ValueError("A positive start radius and a nonempty trial are required")
    degree = len(coefficients) - 1
    angular = legendre(arb(0), max(1, degree))
    # h_l(r) = exp(i r) p_l(u)/r, with u=radius/r in [0, 1].
    inverse = 1 / radius
    prev = [acb(0, -1)]
    current = [acb(-1), acb(0, -inverse)]
    power = [acb(0) for _ in range(degree + 2)]
    for ell, coefficient in enumerate(coefficients):
        if ell == 0:
            hankel_poly = prev
        elif ell == 1:
            hankel_poly = current
        else:
            following = [acb(0)] + [(2 * ell - 1) * inverse * v for v in current]
            for i, value in enumerate(prev):
                following[i] -= value
            prev, current = current, following
            hankel_poly = current
        factor = inverse * coefficient * angular[ell]
        for i, value in enumerate(hankel_poly):
            power[i + 1] += factor * value

    # u^i is a convex Bernstein expansion with coefficient C(j,i)/C(n,i)
    # at index j>=i. The full trial polynomial has complex coefficients.
    n = len(power) - 1
    bernstein = [
        sum((power[i] * fmpq(comb(j, i), comb(n, i)) for i in range(j + 1)), acb(0))
        for j in range(n + 1)
    ]
    return max(abs(value).upper() for value in bernstein)
