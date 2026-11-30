"""Certify the base meridian for a chronology test with exact rational bounds."""

from math import prod

from shared_minimum_example import (
    FREQUENCY_PARAMETER,
    contained_in,
    interval_add,
    interval_mul,
    interval_scale,
    interval_sqrt,
    intervals_disjoint,
    refine_root,
    require,
)
from sympy import Poly, Rational, symbols

PROFILE_TERMS = (
    (100, Rational(1, 10)),
    (2500, -Rational(4, 5)),
    (4900, Rational(6, 5)),
)
SQUARED_HEIGHT_BOUNDS = (
    (9_255_537, 9_255_538),
    (9_999_778, 9_999_779),
    (250_000_005, 250_000_006),
    (253_196_433, 253_196_434),
    (485_434_850, 485_434_851),
    (490_000_000, 490_000_001),
)
ABSCISSA_BOUNDS = (
    (910, 911),
    (1005, 1006),
    (-277, -276),
    (615, 616),
    (522, 523),
    (1985, 1986),
)
ORDINATE_SQUARED_HEIGHT_BOUNDS = (
    (10_000_275, 10_000_276),
    (10_713_287, 10_713_288),
    (247_693_792, 247_693_793),
    (249_999_993, 249_999_994),
    (490_000_005, 490_000_006),
    (492_965_500, 492_965_501),
)
ORDINATE_BOUNDS = (
    (1205, 1206),
    (1110, 1111),
    (1613, 1614),
    (723, 724),
    (3385, 3386),
    (1925, 1926),
)


def profile_bounds(interval):
    """Enclose J(t) on an exact rational interval."""
    lo, hi = interval
    profile = (1, 1)
    for center, weight in PROFILE_TERMS:
        shifts = FREQUENCY_PARAMETER * lo - center, FREQUENCY_PARAMETER * hi - center
        squares = tuple(shift**2 for shift in shifts)
        lower_square = 0 if shifts[0] <= 0 <= shifts[1] else min(squares)
        inverse = Rational(1, 1 + max(squares)), Rational(1, 1 + lower_square)
        profile = interval_add(profile, interval_scale(weight, inverse))
    return profile


def isolate_critical_points():
    t = symbols("t")
    factors = [
        Poly(1 + (FREQUENCY_PARAMETER * t - center) ** 2, t)
        for center, _ in PROFILE_TERMS
    ]
    denominator = prod(factors)
    numerator = denominator + sum(
        weight * prod(factor for j, factor in enumerate(factors) if j != index)
        for index, (_, weight) in enumerate(PROFILE_TERMS)
    )
    one_plus_t = Poly(1 + t, t)
    derivative_factor = numerator * denominator + 2 * one_plus_t * (
        numerator.diff() * denominator - numerator * denominator.diff()
    )
    polynomial = Poly(t, t) * derivative_factor**2 - one_plus_t * denominator**4
    polynomial = polynomial.clear_denoms(convert=True)[1].primitive()[1]
    require(
        polynomial.degree() == 24 and polynomial.eval(0) != 0,
        "unexpected elimination polynomial",
    )
    roots = polynomial.intervals(eps=Rational(1, 10**8), inf=0)
    require(
        len(roots) == 12 and all(multiplicity == 1 for _, multiplicity in roots),
        "expected twelve simple positive roots of the squared equation",
    )
    brackets = [refine_root(polynomial, interval) for interval, _ in roots]
    critical = []
    for lo, hi in brackets:
        require(
            derivative_factor.count_roots(lo, hi) == 0,
            "original derivative branch has unresolved sign on squared-root bracket",
        )
        if derivative_factor.eval(lo) > 0:
            radius = interval_mul(
                interval_sqrt((1 + lo, 1 + hi)), profile_bounds((lo, hi))
            )
            abscissa = interval_add(radius, interval_scale(-1, interval_sqrt((lo, hi))))
            critical.append(((lo, hi), abscissa))
    require(len(critical) == 6, "expected six physical critical points")
    return critical, brackets


def certify_critical_value_separation(abscissa_points, all_brackets, equator):
    """Check that no eligible abscissa critical level is ordinate-critical."""
    abscissa_brackets = {interval for interval, _ in abscissa_points}
    # The positive sign of the derivative factor selects x'=0. Its negative
    # sign selects y'=0, because each bracket has a root of the squared equation.
    ordinate_brackets = [b for b in all_brackets if b not in abscissa_brackets]
    require(
        len(ordinate_brackets) == 6
        and all(right < Rational(71, 100) ** 2 for _, right in all_brackets),
        "expected all twelve critical points before height 0.71",
    )
    require(contained_in(equator, 1000, 1001, 1000), "unexpected equatorial radius")
    ordinate_values = []
    for interval, height_bounds, value_bounds in zip(
        ordinate_brackets, ORDINATE_SQUARED_HEIGHT_BOUNDS, ORDINATE_BOUNDS
    ):
        require(
            contained_in(interval, *height_bounds, 10**9),
            "unexpected ordinate squared height",
        )
        displayed = tuple(Rational(endpoint, 10**9) for endpoint in height_bounds)
        require(
            sum(not intervals_disjoint(displayed, bracket) for bracket in all_brackets)
            == 1,
            "printed ordinate squared-height interval is not isolating",
        )
        lo, hi = interval
        radius = interval_mul(interval_sqrt((1 + lo, 1 + hi)), profile_bounds(interval))
        ordinate = interval_add(radius, interval_sqrt(interval))
        require(
            contained_in(ordinate, *value_bounds, 1000),
            "unexpected ordinate critical value",
        )
        ordinate_values.append(ordinate)
    require(
        all(
            intervals_disjoint(left, right)
            for j, left in enumerate(ordinate_values)
            for right in ordinate_values[j + 1 :]
        ),
        "ordinate critical value intervals overlap",
    )

    def eligible(values):
        require(
            all(
                hi < 0 or 0 < lo <= hi < equator[0] or equator[1] < lo
                for lo, hi in values
            ),
            "a critical interval straddles an eligibility endpoint",
        )
        return [(lo, hi) for lo, hi in values if 0 < lo and hi < equator[0]]

    eligible_x = eligible([value for _, value in abscissa_points])
    eligible_y = eligible(ordinate_values)
    require(len(eligible_x) == 3 and len(eligible_y) == 1, "unexpected eligible counts")
    require(
        all(
            max(y_lo - x_hi, x_lo - y_hi) > Rational(1, 10)
            for x_lo, x_hi in eligible_x
            for y_lo, y_hi in eligible_y
        ),
        "eligible stationary values have insufficient separation",
    )


def main():
    critical, brackets = isolate_critical_points()
    for (height, value), h_bounds, x_bounds in zip(
        critical, SQUARED_HEIGHT_BOUNDS, ABSCISSA_BOUNDS
    ):
        require(contained_in(height, *h_bounds, 10**9), "unexpected squared height")
        displayed_height = tuple(Rational(endpoint, 10**9) for endpoint in h_bounds)
        require(
            sum(
                not intervals_disjoint(displayed_height, bracket)
                for bracket in brackets
            )
            == 1,
            "printed squared-height interval is not isolating",
        )
        require(contained_in(value, *x_bounds, 1000), "unexpected critical abscissa")

    values = [value for _, value in critical]
    require(
        all(
            intervals_disjoint(left, right)
            for j, left in enumerate(values)
            for right in values[j + 1 :]
        ),
        "critical abscissas are not distinct",
    )
    equator = profile_bounds((0, 0))
    certify_critical_value_separation(critical, brackets, equator)
    a, c, b = values[0], values[1], values[-1]
    require(0 < a[0] < a[1] < equator[0] < c[0] < c[1] < b[0], "wrong landmark order")
    require(
        equator[1] < b[0] and all(value[1] < b[0] for value in values[:-1]),
        "b may be attained before the last maximum",
    )
    half = Rational(1, 2)
    t_dip = half**2
    y_dip = interval_add(
        interval_mul(
            interval_sqrt((1 + t_dip, 1 + t_dip)), profile_bounds((t_dip, t_dip))
        ),
        (half, half),
    )
    require(contained_in(y_dip, 723, 724, 1000) and y_dip[1] < a[0], "wrong dip")
    require(critical[0][0][1] < Rational(1, 16), "first minimum after h=1/4")
    require(critical[-1][0][0] > t_dip, "last maximum before the dip")
    floor = Rational(7, 10)
    cutoff = Rational(12, 25)
    negative_center, negative_weight = PROFILE_TERMS[1]
    shift = negative_center - FREQUENCY_PARAMETER * cutoff**2
    require(
        0 < cutoff < floor
        and shift > 0
        and 1 + negative_weight / (1 + shift**2) > floor
        and (1 + cutoff**2) / 25 > (floor - cutoff) ** 2,
        "global ordinate floor failed",
    )
    lower_physical_derivative = -2 * FREQUENCY_PARAMETER * Rational(4, 5) / 2500**3
    require(
        Rational(1, 5) + 2 * lower_physical_derivative > 0,
        "physical radius monotonicity bound failed",
    )

    print("Degree 24, 12 simple positive squared roots, 6 physical critical points.")
    print(
        f"Critical squared heights, ordered, in units of 1/10^9: {SQUARED_HEIGHT_BOUNDS}"
    )
    print(f"Critical abscissas in units of 1/1000: {ABSCISSA_BOUNDS}")
    print(
        "Ordinate critical squared heights in units of 1/10^9: "
        f"{ORDINATE_SQUARED_HEIGHT_BOUNDS}"
    )
    print(f"Critical ordinates in units of 1/1000: {ORDINATE_BOUNDS}")
    print("Eligible x and y critical values in (0,E] are separated by more than 1/10.")
    print("0 < a < E < c < b; y(1/2) in (723/1000, 724/1000) lies below a.")
    print(
        "The last maximum b is reached only after the dip. The real wall is star-shaped."
    )


if __name__ == "__main__":
    main()
