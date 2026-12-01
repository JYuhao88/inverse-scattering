"""Certify a uniform shell-trace gap for every normalized standing quadrature."""

import json
from fractions import Fraction
from pathlib import Path

import certify_refined_farfield as farfield


CELLS = 4
DISTANCE_THRESHOLDS = (Fraction(419, 100000), Fraction(2011, 500000))


def exact_fraction(value):
    return Fraction(int(value.numerator), int(value.denominator))


def as_fmpq(value):
    return farfield.fmpq(value.numerator, value.denominator)


def cell_disks(inner, outer, tol, left, right):
    """Fit in coordinates rescaled by the exact central wavenumber."""
    center = (left + right) / 2
    relative_width = as_fmpq((right - left) / (right + left))
    scaled_tol = as_fmpq(center * tol)
    inner_disk = farfield.amplitude_disk(
        [center * a for a in inner], scaled_tol, relative_width
    )
    outer_disk = farfield.amplitude_disk(
        [center * a for a in outer], 2 * scaled_tol, relative_width
    )
    error = (inner_disk.error + outer_disk.error) / farfield.exact_real(center)
    return inner_disk, outer_disk, error


def parity_flux(inner_disk, outer_disk, error, left, right, parity, boundary_norm):
    """Use Legendre orthogonality to enclose the flux and its bilinear term."""
    pi = farfield.arb.pi()
    k_min, k_max = map(farfield.exact_real, (left, right))
    coefficients = inner_disk.coefficients, outer_disk.coefficients
    if len(coefficients[0]) != len(coefficients[1]):
        raise ArithmeticError("different Legendre trial degrees")
    phase = farfield.I if parity else 1
    terms = [
        (ell, (coefficients[0][ell] - coefficients[1][ell])
         * (-farfield.I) ** (ell + 1) / phase)
        for ell in range(parity, len(coefficients[0]), 2)
    ]
    # The original trial amplitude is the rescaled numerator divided by k.
    trial_norm = (4 * pi * sum(abs(a)**2 / (2 * ell + 1) for ell, a in terms)).sqrt()
    l2 = trial_norm / k_max - (4 * pi).sqrt() * error
    if not l2 > 0:
        raise ArithmeticError("cannot square a nonpositive L2 lower bound")
    flux = k_min * l2**2
    bilinear = 4 * pi * (abs(sum(a for _, a in terms)) / k_min + error)
    margin = flux - bilinear
    if not margin > 0:
        raise ArithmeticError(f"flux does not dominate bilinear term: {margin}")
    return flux, bilinear, margin / (2 * boundary_norm)


def main():
    farfield.ctx.prec = 256
    source = Path(__file__).with_name("baseline") / "refined_pair.json"
    params = json.loads(source.read_text(), parse_float=Fraction, parse_int=Fraction)["p"]
    if len(params) != 10:
        raise ValueError("expected five inner radius and five gap coefficients")
    inner, gap = params[:5], params[5:]
    outer = [a + b for a, b in zip(inner, gap)]
    tol = exact_fraction(farfield.COEFFICIENT_TOL)
    frequency_tol = exact_fraction(farfield.WAVENUMBER_TOL)
    gap_lower = gap[0] - sum(map(abs, gap[1:])) - len(gap) * tol
    if gap_lower <= 0:
        raise ArithmeticError("strict nesting has not been certified")
    k_min, k_max = 1 - frequency_tol, 1 + frequency_tol
    if k_min <= 0:
        raise ArithmeticError("wavenumber must be positive")
    wall_i = farfield.radial_bounds(list(map(farfield.exact_real, inner)), farfield.arb(as_fmpq(tol)))
    wall_o = farfield.radial_bounds(list(map(farfield.exact_real, outer)), farfield.arb(as_fmpq(2 * tol)))
    boundary_norm = farfield.reciprocal_probe_bound(
        wall_i, wall_o, farfield.exact_real(gap_lower), farfield.exact_real(k_max)
    )
    if not (0 < boundary_norm < 28035):
        raise ArithmeticError("the uniform reciprocal trace bound missed its threshold")
    print(f"outer wall L2 upper bound for each inner standing field: {boundary_norm.upper()}", flush=True)
    margins = [[], []]
    for index in range(CELLS):
        left = k_min + index * (k_max - k_min) / CELLS
        right = k_min + (index + 1) * (k_max - k_min) / CELLS
        disk_i, disk_o, error = cell_disks(inner, outer, tol, left, right)
        for parity, label in enumerate(("even", "odd")):
            flux, bilinear, distance = parity_flux(
                disk_i, disk_o, error, left, right, parity, boundary_norm
            )
            margins[parity].append(distance.lower())
            print(f"[{left}, {right}] {label}: Q >= {flux.lower().str(12)}, "
                  f"|q| <= {bilinear.upper().str(12)}, "
                  f"every quadrature distance >= {distance.lower().str(12)}", flush=True)
    for label, bounds, threshold in zip(("even", "odd"), margins, DISTANCE_THRESHOLDS):
        lower = min(bounds)
        if not lower > farfield.exact_real(threshold):
            raise ArithmeticError(f"uniform {label} distance missed {threshold}: {lower}")
        print(f"uniform {label} lower bound: {lower.str(16)} > {threshold}", flush=True)


if __name__ == "__main__":
    main()
