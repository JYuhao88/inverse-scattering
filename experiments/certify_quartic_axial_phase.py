"""Certify a phase-independent two-point physical field bound above the quartic."""

from flint import acb, arb, ctx, fmpq

from certify_quartic_outer_barrier import fit_shifted, reciprocal_error, wall_rms
from certify_refined_farfield import I, exact_real, hankel


def trial_on_axis(trial, sign, height):
    shifted_radius = height + fmpq(7, 10)
    return (6 * sign * I * height).exp() + sum(
        a * h for a, h in zip(trial, hankel(6 * shifted_radius, len(trial) - 1))
    )


def phase_bound(a, b, error):
    """Lower bound |det| / sum of row norms for the physical two-point matrix."""
    determinant = abs((a.conjugate() * b).imag)
    norm_sum = abs(a) + abs(b)
    numerator = determinant - error * (norm_sum + error)
    if not numerator > 0:
        raise ArithmeticError("could not certify a nondegenerate physical matrix")
    return (numerator / (norm_sum + 2 * error)).lower()


def certify():
    ctx.prec = 256
    base_radius = arb(11) / 5
    heights = (fmpq(8, 5), fmpq(9, 5))
    if not heights[0] + fmpq(7, 10) >= fmpq(11, 5):
        raise ArithmeticError("observation points must be in the validated receiver region")
    print(f"axial observation heights {heights[0]}, {heights[1]}", flush=True)
    for sign, threshold, pressure_threshold in (
        (1, fmpq(19, 500), fmpq(987, 100)),
        (-1, fmpq(23, 100), fmpq(28, 5)),
    ):
        proposed, _ = fit_shifted(sign, 0.7, 36)
        trial = [acb(exact_real(float(a.real)), exact_real(float(a.imag))) for a in proposed]
        residual = wall_rms(trial, sign)
        error = reciprocal_error(residual, base_radius)
        if not error < fmpq(287, 10**12):
            raise ArithmeticError("the reference reciprocal point-error bound failed")
        print(f"{sign=:+}: flat wall RMS <= {residual}; point error <= {error}", flush=True)
        samples = [trial_on_axis(trial, sign, arb(z)) for z in heights]
        lower = phase_bound(*samples, error)
        if not lower > threshold:
            raise ArithmeticError("the strict physical phase margin failed")
        print(f"{sign=:+}: physical phase bound >= {lower} > {threshold}", flush=True)
        z = heights[1]
        scattered = samples[1] - (6 * sign * I * z).exp()
        pressure_lower = (4 * arb.pi() * (z - 1) * (abs(scattered) - error)).lower()
        if not pressure_lower > pressure_threshold:
            raise ArithmeticError("the strict physical Neumann-mass lower bound failed")
        print(f"{sign=:+}: at height {z}, 4*pi*(z-1)*|scattered| "
              f">= {pressure_lower} > {pressure_threshold}", flush=True)


if __name__ == "__main__":
    certify()
