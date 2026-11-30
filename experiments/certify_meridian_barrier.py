"""Certify that both meridian endpoints straddle the frozen inner wall."""

from fractions import Fraction
import json
from pathlib import Path

from flint import acb, arb, ctx


def arb_fraction(value):
    return arb(value.numerator) / value.denominator


def even_legendre_profile(coefficients, point):
    previous, current = 1, point
    value = coefficients[0]
    for degree in range(1, 2 * len(coefficients) - 2):
        previous, current = (
            current,
            ((2 * degree + 1) * point * current - degree * previous) / (degree + 1),
        )
        if degree % 2 == 1:
            value += coefficients[(degree + 1) // 2] * current
    return value


def dyadic_interval(index, depth):
    # Midpoint and error radius enclose the entire closed interval.
    return arb(2 * index + 1, 1) / (2 ** (depth + 1))


def endpoint_margins_hold(phase, tilt, inner, outer):
    radius = arb(57) / 40
    margin = arb(2) / 5
    t = acb(radius * (1 - phase**2), radius * 2 * phase) / (1 + phase**2)
    if t.contains(0):
        return False
    outer_value = even_legendre_profile(outer, tilt * (t + 1 / t) / 2)
    for sign, endpoint in [(1, outer_value / t), (-1, outer_value * t)]:
        endpoint_radius = abs(endpoint)
        if not endpoint_radius > 0:
            return False
        inner_radius = even_legendre_profile(inner, tilt * endpoint.real / endpoint_radius)
        if not sign * (inner_radius - endpoint_radius) > margin:
            return False
    return True


def main():
    ctx.prec = 100
    source = Path(__file__).with_name("baseline") / "refined_pair.json"
    params = json.loads(source.read_text(), parse_float=Fraction, parse_int=Fraction)["p"]
    if len(params) != 10:
        raise ValueError("expected two profiles with five coefficients each")
    inner = [arb_fraction(x) for x in params[:5]]
    outer = [arb_fraction(x + y) for x, y in zip(params[:5], params[5:])]
    cells = [(0, 0, 0, 0)]
    passed = max_depth = 0
    while cells:
        phase, m, tilt, n = cells.pop()
        if endpoint_margins_hold(dyadic_interval(phase, m), dyadic_interval(tilt, n), inner, outer):
            passed += 1
            max_depth = max(max_depth, m + n)
        elif m + n >= 28:
            raise RuntimeError(f"uncertified dyadic cell {(phase, m, tilt, n)}")
        elif m <= n:
            cells.extend((2 * phase + j, m + 1, tilt, n) for j in (0, 1))
        else:
            cells.extend((phase, m, 2 * tilt + j, n + 1) for j in (0, 1))
    print(f"Certified {passed} rectangles, maximum total dyadic depth {max_depth}.")


if __name__ == "__main__":
    main()
