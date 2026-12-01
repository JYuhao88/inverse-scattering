"""Certify a clear sphere and ray around the frozen inner obstacle.

The first five frozen coefficients are the box center. Use the scaled spatial
coordinate k*x so the incident and outgoing trials always use wavenumber one.
SciPy proposes a trial, and Arb certifies every inequality over the box.
The shape bounds apply to arbitrary positive C1 radial functions with
supremum radius deviation 5e-6 and spherical gradient deviation 0.05.
The independent wavenumber and incident-direction chord budgets are 1e-6.
"""

import json
from fractions import Fraction
from pathlib import Path

from certify_refined_exterior_ray import verify_equatorial_ray
from certify_refined_farfield import (
    DEGREE,
    I,
    amplitude_disk,
    exact_real,
    hankel,
    legendre,
)
from flint import arb, ctx, fmpq

RADIUS = fmpq(177, 10)
INNER_LOWER = fmpq(147, 10)
INNER_UPPER = fmpq(167, 10)
SWEEP_CELLS = 4096
COEFFICIENT_TOL = fmpq(1, 10**6)
WAVENUMBER_TOL = fmpq(1, 10**6)
INCIDENCE_CHORD_TOL = fmpq(1, 10**6)
SPHERICAL_GRADIENT_TOL = fmpq(1, 20)


def evaluate_sphere(shape, trial, radius, cells):
    """Bound the real meridian radius and the modulus on the observation sphere."""
    step = arb.pi() / cells
    hankel_weights = [a * h for a, h in zip(trial, hankel(radius, DEGREE))]
    # P_l(cos theta) is a cosine polynomial of degree l with nonnegative
    # Fourier weights of total mass one, bounding its j-th derivative by l^j.
    wall_slope = sum(2 * j * abs(a) for j, a in enumerate(shape))
    field_curvature = (
        radius
        + radius**2
        + sum(ell**2 * abs(a) for ell, a in enumerate(hankel_weights))
    )
    interpolation_error = step**2 * field_curvature / 8
    minimum_radius = None
    maximum_radius = None
    minimum_field = None
    previous = None
    for j in range(cells + 1):
        x = (j * step).cos()
        polynomials = legendre(x, DEGREE)
        r_wall = sum(a * polynomials[2 * m] for m, a in enumerate(shape))
        value = (I * radius * x).exp() + sum(
            a * p for a, p in zip(hankel_weights, polynomials)
        )
        lo, hi = r_wall.lower(), r_wall.upper()
        minimum_radius = lo if minimum_radius is None else min(minimum_radius, lo)
        maximum_radius = hi if maximum_radius is None else max(maximum_radius, hi)
        if previous is not None:
            # The interpolation segment's squared norm is the affine
            # interpolation of squared endpoint norms minus t(1-t)|delta|².
            line_squared = min(abs(value).lower(), abs(previous).lower()) ** 2
            line_squared -= abs(value - previous) ** 2 / 4
            if not line_squared > 0:
                raise ArithmeticError(
                    f"angular panel {j} has inconclusive linear bound"
                )
            field_lower = (line_squared.sqrt() - interpolation_error).lower()
            minimum_field = (
                field_lower
                if minimum_field is None
                else min(minimum_field, field_lower)
            )
        previous = value
    if minimum_field is None:
        raise ValueError("the angular sweep needs at least one cell")
    radius_error = step * wall_slope / 2
    return (
        minimum_radius - radius_error,
        maximum_radius + radius_error,
        wall_slope,
        minimum_field,
    )


def pointwise_error(residual_rms, inner_lower, inner_upper, slope, radius):
    """Weighted point-source estimate for all observations of norm at least radius."""
    weight_upper = inner_upper + slope**2 / inner_lower
    gap_squared = (radius - inner_upper) ** 2
    radial_product = radius * inner_lower
    angular_l2 = (
        arb.pi() / radial_product * (1 + 4 * radial_product / gap_squared).log()
    )
    angular_l4 = 4 * arb.pi() / (gap_squared * (gap_squared + 4 * radial_product))
    # For r >= radius both integral majorants I2(r) and r²I4(r)
    # decrease. For the latter, divide the denominator by r² and
    # use the increase of (r - inner_upper)²/r.
    kernel_square = radius**2 * angular_l4 + 4 * inner_upper**2 * angular_l2
    return weight_upper * residual_rms * (kernel_square / 2).sqrt()


def main():
    ctx.prec = 256
    path = Path(__file__).with_name("baseline") / "refined_pair.json"
    inner_exact = json.loads(
        path.read_text(), parse_float=Fraction, parse_int=Fraction
    )["p"][:5]
    if len(inner_exact) != 5:
        raise ValueError("expected five frozen inner radius coefficients")
    disk = amplitude_disk(inner_exact, COEFFICIENT_TOL, WAVENUMBER_TOL)
    shape = [exact_real(a) for a in inner_exact]
    delta = arb(COEFFICIENT_TOL)
    epsilon = arb(WAVENUMBER_TOL)
    radius = arb(RADIUS)
    lower, upper, slope, trial_minimum = evaluate_sphere(
        shape, disk.coefficients, radius, SWEEP_CELLS
    )
    # Bound the scaled radius and gradient, including shape/frequency
    # cross terms: k*R_new - R_frozen = (k-1)*R_new + (R_new-R_frozen).
    radial_tol = len(shape) * delta
    gradient_tol = arb(SPHERICAL_GRADIENT_TOL)
    radius_deviation = radial_tol + epsilon * (sum(abs(a) for a in shape) + radial_tol)
    lower -= radius_deviation
    upper += radius_deviation
    slope_box = (1 + epsilon) * (slope + gradient_tol)
    if not (lower > arb(INNER_LOWER) and upper < arb(INNER_UPPER)):
        raise ArithmeticError("the certified inner radii missed the target bounds")
    if not (radius - arb(INNER_LOWER) < arb.pi() and radius > arb(INNER_UPPER)):
        raise ArithmeticError(
            "the enclosing sphere did not meet the radial thickness target"
        )
    error_geometry = (
        arb(INNER_LOWER),
        arb(INNER_UPPER),
        slope_box,
        radius,
    )
    # amplitude_disk's radial Taylor estimate uses only the uniform argument
    # deviation above. For nonaxisymmetric shapes, use the normalized flat
    # product RMS in theta and phi. Each reference Taylor term is independent
    # of phi and the perturbing radius has a pointwise uniform bound, so the
    # same Minkowski estimate applies.
    error = pointwise_error(disk.box_rms, *error_geometry)
    center_error = pointwise_error(
        disk.center_rms,
        arb(INNER_LOWER),
        arb(INNER_UPPER),
        slope,
        radius,
    )
    chord = arb(INCIDENCE_CHORD_TOL)
    # The unchanged outgoing trial is paired with the tilted incident wave.
    # For real X the incident increment is at most |X| times the chord.
    tilted_rms = disk.box_rms + arb(INNER_UPPER) * chord
    tilted_error = pointwise_error(tilted_rms, *error_geometry)
    physical_minimum = trial_minimum - error
    tilted_minimum = trial_minimum - radius * chord - tilted_error
    ray_trial = verify_equatorial_ray(disk.coefficients, radius)
    ray_physical = ray_trial + error
    tilted_ray_physical = ray_trial + tilted_error
    print(
        f"scaled inner radius bounds: ({lower.lower().str(12)}, {upper.upper().str(12)})"
    )
    print(f"central trial wall RMS upper bound: {disk.center_rms.upper().str(12)}")
    print(f"box trial wall RMS upper bound: {disk.box_rms.upper().str(12)}")
    print(f"trial spherical modulus lower bound: {trial_minimum.lower().str(12)}")
    print(f"box physical pointwise error upper bound: {error.upper().str(12)}")
    print(
        f"central physical spherical modulus lower bound: {(trial_minimum - center_error).lower().str(12)}"
    )
    print(
        f"box physical spherical modulus lower bound: {physical_minimum.lower().str(12)}"
    )
    print(f"equatorial ray trial scatter upper bound: {ray_trial.str(12)}")
    print(
        f"central equatorial ray physical scatter upper bound: {(ray_trial + center_error).upper().str(12)}"
    )
    print(
        f"box equatorial ray physical scatter upper bound: {ray_physical.upper().str(12)}"
    )
    print(f"tilted box wall RMS upper bound: {tilted_rms.upper().str(12)}")
    print(
        f"tilted box physical pointwise error upper bound: {tilted_error.upper().str(12)}"
    )
    print(
        f"tilted box physical spherical modulus lower bound: {tilted_minimum.lower().str(12)}"
    )
    print(
        f"tilted box physical ray scatter upper bound: {tilted_ray_physical.upper().str(12)}"
    )
    if not trial_minimum - center_error > arb(fmpq(796, 10**5)):
        raise ArithmeticError(
            "the central physical spherical margin did not exceed 0.00796"
        )
    if not ray_trial + center_error < arb(fmpq(711066, 10**6)):
        raise ArithmeticError(
            "the central physical ray scatter bound did not meet 0.711066"
        )
    if not (
        physical_minimum > arb(fmpq(37, 10**4))
        and ray_physical < arb(fmpq(715325, 10**6))
    ):
        raise ArithmeticError(
            "the physical sphere and ray were not both certified throughout the box"
        )

    if not (
        tilted_minimum > arb(fmpq(874, 10**6))
        and tilted_ray_physical < arb(fmpq(71814, 10**5))
    ):
        raise ArithmeticError(
            "the tilted physical sphere and ray bounds were not certified"
        )


if __name__ == "__main__":
    main()
