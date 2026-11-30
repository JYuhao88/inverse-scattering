"""Exact signed slope and value enclosures for the late-maximum neighborhood."""

from late_maximum_profile import FREQUENCY_PARAMETER, PROFILE_TERMS, profile_bounds
from shared_minimum_example import (
    interval_add,
    interval_mul,
    interval_scale,
    interval_sqrt,
    intervals_disjoint,
    require,
)
from sympy import Rational

SLOPE_MARGIN = Rational(1, 10)
ELIGIBLE = Rational(-1, 1000), Rational(1002, 1000)
X_RANGES = (
    (Rational(521, 1000), Rational(524, 1000)),
    (Rational(614, 1000), Rational(617, 1000)),
    (Rational(909, 1000), Rational(912, 1000)),
)
Y_RANGES = ((Rational(722, 1000), Rational(725, 1000)),)
MAX_DEPTH = 40


def derivative_bounds(left, right):
    """Enclose the derivative of J with respect to squared height."""
    result = (0, 0)
    for center, weight in PROFILE_TERMS:
        shift = (
            FREQUENCY_PARAMETER * left - center,
            FREQUENCY_PARAMETER * right - center,
        )
        hi = max(x**2 for x in shift)
        lo = 0 if shift[0] <= 0 <= shift[1] else min(x**2 for x in shift)
        inverse_squared = (Rational(1) / (1 + hi) ** 2, Rational(1) / (1 + lo) ** 2)
        term = interval_mul(shift, inverse_squared)
        result = interval_add(
            result, interval_scale(-2 * FREQUENCY_PARAMETER * weight, term)
        )
    return result


def accepted(slope, value, sign, ranges):
    target_slope = (sign - SLOPE_MARGIN, sign + SLOPE_MARGIN)
    return (
        intervals_disjoint(slope, target_slope)
        or intervals_disjoint(value, ELIGIBLE)
        or any(lower <= value[0] <= value[1] <= upper for lower, upper in ranges)
    )


def certify_parameter_bounds():
    equator = profile_bounds((0, 0))
    require(1 < equator[0] <= equator[1] < Rational(1001, 1000), "unexpected equator")
    weight_sum = sum(abs(weight) for _, weight in PROFILE_TERMS)
    profile_upper = 1 + sum(max(0, weight) for _, weight in PROFILE_TERMS)
    first_upper = 2 * FREQUENCY_PARAMETER * weight_sum
    second_upper = 2 * FREQUENCY_PARAMETER**2 * weight_sum
    curvature_upper = profile_upper + 22 * first_upper + 48 * second_upper
    require(curvature_upper < 3 * 10**10, "curvature majorant is too large")
    epsilon = Rational(1, 10**14)
    step = SLOPE_MARGIN / (4 * 3 * 10**10)
    require(
        epsilon < min(SLOPE_MARGIN / 4, Rational(1, 2000))
        and 2 * epsilon < SLOPE_MARGIN * step / 2
        and equator[1] + epsilon + step < 2,
        "neighborhood or contact step exceeds a verified margin",
    )


def certify():
    certify_parameter_bounds()
    # Adjacent exact dyadic cells cover all squared heights in [0,4].
    todo = [(Rational(0), Rational(4), 0)]
    leaves = 0
    depth_used = 0
    while todo:
        left, right, depth = todo.pop()
        j = profile_bounds((left, right))
        dj = derivative_bounds(left, right)
        radius = interval_mul(interval_sqrt((1 + left, 1 + right)), j)
        height = interval_sqrt((left, right))
        slope = interval_mul(
            interval_sqrt((left / (1 + left), right / (1 + right))),
            interval_add(j, interval_mul((2 * (1 + left), 2 * (1 + right)), dj)),
        )
        x_value = interval_add(radius, interval_scale(-1, height))
        y_value = interval_add(radius, height)
        if accepted(slope, x_value, 1, X_RANGES) and accepted(
            slope, y_value, -1, Y_RANGES
        ):
            leaves += 1
            depth_used = max(depth_used, depth)
            continue
        require(depth < MAX_DEPTH, "uncertified signed slope/value cell")
        midpoint = (left + right) / 2
        todo.extend(((left, midpoint, depth + 1), (midpoint, right, depth + 1)))

    margin = Rational(1, 10)
    require(
        all(max(a - d, c - b) > margin for a, b in X_RANGES for c, d in Y_RANGES),
        "signed eligible ranges not sufficiently separated",
    )
    print(
        f"Certified signed slope/value envelopes in {leaves} dyadic cells (depth {depth_used})."
    )


if __name__ == "__main__":
    certify()
