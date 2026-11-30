"""Exact polynomial margins for the explicit finite-jet perturbation size."""

from fractions import Fraction
from math import comb, prod

from late_maximum_profile import (
    ABSCISSA_BOUNDS,
    FREQUENCY_PARAMETER,
    PROFILE_TERMS,
    SQUARED_HEIGHT_BOUNDS,
    isolate_critical_points,
    profile_bounds,
)
from shared_minimum_example import (
    contained_in,
    interval_add,
    interval_mul,
    interval_scale,
    interval_sqrt,
    require,
)
from sympy import Poly, Rational, symbols


def compactify(polynomial, s):
    """Multiply the substitution t = s/(1-s) by the degree power of 1-s."""
    degree = polynomial.degree()
    return Poly(
        sum(
            coeff * s**i * (1 - s) ** (degree - i) for (i,), coeff in polynomial.terms()
        ),
        s,
    )


def bernstein(polynomial, lo, hi):
    """Compute exact Bernstein coefficients on [lo, hi]."""
    lo, hi = Fraction(lo), Fraction(hi)
    width = hi - lo
    coeffs = [Fraction(c) for c in reversed(polynomial.all_coeffs())]
    n = polynomial.degree()
    shifted = [
        width**j * sum(coeffs[i] * comb(i, j) * lo ** (i - j) for i in range(j, n + 1))
        for j in range(n + 1)
    ]
    return [
        sum(shifted[j] * Fraction(comb(i, j), comb(n, j)) for j in range(i + 1))
        for i in range(n + 1)
    ]


def certify_absolute_margin(polynomial, lo, hi):
    coefficients = bernstein(polynomial, lo, hi)
    require(
        min(coefficients) > 1 or max(coefficients) < -1,
        "failed to certify absolute margin greater than one",
    )


def certify_first_contact(padded_brackets):
    """Bracket the first ordinate contact away from all derivative roots."""
    early = Rational(49, 100)
    lo = Rational(4999, 10_000)
    hi = Rational(9999, 20_000)
    center, weight = PROFILE_TERMS[1]
    require(
        weight < 0 and all(w > 0 for c, w in PROFILE_TERMS if c != center),
        "unexpected ordinate envelope terms",
    )
    for lower_height, upper_height in ((0, early), (early, lo)):
        shift = center - FREQUENCY_PARAMETER * upper_height**2
        require(
            shift > 0
            and lower_height + 1 + weight / (1 + shift**2) > Rational(911, 1000),
            "early ordinate envelope did not stay above a",
        )
    t_hi = hi**2
    radius = interval_mul(
        interval_sqrt((1 + t_hi, 1 + t_hi)), profile_bounds((t_hi, t_hi))
    )
    ordinate = interval_add(radius, (hi, hi))
    require(
        contained_in(ordinate, 902, 903, 1000),
        "upper contact bracket does not give ordinate below a",
    )
    require(
        all(right < lo**2 or hi**2 < left for left, right in padded_brackets),
        "possible ordinate critical point within the contact window",
    )
    reflected = Rational(910, 1000) - 2 * hi, Rational(911, 1000) - 2 * lo
    require(
        contained_in(reflected, -90, -88, 1000)
        and all(
            reflected[1] < Rational(left, 1000) or Rational(right, 1000) < reflected[0]
            for left, right in ABSCISSA_BOUNDS
        ),
        "reflected abscissa may contain a critical value",
    )


def main():
    t, s = symbols("t s")
    factors = [
        Poly(1 + (FREQUENCY_PARAMETER * t - center) ** 2, t)
        for center, _ in PROFILE_TERMS
    ]
    denominator = 10 * prod(factors)
    numerator = denominator + sum(
        (10 * weight) * prod(factor for j, factor in enumerate(factors) if j != i)
        for i, (_, weight) in enumerate(PROFILE_TERMS)
    )
    one_plus_t = Poly(1 + t, t)
    derivative_factor = numerator * denominator + 2 * one_plus_t * (
        numerator.diff() * denominator - numerator * denominator.diff()
    )
    eliminant = Poly(t, t) * derivative_factor**2 - one_plus_t * denominator**4

    compact_denominator = compactify(denominator, s)
    compact_numerator = compactify(numerator, s)
    compact_eliminant = compactify(eliminant, s)
    require(
        sum(abs(c) for c in compact_denominator.all_coeffs()) < 10**28
        and all(
            sum(abs(c) for c in poly.diff().all_coeffs()) < 10**29
            for poly in (compact_denominator, compact_numerator)
        ),
        "compact normalization bounds failed",
    )

    critical, brackets = isolate_critical_points()
    pad = Rational(1, 10**12)
    padded = [(lo - pad, hi + pad) for lo, hi in brackets]
    compact_brackets = [(lo / (1 + lo), hi / (1 + hi)) for lo, hi in padded]
    for lo, hi in compact_brackets:
        certify_absolute_margin(compact_eliminant.diff(), lo, hi)

    left = 0
    for lo, hi in compact_brackets:
        certify_absolute_margin(compact_eliminant, left, lo)
        left = hi
    certify_absolute_margin(compact_eliminant, left, 1)

    for ((lo, hi), _), height, value in zip(
        critical, SQUARED_HEIGHT_BOUNDS, ABSCISSA_BOUNDS
    ):
        lo, hi = lo - pad, hi + pad
        require(contained_in((lo, hi), *height, 10**9), "padded height bound failed")
        radius = interval_mul(interval_sqrt((1 + lo, 1 + hi)), profile_bounds((lo, hi)))
        abscissa = interval_add(radius, interval_scale(-1, interval_sqrt((lo, hi))))
        # Keep a margin of 10^-6 on each side for the perturbation of the value.
        strict_lower = 1000 * value[0] + 1
        strict_upper = 1000 * value[1] - 1
        require(
            contained_in(abscissa, strict_lower, strict_upper, 10**6),
            "padded critical-value bound failed",
        )
    certify_first_contact(padded)
    print("Certified all 12 derivative margins and all 13 complementary value margins.")
    print("Certified padded heights and abscissa margins for all six physical roots.")
    print("Certified compact normalization coefficient bounds.")
    print("First ordinate contact in (0.4999, 0.49995), away from all 12 roots.")


if __name__ == "__main__":
    main()
