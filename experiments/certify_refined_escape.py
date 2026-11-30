"""All-frequency geometric certificate for the outer wall in refined_pair.json.

Use exact rational arithmetic. Strict positivity follows from the coefficients
of each polynomial after mapping the tested interval to the positive half-line.
"""

from fractions import Fraction
import json
from math import comb
from pathlib import Path

from sympy import I, Poly, Rational, legendre, symbols


X = symbols("x", real=True)
CLEARANCE = Rational(1583, 100)
INNER_RADIUS = Rational(16683, 1000)
COEFFICIENT_TOL = Rational(1, 100000)
PHASE = (39 + 80 * I) / 89


def radial_profile(coefficients):
    return Poly(sum(a * legendre(2 * j, X) for j, a in enumerate(coefficients)), X)


def clearance_polynomial(radius):
    # t = PHASE * x. Multiply R((t+t^-1)/2) by (2*x)^n.
    degree = radius.degree()
    z_num = Poly(PHASE * X**2 + PHASE.conjugate(), X, domain="QQ_I")
    z_den = Poly(2 * X, X, domain="QQ_I")
    num = sum(radius.nth(j) * z_num**j * z_den**(degree - j) for j in range(degree + 1))
    real = Poly.from_list([a.as_real_imag()[0] for a in num.all_coeffs()], X)
    imag = Poly.from_list([a.as_real_imag()[1] for a in num.all_coeffs()], X)
    # On |t|=s>=1 the positive Fourier weights of P_l bound its modulus
    # by s^l. This admits independent 2δ perturbations of all outer coefficients.
    envelope = 2 * COEFFICIENT_TOL * sum(X**ell for ell in range(0, degree + 1, 2))
    required = Poly((CLEARANCE * X + envelope) * (2 * X)**degree, X)
    return real**2 + imag**2 - required**2


def positive_on_interval(poly, left, right):
    # x = (left + right*u)/(1+u), u >= 0. The coefficient of u^k
    # after multiplying by (1+u)^n is a rational number.
    degree = poly.degree()
    shifted = poly.shift(left)
    terms = [shifted.nth(j) * (right - left)**j for j in range(degree + 1)]
    return all(sum(terms[j] * comb(degree - j, k - j) for j in range(k + 1)) > 0
               for k in range(degree + 1))


def check_intervals(poly, points):
    for left, right in zip(points, points[1:]):
        if not positive_on_interval(poly, left, right):
            raise ArithmeticError(f"could not certify positivity on [{left}, {right}]")


def check_front_geometry(radius, left, right, bounds):
    """The one-reflection meridian inequalities tabulated in cross-section-gap.md."""
    t = Poly(X, X)
    profile = Poly(sum(radius.nth(2 * j) * X**j for j in range(5)), X)
    axial_slope = profile + 2 * t * profile.diff()
    beta = 2 * (1 - t) * profile.diff() - profile
    curvature = (axial_slope * (beta + 2 * t * (1 - t) * beta.diff())
                 - 2 * t * (1 - t) * beta * axial_slope.diff())
    checks = ((axial_slope - bounds[0], 0, 1), (beta - bounds[1], 0, left),
              (bounds[2] - beta, right, 1), (bounds[3] - beta.diff(), left, right),
              (bounds[4] - curvature, left, 1))
    for poly, start, stop in checks:
        check_intervals(poly, [start + Rational(j, 64) * (stop - start) for j in range(65)])


def main():
    path = Path(__file__).with_name("baseline") / "refined_pair.json"
    params = json.loads(path.read_text(), parse_float=Fraction, parse_int=Fraction)["p"]
    if len(params) != 10 or (PHASE * PHASE.conjugate()).expand() != 1:
        raise ValueError("expected ten exact parameters and a unit complex phase")
    inner = radial_profile(params[:5])
    outer = inner + radial_profile(params[5:])
    if outer.degree() != 8:
        raise ValueError("expected an outer Legendre graph of degree eight")
    grid = [Rational(j, 32) for j in range(-32, 33)]
    check_intervals(inner - 5 * COEFFICIENT_TOL, grid)
    check_intervals(outer - inner - 5 * COEFFICIENT_TOL, grid)
    check_intervals(outer - CLEARANCE - 10 * COEFFICIENT_TOL, grid)
    check_intervals(Poly(INNER_RADIUS, X) - inner - 5 * COEFFICIENT_TOL, grid)
    check_front_geometry(inner, Rational(1, 200), Rational(3, 500),
                         (Rational("1.99"), Rational("0.076"), Rational("-0.080"), -157, -24))
    check_front_geometry(outer, Rational(3, 50), Rational(7, 100),
                         (Rational("4.58"), Rational("1.18"), Rational("-0.774"), -190, -82))
    q = clearance_polynomial(outer)
    check_intervals(q, [Rational(j, 64) for j in range(64, 129)])
    if not all(a > 0 for a in q.shift(2).all_coeffs()):
        raise ArithmeticError("could not certify clearance on [2, infinity)")
    scale = Rational(948, 1000)
    if not scale * INNER_RADIUS < CLEARANCE:
        raise ArithmeticError("contracted inner radius exceeds the certified clearance")
    # P_l(1)=1 and P_l'(1)=l(l+1)/2. Bound the two pole curvatures
    # and the common principal reflected amplitude over the ten-parameter box.
    tol = COEFFICIENT_TOL
    pole_radius = inner.eval(1) + 5 * tol
    pole_hessian_num = inner.eval(1) + inner.diff().eval(1) - 75 * tol
    pole_gap = outer.eval(1) - inner.eval(1) - 5 * tol
    if min(pole_gap, pole_hessian_num) <= 0:
        raise ArithmeticError("the reflected axial pencil must spread before the outer wall")
    reflected = 1 / (1 + 2 * pole_gap * pole_hessian_num / pole_radius**2)
    if 1 - reflected <= Rational(55, 1000):
        raise ArithmeticError("the stated high-frequency principal gap was not certified")
    print("principal reflected-ray amplitude gap exceeds 0.055 throughout the shape box")
    print(f"minimum distance from origin to each characteristic circle exceeds {CLEARANCE} on this ray")
    print(f"uncontracted box inner circumradius < {INNER_RADIUS}")
    print(f"all inner scale factors 0 < lambda <= {scale} pass the all-frequency test")


if __name__ == "__main__":
    main()
