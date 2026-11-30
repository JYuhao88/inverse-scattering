"""Exact certificate for pairs of parity-stripped Legendre polynomials.

Run with Python and python-flint. Modular gcds certify all pairs of distinct
orders from 1 through 256 over the rationals.
"""

from itertools import combinations
from math import isqrt

from flint import nmod_poly


MAX_DEGREE = 256
PRIME = 1_000_000_007


def assert_prime_above_bound(prime):
    """Small deterministic check for the field characteristic."""
    assert prime > 2 * MAX_DEGREE
    assert prime % 2
    assert all(prime % divisor for divisor in range(3, isqrt(prime) + 1, 2))


def stripped_legendre(prime):
    """P_n(x) = x^(n mod 2) Q_n(x^2), computed in the prime field."""
    one = nmod_poly([1], prime)
    variable = nmod_poly([0, 1], prime)
    previous, current = one, variable
    result = {}
    for degree in range(1, MAX_DEGREE + 1):
        assert current.degree() == degree, (prime, degree)
        parity = degree % 2
        coefficients = current.coeffs()
        assert all(
            coefficient == 0
            for power, coefficient in enumerate(coefficients)
            if power % 2 != parity
        )
        stripped = nmod_poly(coefficients[parity::2], prime)
        assert stripped.degree() == degree // 2 and stripped[0] != 0, (prime, degree)
        result[degree] = stripped
        next_degree = degree + 1
        previous, current = (
            current,
            ((2 * degree + 1) * variable * current - degree * previous)
            * pow(next_degree, -1, prime),
        )
    return result


def main():
    assert_prime_above_bound(PRIME)
    polynomials = stripped_legendre(PRIME)
    tested = 0
    for m, n in combinations(range(1, MAX_DEGREE + 1), 2):
        common = polynomials[m].gcd(polynomials[n])
        assert common.degree() == 0, (m, n, common)
        tested += 1
    assert tested == MAX_DEGREE * (MAX_DEGREE - 1) // 2
    print(f"Certified all {tested} pairs modulo {PRIME}.")


if __name__ == "__main__":
    main()
