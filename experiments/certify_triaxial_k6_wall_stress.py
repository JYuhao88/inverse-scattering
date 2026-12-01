"""Enclose the finite exact L<50 wall-stress maximum for k=6."""

import argparse

from certify_triaxial_core_angular import components, coordinate, run_sector
from certify_triaxial_radial_transfer import outgoing_log_derivative
from flint import acb, acb_mat, arb, arb_mat, ctx


def finite_wall(degree):
    coefficients = {(n, m): acb(0) for n in range(degree + 1) for m in range(-n, n + 1)}
    error = arb(0)
    counted = 0
    for sine in (0, 1):
        for m_parity in (0, 1):
            for z_parity in (0, 1):
                records, modes, trials, errors = run_sector(
                    degree, sine, m_parity, z_parity, return_trials=True, k=6
                )
                amplitudes = []
                for record, (distance, _) in zip(records, errors):
                    tau, eta = arb(record["tau"]), arb(record["eta"])
                    if not tau < 119:
                        raise ArithmeticError("height-14 outgoing bound requires tau<119")
                    slope = outgoing_log_derivative(
                        tau, eta, acb(1, 14), 0, 1, k=6, step_size="1/20"
                    )
                    incident = acb(*map(arb, record["inc"]))
                    incident_r = acb(*map(arb, record["inc_r"]))
                    amplitude = incident_r - slope * incident
                    error += amplitude.abs_upper() * distance
                    amplitudes.append(amplitude)
                counted += len(records)

                # Reconstruct in round complex harmonics from the tesseral trials.
                amplitudes_cartesian = arb_mat([[x.real, x.imag] for x in amplitudes])
                profile = trials * amplitudes_cartesian
                phase = acb(0, -1) if sine else acb(1)
                for j, mode in enumerate(modes):
                    value = phase * acb(profile[j, 0], profile[j, 1])
                    for member, factor in components(mode, sine):
                        coefficients[member] += factor * value
    if counted != 561:
        raise ArithmeticError("the prescribed joint projector must have rank 561")
    return coefficients, error.upper(), counted


def polar_fourier(degree, z, coefficients):
    """Fourier coefficients in longitude at one fixed latitude."""
    base = 1 / (4 * arb.pi()).sqrt()
    horizontal = (1 - z**2).sqrt()
    result = [acb(0) for _ in range(2 * degree + 1)]
    for m in range(degree + 1):
        if m:
            base *= -(arb(2 * m + 1) / (2 * m)).sqrt() * horizontal
        below, current = arb(0), base
        for n in range(m, degree + 1):
            result[degree + m] += coefficients[n, m] * current
            if m:
                result[degree - m] += (-1) ** m * coefficients[n, -m] * current
            if n < degree:
                z_entries = coordinate((n, m), "z")
                low = z_entries.get((n - 1, m), arb(0))
                high = z_entries[n + 1, m]
                below, current = current, (z * current - low * below) / high
    return result


def wall_quadrature(coefficients, degree, geometric_degree):
    # Exact for restrictions of Cartesian polynomials of total degree <= max_degree.
    max_degree = 2 * degree + 2 * geometric_degree + 1
    n_polar = (max_degree + 2) // 2
    n_azimuth = max_degree + 1
    polar = [arb.legendre_p_root(n_polar, j, weight=True) for j in range(n_polar)]
    circle = [(acb(0, 2 * arb.pi() * j / n_azimuth)).exp() for j in range(n_azimuth)]
    dy = 2 * arb.pi() / n_azimuth
    fourier = acb_mat([polar_fourier(degree, z, coefficients) for z, _ in polar])
    exponentials = acb_mat([
        [w**m for w in circle] for m in range(-degree, degree + 1)
    ])
    sampled = fourier * exponentials

    integrals = [arb(0) for _ in range(4)]
    for i, (z, dz) in enumerate(polar):
        horizontal = (1 - z**2).sqrt()
        for j, w in enumerate(circle):
            x, y = horizontal * w.real, horizontal * w.imag
            a, b = x / 3, y / 2
            q = a**2 + b**2 + z**2
            field = sampled[i, j]
            weight = 6 * dy * dz * (field.real**2 + field.imag**2) / q
            integrals[0] += weight
            for axis, value in enumerate((a, b, z)):
                integrals[axis + 1] += weight * value
    return integrals, n_polar, n_azimuth


def certify(degree, geometric_degree, threshold):
    coefficients, reconstruction_error, counted = finite_wall(degree)
    integrals, n_polar, n_azimuth = wall_quadrature(coefficients, degree, geometric_degree)
    field_norm_squared = sum((a.real**2 + a.imag**2 for a in coefficients.values()), arb(0))
    radius = arb("9/25")
    core_axes_squared = (8 + radius**2, 3 + radius**2, radius**2)
    chi = max((a / d).upper() for a, d in zip(core_axes_squared, (9, 4, 1))).sqrt()
    assert chi < 1
    reciprocal_error = 9 * (arb(8) / 9) ** (geometric_degree + 1)
    mass_error = 6 * reciprocal_error * (1 + chi) * field_norm_squared
    center_term = sum(
        (axis * b**2 for axis, b in zip(core_axes_squared, integrals[1:])), arb(0)
    ).sqrt()
    finite_trial_upper = (integrals[0] + center_term + mass_error).upper()
    # The pointwise coefficient of the positive stress norm is <=108.
    finite_exact_upper = (
        finite_trial_upper.sqrt() + arb(108).sqrt() * reconstruction_error
    ).upper() ** 2
    # The simpler center-zero stress is useful for a separate high tail estimate.
    trial_zero_upper = (integrals[0] + 6 * reciprocal_error * field_norm_squared).upper()
    finite_zero_norm = (trial_zero_upper.sqrt() + arb(54).sqrt() * reconstruction_error).upper()
    print("Counted L<50 modes:", counted)
    print("Gauss and azimuth nodes:", n_polar, n_azimuth)
    print("L² reconstruction error:", reconstruction_error)
    print("Wall annular quadrature coefficients:", *integrals)
    print("Quadrature reciprocal correction:", mass_error.upper())
    print("Center-zero exact finite weighted norm upper:", finite_zero_norm)
    print("Finite exact pressure maximum over the core upper:", finite_exact_upper.upper())
    if not finite_exact_upper < threshold:
        raise ArithmeticError(f"certified finite pressure does not lie below {threshold}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=44)
    parser.add_argument("--geometric-degree", type=int, default=96)
    parser.add_argument("--threshold", default="3333.438")
    args = parser.parse_args()
    if args.degree < 1 or args.geometric_degree < 0:
        parser.error("degree must be positive and geometric degree nonnegative")
    ctx.prec = 128
    certify(args.degree, args.geometric_degree, arb(args.threshold))


if __name__ == "__main__":
    main()
