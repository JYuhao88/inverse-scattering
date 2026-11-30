"""Certify a shared positive minimum and disjoint positive maxima with exact arithmetic."""

from math import isqrt, prod

from sympy import Poly, Rational, symbols

FREQUENCY_PARAMETER = 10_000
PROFILE_TERMS = (
    (100, Rational(1, 10)),
    (400, Rational(1, 10)),
    (2_500, -Rational(4, 5)),
)
ROOT_PRECISION = 10**12


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def interval_add(left, right):
    return left[0] + right[0], left[1] + right[1]


def interval_mul(left, right):
    products = [a * b for a in left for b in right]
    return min(products), max(products)


def interval_scale(value, interval):
    return interval_mul((value, value), interval)


def sqrt_floor(value):
    scaled = Rational(value) * ROOT_PRECISION**2
    return isqrt(int(scaled.p) // int(scaled.q))


def interval_sqrt(interval):
    lo, hi = interval
    return (
        Rational(sqrt_floor(lo), ROOT_PRECISION),
        Rational(sqrt_floor(hi) + 1, ROOT_PRECISION),
    )


def profile_bounds(interval):
    lo, hi = interval
    profile = (1, 1)
    derivative = (0, 0)
    for center, weight in PROFILE_TERMS:
        shift = FREQUENCY_PARAMETER * lo - center, FREQUENCY_PARAMETER * hi - center
        lo_sq = 0 if shift[0] <= 0 <= shift[1] else min(s**2 for s in shift)
        hi_sq = max(s**2 for s in shift)
        inverse = Rational(1, 1 + hi_sq), Rational(1, 1 + lo_sq)
        profile = interval_add(profile, interval_scale(weight, inverse))
        inverse_squared = inverse[0] ** 2, inverse[1] ** 2
        term = interval_mul(shift, inverse_squared)
        derivative = interval_add(
            derivative, interval_scale(-2 * FREQUENCY_PARAMETER * weight, term)
        )
    return profile, derivative


def refine_root(polynomial, interval):
    """Bisect one exact simple-root interval to the precision used for sign bounds."""
    lo, hi = interval
    left_value = polynomial.eval(lo)
    right_value = polynomial.eval(hi)
    if left_value == 0:
        return lo, lo
    if right_value == 0:
        return hi, hi
    require(left_value * right_value < 0, "simple root is not bracketed")
    while hi - lo > Rational(1, ROOT_PRECISION):
        mid = (lo + hi) / 2
        value = polynomial.eval(mid)
        if value == 0:
            return mid, mid
        if left_value * value > 0:
            lo, left_value = mid, value
        else:
            hi = mid
    return lo, hi


def critical_values():
    t = symbols("t")
    factors = [
        Poly(1 + (FREQUENCY_PARAMETER * t - center) ** 2, t)
        for center, _ in PROFILE_TERMS
    ]
    denominator = 10 * prod(factors)
    numerator = denominator
    for index, (_, weight) in enumerate(PROFILE_TERMS):
        numerator += (
            10 * weight * prod(factor for j, factor in enumerate(factors) if j != index)
        )
    derivative_factor = numerator * denominator + 2 * Poly(1 + t, t) * (
        numerator.diff() * denominator - numerator * denominator.diff()
    )
    polynomial = Poly(t, t) * derivative_factor**2 - Poly(1 + t, t) * denominator**4
    polynomial = polynomial.primitive()[1]
    require(
        polynomial.degree() == 24 and polynomial.eval(0) != 0,
        "unexpected elimination polynomial",
    )

    roots = polynomial.intervals(eps=Rational(1, 10**8), inf=0)
    require(
        len(roots) == 12 and all(m == 1 for _, m in roots),
        "expected twelve simple positive roots of the squared equation",
    )
    brackets = []
    physical = []
    for interval, _ in roots:
        interval = refine_root(polynomial, interval)
        brackets.append(interval)
        lo, hi = interval
        profile, derivative = profile_bounds(interval)
        one_plus_t = 1 + lo, 1 + hi
        factor = interval_add(
            profile, interval_scale(2, interval_mul(one_plus_t, derivative))
        )
        require(
            factor[0] > 0 or factor[1] < 0,
            "unresolved derivative sign on root interval",
        )
        if factor[0] > 0:
            value = interval_add(
                interval_mul(interval_sqrt(one_plus_t), profile),
                interval_scale(-1, interval_sqrt(interval)),
            )
            physical.append((interval, value))
    require(len(physical) == 6, "expected six physical critical points")
    return physical, brackets


def contained_in(interval, lo, hi, denominator):
    return (
        Rational(lo, denominator)
        < interval[0]
        <= interval[1]
        < Rational(hi, denominator)
    )


def intervals_disjoint(left, right):
    return left[1] < right[0] or right[1] < left[0]


def main():
    physical, brackets = critical_values()
    require(
        contained_in(physical[0][0], 9255, 9256, 10**6), "first minimum not isolated"
    )
    require(
        contained_in(physical[2][0], 39007, 39008, 10**6), "second minimum not isolated"
    )
    for lo, hi in ((9255, 9256), (39007, 39008)):
        intended = Rational(lo, 10**6), Rational(hi, 10**6)
        require(
            sum(not intervals_disjoint(intended, bracket) for bracket in brackets) == 1,
            "printed minimum interval is not isolating",
        )
    displayed = [
        (910, 911),
        (1005, 1006),
        (822, 823),
        (921, 922),
        (-277, -276),
        (615, 616),
    ]
    for (_, interval), bounds in zip(physical, displayed):
        require(
            contained_in(interval, *bounds, 1000),
            "critical value outside printed interval",
        )

    first_minimum = physical[0][1]
    second_minimum = physical[2][1]
    scale = interval_mul(first_minimum, (1 / second_minimum[1], 1 / second_minimum[0]))
    require(contained_in(scale, 1105, 1109, 1000), "unexpected dilation interval")
    maxima = [value for _, value in physical[1::2]]
    dilated_maxima = [interval_mul(scale, value) for value in maxima]
    for interval, bounds in zip(
        dilated_maxima, ((1110, 1116), (1017, 1023), (679, 684))
    ):
        require(
            contained_in(interval, *bounds, 1000),
            "dilated maximum outside printed interval",
        )
    require(
        all(
            intervals_disjoint(left, right)
            for left in maxima
            for right in dilated_maxima
        ),
        "positive maxima intervals overlap after dilation",
    )

    dip = profile_bounds((Rational(1, 4), Rational(1, 4)))[0][1]
    require(0 < dip and 20 * dip**2 < 1, "ordinate minimum bound failed")
    lower_derivative = -2 * FREQUENCY_PARAMETER * Rational(4, 5) / 2500**3
    require(
        Rational(1, 5) + 2 * lower_derivative > 0, "physical radius monotonicity failed"
    )
    print(
        "Squared polynomial degree 24: 12 simple positive roots, 6 physical critical points."
    )
    print(
        f"Critical value intervals, in height order and in units of 1/1000: {displayed}."
    )
    print("Dilation lies in (1105/1000, 1109/1000); the positive maxima are disjoint.")
    print(
        "Both profiles first attain the shared minimum at distinct heights; m_inner < 3/4."
    )


if __name__ == "__main__":
    main()
