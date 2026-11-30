"""Certify real rank two in both standing sectors of both refined walls.

The signed two-point determinants are for physical far-field amplitudes.
The geometry and frequency box is the one in certify_refined_farfield.py.
Two observations of the original traveling wave also distinguish the walls
with unknown angle-independent complex gain.
"""

import json
from fractions import Fraction
from pathlib import Path

import certify_refined_farfield as farfield

COMMON_MU = Fraction(179, 200)
# Per parity, the bounds are for the inner wall and the outer wall.
COMMON_WITNESSES = (((46, 208), (-786, -233)), ((207, 412), (-698, -47)))


def trial_numerator(coefficients, mu, parity):
    """Return k times the traveling or selected standing trial at a direction cosine."""
    polynomials = farfield.legendre(farfield.exact_real(mu), len(coefficients) - 1)
    degrees = range(len(coefficients)) if parity is None else range(parity, len(coefficients), 2)
    result = sum(coefficients[ell] * (-farfield.I) ** (ell + 1) * polynomials[ell]
                 for ell in degrees)
    return result / farfield.I if parity == 1 else result


def two_angle_determinant(disk, mu, parity=None):
    """Enclose Im(A(mu) conj(A(1))) in the uniform shape/frequency box."""
    one = Fraction(1)
    a = trial_numerator(disk.coefficients, mu, parity)
    b = trial_numerator(disk.coefficients, one, parity)
    k = farfield.arb(1, farfield.WAVENUMBER_TOL)
    if not k > 0:
        raise ArithmeticError("frequency box must be positive")
    # By reflection, the physical cosine/sine far fields are (A(mu) ± A(-mu))
    # divided by 2 or 2i. Averaging preserves the original uniform error.
    error = k.upper() * disk.error
    product_error = error * (abs(a) + abs(b)) + error**2
    numerator = (a * b.conjugate()).imag + farfield.arb(0, product_error.upper())
    return numerator / k**2


def check_interval(det, lower, upper, label):
    if lower * upper <= 0 or not (det > lower and det < upper):
        raise ArithmeticError(f"{label}: {det}")
    print(f"{label}: determinant in ({lower}, {upper})")


def main():
    farfield.ctx.prec = 256
    source = Path(__file__).with_name("baseline") / "refined_pair.json"
    params = json.loads(source.read_text(), parse_float=Fraction, parse_int=Fraction)["p"]
    if len(params) != 10:
        raise ValueError("expected five inner radius and five gap coefficients")
    inner, gap = params[:5], params[5:]
    outer = [a + b for a, b in zip(inner, gap)]
    tol = farfield.COEFFICIENT_TOL
    disks = {
        "inner": farfield.amplitude_disk(inner, tol),
        "outer": farfield.amplitude_disk(outer, 2 * tol),
    }
    raw_mu = Fraction(9, 25)
    check_interval(two_angle_determinant(disks["inner"], raw_mu), 965, 1311, "traveling, inner")
    check_interval(two_angle_determinant(disks["outer"], raw_mu), -2114, -972, "traveling, outer")
    for parity, (inner_interval, outer_interval) in enumerate(COMMON_WITNESSES):
        sector = ("even", "odd")[parity]
        inner_det = two_angle_determinant(disks["inner"], COMMON_MU, parity)
        outer_det = two_angle_determinant(disks["outer"], COMMON_MU, parity)
        if not (inner_det > 0 and outer_det < 0):
            raise ArithmeticError(f"{sector} opposite orientations not certified")
        check_interval(inner_det, *inner_interval, f"common mu=({COMMON_MU}, 1), inner {sector}")
        check_interval(outer_det, *outer_interval, f"common mu=({COMMON_MU}, 1), outer {sector}")


if __name__ == "__main__":
    main()
