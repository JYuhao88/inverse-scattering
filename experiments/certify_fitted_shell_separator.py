"""Exact characteristic-circle separator for the frozen fitted pair."""

import json
from fractions import Fraction
from pathlib import Path

from certify_refined_escape import X, positive_on_interval, radial_profile
from certify_refined_inner_escape import modulus_on_radius_circle
from sympy import Poly, Rational, chebyshevt, symbols


def verify_positive(poly, left, right):
    """Verify positivity using four exact equal-panel Bernstein tests."""
    width = (right - left) / 4
    for j in range(4):
        a = left + j * width
        b = a + width
        if not positive_on_interval(poly, a, b):
            raise ArithmeticError(f"inconclusive on [{a}, {b}]")


def main():
    """Check all polynomial inequalities in the continuation separator."""
    data = Path(__file__).with_name("baseline") / "refined_pair.json"
    params = json.loads(data.read_text(), parse_float=Fraction)["p"]
    inner = radial_profile(params[:5])
    outer = inner + radial_profile(params[5:])
    s = Rational(147, 100)
    t = symbols("t")
    n = inner.degree()
    numerator = Poly(
        sum(inner.nth(j) * (t**2 + 1) ** j * (2 * t) ** (n - j) for j in range(n + 1)),
        t,
    )
    laurent = {j: numerator.nth(n + j) * s**j / 2**n for j in range(-n, n + 1, 2)}
    re_radius = Poly(
        laurent[0]
        + sum(
            (laurent[j] + laurent[-j]) * chebyshevt(j // 2, X)
            for j in range(2, n + 1, 2)
        ),
        X,
    )
    # f = t * R_i((t+t^-1)/2). For each positive odd j, write
    # cos(j*theta) = cos(theta) * odd_cos[j](cos(2*theta)).
    f = {j + 1: s * a for j, a in laurent.items()}
    odd_cos = {1: Poly(1, X), 3: Poly(2 * X - 1, X)}
    for j in range(5, n + 2, 2):
        odd_cos[j] = Poly(2 * X, X) * odd_cos[j - 2] - odd_cos[j - 4]
    re_f_factor = sum(
        (f.get(j, 0) + f.get(-j, 0)) * odd_cos[j] for j in range(1, n + 2, 2)
    )
    re_f_squared = Poly((1 + X) / 2, X) * re_f_factor**2
    f_squared = s**2 * modulus_on_radius_circle(inner, s)
    split = Rational(9, 10)
    lo, hi = Rational(-1), Rational(1)

    verify_positive(inner, lo, hi)
    verify_positive(outer - inner, lo, hi)
    verify_positive(outer - 13, lo, hi)
    verify_positive(20 - outer, lo, hi)
    verify_positive(Poly(19**2, X) - Poly(X, X) ** 2 * outer**2, lo, hi)
    verify_positive(re_radius - 13, lo, hi)
    verify_positive(Poly((13 * s**2) ** 2, X) - f_squared, lo, hi)
    verify_positive(f_squared - 20**2, lo, split)
    verify_positive(re_f_squared - 19**2, split, hi)
    print("Verified on the frozen pair: the full complex latitude separator")
    print("at |t| = 147/100 meets the real outer wall in every characteristic circle.")


if __name__ == "__main__":
    main()
