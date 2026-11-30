"""Exact certificate for the two fitted Schwarz branches and the inner source cap.

The ten JSON decimals are centers of independent real parameter intervals.
Certify both the original radius 1e-5 and a wider radius 0.03.
The first five are the inner Legendre coefficients and the last five are
the gap coefficients. Every sign check uses rational Bernstein controls.
"""

import json
from fractions import Fraction as F
from pathlib import Path

from certify_refined_shell_count import (
    EVEN_LEGENDRE,
    TOL,
    bernstein_controls,
    radial_polynomial,
)

SOURCE_CAP_DENOMINATOR = F(8)


def add(p, q):
    return tuple(
        (p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0)
        for i in range(max(len(p), len(q)))
    )


def scale(c, p):
    return tuple(c * coefficient for coefficient in p)


def times_t_power(p, exponent):
    return (F(0),) * exponent + tuple(p)


def mul(p, q):
    result = [F(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            result[i + j] += a * b
    return tuple(result)


def power(p, exponent):
    result = (F(1),)
    for _ in range(exponent):
        result = mul(result, p)
    return result


def evaluate(p, t):
    value = F(0)
    for coefficient in reversed(p):
        value = coefficient + t * value
    return value


def divide_t_minus_one(p):
    """Exact division by t-1, rejecting a nonzero remainder."""
    quotient = [F(0)] * (len(p) - 1)
    for i in range(len(p) - 1, 0, -1):
        quotient[i - 1] = p[i] + (quotient[i] if i < len(quotient) else 0)
    if p[0] + quotient[0] != 0:
        raise ArithmeticError("expected a factor t-1")
    return tuple(quotient)


def schwarz_numerator(poly):
    """t^8 P(-((t-1/t)/2)^2) for P in powers of mu^2."""
    h_num_squared = (F(1), F(0), F(-2), F(0), F(1))
    result = (F(0),)
    for j, coefficient in enumerate(poly):
        term = scale(coefficient * F(-1, 4) ** j, power(h_num_squared, j))
        result = add(result, times_t_power(term, 8 - 2 * j))
    return result


def derivative_numerator(p, denominator_power):
    """t P' - d P is the numerator of (P/t^d)'."""
    return tuple(
        (j - denominator_power) * coefficient for j, coefficient in enumerate(p)
    )


def from_legendre(coeffs, basis):
    result = (F(0),)
    for coefficient, polynomial in zip(coeffs, basis):
        result = add(result, scale(coefficient, polynomial))
    return result


def bounds(coeffs, radius, basis, left, right, offset=(F(0),)):
    """Enclose the affine expression for all coefficient and variable values."""
    midpoint = bernstein_controls(
        add(from_legendre(coeffs, basis), offset), left, right
    )
    envelope = (
        sum(
            max(abs(v) for v in bernstein_controls(polynomial, left, right))
            for polynomial in basis
        )
        * radius
    )
    return min(midpoint) - envelope, max(midpoint) + envelope


def certify_positive(
    label, coeffs, radius, basis, left, right, offset=(F(0),), depth=0
):
    margin, _ = bounds(coeffs, radius, basis, left, right, offset)
    if margin > 0:
        return 1, margin
    if depth >= 14 or left == right:
        raise ArithmeticError(f"{label}: positive sign unresolved on [{left}, {right}]")
    mid = (left + right) / 2
    n1, lo1 = certify_positive(
        label, coeffs, radius, basis, left, mid, offset, depth + 1
    )
    n2, lo2 = certify_positive(
        label, coeffs, radius, basis, mid, right, offset, depth + 1
    )
    return n1 + n2, min(lo1, lo2)


def report(label, coeffs, radius, basis, left, right, offset=(F(0),)):
    cells, margin = certify_positive(label, coeffs, radius, basis, left, right, offset)
    # The output rounds down a strictly positive certified rational margin.
    unit = 10**9
    floor_margin = (margin.numerator * unit) // margin.denominator
    print(
        f"{label}: positive on [{left}, {right}] ({cells} cells; lower bound {F(floor_margin, unit)})"
    )


def check_source_cap(inner, radius):
    # With u=mu^2, sqrt(1-u) <= 1-u/2. It suffices that
    # R(u)^2/8 + R(u)/2 >= (R(u)-R(0))/u. The right side is a polynomial.
    divided = tuple(tuple(p[1:]) or (F(0),) for p in EVEN_LEGENDRE)
    lower_radius, upper_difference = None, None
    for j in range(32):
        left, right = F(j, 32), F(j + 1, 32)
        radial_lower, _ = bounds(inner, radius, EVEN_LEGENDRE, left, right)
        _, difference_upper = bounds(inner, radius, divided, left, right)
        if radial_lower <= 0:
            raise ArithmeticError("the source cap requires a positive radius")
        margin = (
            radial_lower**2 / SOURCE_CAP_DENOMINATOR
            + radial_lower / 2
            - difference_upper
        )
        if margin <= 0:
            raise ArithmeticError(f"source cap unresolved on [{left}, {right}]")
        lower_radius = (
            radial_lower if lower_radius is None else min(lower_radius, radial_lower)
        )
        upper_difference = (
            difference_upper
            if upper_difference is None
            else max(upper_difference, difference_upper)
        )
    print("source cap: rho <= R_i(0) + z^2/8 on every real inner-wall point")
    print(f"  min R_i >= {lower_radius}; max (R_i(u)-R_i(0))/u <= {upper_difference}")


def self_check(basis):
    # Independently evaluate the Laurent substitution at two rational t.
    for t in (F(1), F(7, 5), F(3, 2)):
        u = -(((t - 1 / t) / 2) ** 2)
        for original, transformed in zip(EVEN_LEGENDRE, basis):
            if evaluate(transformed, t) != t**8 * evaluate(original, u):
                raise ArithmeticError(
                    "Schwarz parameter substitution self-check failed"
                )
    for polynomial in basis:
        shifted = add(polynomial, times_t_power((-evaluate(polynomial, F(1)),), 7))
        if add(mul((F(-1), F(1)), divide_t_minus_one(shifted)), scale(-1, shifted)) != (
            F(0),
        ) * len(shifted):
            raise ArithmeticError("height factorization self-check failed")
    # The imported polynomial representation must give the same simple test.
    if radial_polynomial((F(0), F(1), F(0), F(0), F(0)))[:2] != EVEN_LEGENDRE[1]:
        raise ArithmeticError("Legendre coefficient ordering mismatch")


def negative(basis):
    return tuple(scale(-1, p) for p in basis)


def certify_box(
    inner, gap, basis, *, radius, root_left, root_right, height_cap, equator_floor
):
    outer = [a + b for a, b in zip(inner, gap)]
    dx = tuple(derivative_numerator(p, 9) for p in basis)
    dy = tuple(derivative_numerator(p, 7) for p in basis)
    dg = tuple(divide_t_minus_one(derivative_numerator(p, 8)) for p in basis)
    rise = tuple(
        divide_t_minus_one(add(p, times_t_power((-evaluate(p, F(1)),), 7)))
        for p in basis
    )
    zero, one = F(0), F(1)
    if not one < root_left < root_right or radius <= 0:
        raise ValueError("invalid crossing bracket or coefficient radius")
    print(
        f"\nIndependent coefficient half-width {radius}; root bracket ({root_left}, {root_right})"
    )
    # Here the polynomial variable is u = mu^2 on the physical wall.
    report("real inner radius on u=mu^2", inner, radius, EVEN_LEGENDRE, zero, one)
    report(
        "real outer-minus-inner radius on u=mu^2", gap, radius, EVEN_LEGENDRE, zero, one
    )

    report("equatorial gap R_o(0)-R_i(0)", gap, radius, basis, one, one)
    report("gap at left bracket", gap, radius, basis, root_left, root_left)
    report(
        "negative gap at right bracket",
        gap,
        radius,
        negative(basis),
        root_right,
        root_right,
    )
    report(
        "negative gap derivative numerator divided by t-1",
        gap,
        radius,
        negative(dg),
        one,
        root_right,
    )
    report(
        f"R_i(0)-{equator_floor}",
        inner,
        radius,
        basis,
        one,
        one,
        offset=(-equator_floor,),
    )
    # Outer coefficients are sums of fitted inner and fitted gap coefficients.
    for label, center, tolerance in (
        ("inner", inner, radius),
        ("outer", outer, 2 * radius),
    ):
        report(f"{label} x numerator", center, tolerance, basis, one, root_right)
        report(
            f"{label} negative x derivative numerator",
            center,
            tolerance,
            negative(dx),
            one,
            root_right,
        )
        report(
            f"{label} height rise divided by t-1",
            center,
            tolerance,
            rise,
            one,
            root_right,
        )
        report(
            f"{label} height clearance numerator",
            center,
            tolerance,
            negative(basis),
            one,
            root_right,
            offset=times_t_power((height_cap,), 7),
        )
        report(
            f"{label} negative y derivative numerator on root bracket",
            center,
            tolerance,
            negative(dy),
            root_left,
            root_right,
        )
    check_source_cap(inner, radius)
    if SOURCE_CAP_DENOMINATOR <= height_cap - equator_floor:
        raise ArithmeticError("source cap curvature is not strict enough")
    # At the unique gap zero, the common R is positive. The determinant of
    # (x_i', y_i') and (x_o', y_o') is -2 R (R_o-R_i)'/t, hence nonzero.
    print(
        f"certified: unique transverse intersection in the bracket, x>0, y<{height_cap}"
    )
    print("both branches have dx/dt<0 and dy/dt<0 there, with distinct positive dy/dx")
    print(
        f"all checks cover the full independent ten-coefficient box of radius {radius}"
    )


def main():
    source = Path(__file__).with_name("baseline") / "refined_pair.json"
    params = json.loads(source.read_text(), parse_float=F, parse_int=F)["p"]
    if len(params) != 10:
        raise ValueError("expected five inner and five gap coefficients")
    inner, gap = params[:5], params[5:]
    basis = tuple(map(schwarz_numerator, EVEN_LEGENDRE))
    self_check(basis)
    certify_box(
        inner,
        gap,
        basis,
        radius=TOL,
        root_left=F("1.494"),
        root_right=F("1.496"),
        height_cap=F(22),
        equator_floor=F(16),
    )
    certify_box(
        inner,
        gap,
        basis,
        radius=F("0.03"),
        root_left=F("1.471"),
        root_right=F("1.521"),
        height_cap=F("22.25"),
        equator_floor=F("15.9"),
    )


if __name__ == "__main__":
    main()
