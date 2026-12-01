"""Certify a first Dirichlet gap in the reference solid minus a concentric ball.

All computed bounds are exact rational. The proposed supersolution coefficients
are fixed rational decimals. The proof only requires positivity and the
differential inequality checked here, irrespective of how they were found.
"""

import json
from fractions import Fraction as F
from itertools import zip_longest
from pathlib import Path

from certify_refined_shell_count import (
    PI_LO,
    arctan_partial,
    bernstein_controls,
    radial_polynomial,
    self_check,
)

INNER_CORE = F("13.335")
RADIUS_UPPER = F("16.7")
TARGET_SQUARED = F("1.0004")
SHAPE_TOL = F("0.000005")
WAVENUMBER_TOL = F("0.000001")
SCALED_RADIUS_TOL = F("0.000024")
MAX_BERNSTEIN_DEPTH = 12

# T_j(2x-1) coefficients of a positive comparison function, x = cos²(theta).
WITNESS = tuple(
    map(
        F,
        (
            "0.377668083381",
            "-0.45595031244",
            "-0.100106518531",
            "0.366702730097",
            "-0.253425307122",
            "0.0454450506895",
            "0.049346695411",
            "-0.0416086573433",
            "0.0125318016694",
            "0.000768972397098",
            "-0.0019213091651",
            "0.00060995454678",
            "-0.0000606008660525",
            "0.00000943641302973",
            "-0.0000153672439974",
            "0.00000615855535448",
            "-0.000000680673732721",
            "0.000000128783131816",
            "-0.000000207998441792",
            "0.0000000743219064742",
            "-0.00000000245159932343",
            "0.000000000245119997363",
            "-0.00000000250027832179",
            "0.0000000005256766521",
            "0.000000000258080998345",
            "-0.0000000000770441845142",
            "-0.00000000000608351980712",
        ),
    )
)


def add(left, right):
    return tuple(a + b for a, b in zip_longest(left, right, fillvalue=F(0)))


def scale(poly, scalar):
    return tuple(scalar * coefficient for coefficient in poly)


def multiply(left, right):
    product = [F(0)] * (len(left) + len(right) - 1)
    for i, a in enumerate(left):
        for j, b in enumerate(right):
            product[i + j] += a * b
    return tuple(product)


def derivative(poly):
    return tuple(i * coefficient for i, coefficient in enumerate(poly) if i)


def shifted_chebyshev_sum(coefficients):
    previous = (F(1),)
    current = (F(-1), F(2))
    twice_variable = (F(-2), F(4))
    total = scale(previous, coefficients[0])
    for coefficient in coefficients[1:]:
        total = add(total, scale(current, coefficient))
        previous, current = (
            current,
            add(multiply(twice_variable, current), scale(previous, -1)),
        )
    return total


def certify_positive(poly, label):
    """Cover [0,1] by dyadic intervals with strictly positive Bernstein rows."""
    stack = [(F(0), F(1), 0)]
    certified = 0
    while stack:
        left, right, depth = stack.pop()
        if min(bernstein_controls(poly, left, right)) > 0:
            certified += 1
            continue
        if depth >= MAX_BERNSTEIN_DEPTH:
            raise ArithmeticError(f"{label}: failed to certify on [{left}, {right}]")
        split = (left + right) / 2
        stack.extend(((left, split, depth + 1), (split, right, depth + 1)))
    print(f"{label}: strict positivity on {certified} exact dyadic panels")


def main():
    self_check()
    path = Path(__file__).with_name("baseline") / "refined_pair.json"
    coefficients = json.loads(path.read_text(), parse_float=F, parse_int=F)["p"][:5]
    if len(coefficients) != 5:
        raise ArithmeticError("expected five frozen inner coefficients")
    actual_deviation = SHAPE_TOL + WAVENUMBER_TOL * (
        sum(abs(a) for a in coefficients) + SHAPE_TOL
    )
    if actual_deviation >= SCALED_RADIUS_TOL:
        raise ArithmeticError("the scaled radius budget was insufficient")
    center = radial_polynomial(coefficients)
    envelope = add(center, (SCALED_RADIUS_TOL,))
    certify_positive(add(center, (-SCALED_RADIUS_TOL - INNER_CORE,)), "inner inclusion")
    certify_positive(add((RADIUS_UPPER,), scale(envelope, -1)), "outer radius")
    # The spherical volume formula integrates the polynomial in mu^2 exactly.
    # Machin's identity and the alternating arctangent series bound pi above.
    pi_upper = 16 * arctan_partial(F(1, 5), 13) - 4 * arctan_partial(F(1, 239), 8)
    radius_cubed = multiply(envelope, multiply(envelope, envelope))
    volume_upper = (
        4 * pi_upper / 3 * sum(c / (2 * j + 1) for j, c in enumerate(radius_cubed))
    )
    chamber_volume_lower = 4 * PI_LO**4 / 3
    if not (
        volume_upper - 2 * chamber_volume_lower < 17400
        and volume_upper - 4 * chamber_volume_lower < 17141
    ):
        raise ArithmeticError("the same-data comparison volume cutoffs failed")
    print(
        "certified scaled volume cutoffs: 17400, or 17141 with common axial mirror symmetry"
    )
    thickness = add(envelope, (-INNER_CORE,))

    positive_comparison = shifted_chebyshev_sum(WITNESS)
    first = derivative(positive_comparison)
    second = derivative(first)
    spherical_laplacian = add(
        multiply((F(2), F(-6)), first),
        multiply((F(0), F(4), F(-4)), second),
    )
    comparison = add(
        scale(positive_comparison, TARGET_SQUARED),
        scale(spherical_laplacian, 1 / RADIUS_UPPER**2),
    )
    inequality = add(
        scale(positive_comparison, PI_LO**2),
        scale(multiply(multiply(thickness, thickness), comparison), -1),
    )
    certify_positive(positive_comparison, "angular comparison function")
    certify_positive(inequality, "angular differential inequality")
    print("certified: lambda_1(D_scaled minus B_13.335) >= 1.0004 > 1")


if __name__ == "__main__":
    main()
