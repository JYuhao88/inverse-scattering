"""Exact characteristic-circle clearance using the five frozen inner coefficients.

Here the frozen inner is the reference outer wall. The candidate inside it
is arbitrary. Both a global ray lower bound and a limitation of centered
characteristic-ball avoidance are checked with rational polynomial arithmetic.
"""

import json
from fractions import Fraction
from pathlib import Path

from certify_refined_escape import X, positive_on_interval, radial_profile
from sympy import I, Poly, Rational

PHASE = (115 + 252 * I) / 277
CASES = (
    (Rational("0.000001"), Rational("12.843")),
    (Rational("0.00001"), Rational("12.842")),
)


def positive_on_compact(poly, left, right):
    """Verify strict positivity by exact interval Bernstein subdivision."""
    pending = [(left, right, 0)]
    count = 0
    while pending:
        start, stop, depth = pending.pop()
        if positive_on_interval(poly, start, stop):
            count += 1
            continue
        if depth >= 12:
            raise ArithmeticError(f"inconclusive Bernstein interval [{start}, {stop}]")
        middle = (start + stop) / 2
        pending.extend(((start, middle, depth + 1), (middle, stop, depth + 1)))
    return count


def modulus_polynomial(radius):
    """Return squared real/imaginary numerator of R on the chosen ray."""
    degree = radius.degree()
    z_num = Poly(PHASE * X**2 + PHASE.conjugate(), X, domain="QQ_I")
    z_den = Poly(2 * X, X, domain="QQ_I")
    num = sum(
        radius.nth(j) * z_num**j * z_den ** (degree - j) for j in range(degree + 1)
    )
    real = Poly.from_list([a.as_real_imag()[0] for a in num.all_coeffs()], X)
    imag = Poly.from_list([a.as_real_imag()[1] for a in num.all_coeffs()], X)
    return real**2 + imag**2


def modulus_on_radius_circle(radius, s):
    """Squared modulus as a real polynomial in cos(2*theta), at |t| = s."""
    # z² = 1/2 + A*cos(2theta) + i*B*sin(2theta).
    u = Poly((Rational(1, 2) + ((s**2 + s**-2) / 4) * X), X)
    v = (s**2 - s**-2) / 4
    sin_squared = Poly(1 - X**2, X)
    real, imag = Poly(0, X), Poly(0, X)
    # Keep imag as the coefficient of sin(2theta) in Horner evaluation.
    for j in range(radius.degree() // 2, -1, -1):
        real, imag = (
            radius.nth(2 * j) + u * real - v * sin_squared * imag,
            v * real + u * imag,
        )
    return real**2 + sin_squared * imag**2


def main():
    path = Path(__file__).with_name("baseline") / "refined_pair.json"
    coefficients = json.loads(
        path.read_text(), parse_float=Fraction, parse_int=Fraction
    )["p"][:5]
    if len(coefficients) != 5 or (PHASE * PHASE.conjugate()).expand() != 1:
        raise ValueError("expected five frozen coefficients and an exact unit phase")
    radius = radial_profile(coefficients)
    if radius.degree() != 8 or any(radius.nth(j) != 0 for j in (1, 3, 5, 7)):
        raise ArithmeticError("the certificate requires an even degree-eight profile")
    tail = PHASE**9
    if 0 in tail.expand(complex=True).as_real_imag():
        raise ArithmeticError("the incidence growth coefficient needs both components")
    squared_numerator = modulus_polynomial(radius)
    s0 = Rational(741, 500)
    loop_clearance = Rational("12.844")
    circle_modulus = modulus_on_radius_circle(radius, s0)

    for tolerance, clearance in CASES:
        if (
            not coefficients[0] - sum(abs(a) for a in coefficients[1:]) - 5 * tolerance
            > clearance
        ):
            raise ArithmeticError(
                "the reference wall might not enclose the clearance ball"
            )
        if not abs(coefficients[-1]) > tolerance:
            raise ArithmeticError("the leading angular order could disappear")
        # Each Legendre polynomial of even degree j has modulus at most s^j
        # on |t|=s>=1. Add the whole perturbation envelope before squaring.
        envelope = tolerance * sum(X**j for j in range(0, 9, 2))
        required = Poly((clearance * X + envelope) * (2 * X) ** 8, X)
        ray_gap = squared_numerator - required**2
        count = positive_on_compact(ray_gap, Rational(1), Rational(2))
        if not all(coefficient > 0 for coefficient in ray_gap.shift(2).all_coeffs()):
            raise ArithmeticError("could not certify the whole unbounded ray")
        # This optional upper bound explains why angle steering within the
        # same centered complex meridian cannot exceed this loop radius.
        cap = loop_clearance * s0 - tolerance * sum(s0**j for j in range(0, 9, 2))
        if not cap > 0:
            raise ArithmeticError("invalid contour modulus budget")
        circle_panels = positive_on_compact(
            Poly(cap**2, X) - circle_modulus, Rational(-1), Rational(1)
        )
        print(
            f"coefficient half-width {tolerance}: characteristic radius > {clearance} "
            f"for all s >= 1 ({count} finite panels and positive shifted tail)"
        )
        print(
            f"  characteristic radius < {loop_clearance} at |t|={s0} for every phase "
            f"({circle_panels} exact panels)"
        )


if __name__ == "__main__":
    main()
