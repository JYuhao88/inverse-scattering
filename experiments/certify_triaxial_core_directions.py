"""Certify the triaxial core sign simultaneously in every incident direction."""

import argparse
from functools import cache
from math import factorial
from random import Random

# The angular checker sets bounded BLAS threading before importing NumPy.
from certify_triaxial_core_angular import coordinate, run_sector
from certify_triaxial_radial_transfer import (
    outgoing_log_derivative,
    real_radial_branches,
)
from flint import acb, arb, arb_mat, ctx, fmpq


@cache
def normalization(n, m):
    ratio = fmpq((2 * n + 1) * factorial(n - m), factorial(n + m))
    return (arb(ratio) / (4 * arb.pi())).sqrt()


def polar(n, m, z):
    if z == 1 or z == -1:
        return arb(0) if m else normalization(n, 0) * z**n
    return normalization(n, m) * z.legendre_p(n, m)


def tesseral(n, m, sine, direction):
    x, y, z = direction
    if not m:
        return polar(n, m, z)
    amplitude = polar(n, m, z) * arb(2).sqrt()
    phase = (acb(x, y) / (x * x + y * y).sqrt()) ** m
    return amplitude * (phase.imag if sine else phase.real)


def stereographic(u, v):
    q = 1 + u * u + v * v
    return arb(2 * u / q), arb(2 * v / q), arb((1 - u * u - v * v) / q)


def probes():
    rng = Random(1914)
    for _ in range(40):
        yield stereographic(
            fmpq(rng.randint(1, 96), 100), fmpq(rng.randint(1, 96), 100)
        )


def dot(matrix, count, column, values):
    return sum(
        (matrix[i, column] * values[i] for i in range(count)), type(values[0])(0)
    )


def add_error(value, radius):
    radius = arb(0, radius.abs_upper())
    return value + acb(radius, radius)


def incident_functions(direction):
    x, y, z = direction
    wx, wy, wz = 3 * x, 2 * y, z
    length = (wx * wx + wy * wy + wz * wz).sqrt()
    arg = 5 * length
    azimuth = acb(wx, -wy) / (wx * wx + wy * wy).sqrt()
    vertical = wz / length
    derivative_directions = (
        ("+", acb(x / 6, -y / 4)),
        ("-", acb(x / 6, y / 4)),
        ("z", acb(z)),
    )

    @cache
    def bessel(n):
        return (arb.pi() / (2 * arg)).sqrt() * arg.bessel_j(arb(n) + arb(1) / 2)

    @cache
    def incident(n, m):
        if m < 0:
            return (-1) ** (n - m) * incident(n, -m).conjugate()
        return (
            4
            * arb.pi()
            * acb(0, 1) ** n
            * bessel(n)
            * polar(n, m, vertical)
            * azimuth**m
        )

    @cache
    def derivative(n, m):
        return acb(0, 5) * sum(
            (
                factor.conjugate() * entry * incident(*other)
                for axis, factor in derivative_directions
                for other, entry in coordinate((n, m), axis).items()
            ),
            acb(0),
        )

    return incident, derivative


def tesseral_projection(function, n, m, sine):
    if not m:
        return function(n, 0)
    value = (function(n, m) + (-1) ** (m + sine) * function(n, -m)) / arb(2).sqrt()
    return acb(0, 1) * value if sine else value


def calibration(degree, sine, m_parity, z_parity):
    records, modes, trials, errors = run_sector(
        degree, sine, m_parity, z_parity, return_trials=True
    )
    active = []
    for j, record in enumerate(records):
        tau = arb(record["tau"])
        eta = arb(record["eta"])
        if tau >= 25:
            continue
        if not tau < 25:
            raise ArithmeticError(
                "joint eigenvalue interval meets the high-mode cutoff"
            )
        active.append((j, tau, eta))

    # Both point values and choices of probe are made in Arb. The maximizer is
    # only a proposal; the explicit interval check below certifies the division.
    points = list(probes())
    trial_at_probes = (
        arb_mat(
            [
                [tesseral(n, m, sine, direction) for n, m in modes]
                for direction in points
            ]
        )
        * trials
    )
    waves = {}
    calibrated_weights = []
    proxy_errors = [arb(0) for _ in range(4)]
    rad = arb("9/25")
    jac = ((rad**2 + 8) * (rad**2 + 3)).sqrt()
    sqrt_area = (4 * arb.pi()).sqrt()
    trial_sup = (degree + 1) / sqrt_area
    for j, tau, eta in active:
        distance, sup_error = errors[j]
        point = max(
            range(len(points)), key=lambda i: abs(trial_at_probes[i, j]).lower()
        )
        evaluation = trial_at_probes[point, j] + arb(0, sup_error.abs_upper())
        if not abs(evaluation) > arb("1/10"):
            raise ArithmeticError("could not find a nonzero directional calibration")
        if point not in waves:
            waves[point] = tuple(
                [tesseral_projection(fn, n, m, sine) for n, m in modes]
                for fn in incident_functions(points[point])
            )
        incident, derivative = waves[point]
        value = add_error(dot(trials, len(modes), j, incident), distance * sqrt_area)
        slope = add_error(
            dot(trials, len(modes), j, derivative), 5 * distance * sqrt_area
        )
        exterior = outgoing_log_derivative(tau, eta, acb(1, 8), 0, 1)
        wall = (slope - exterior * value) / evaluation
        shell, even, odd = real_radial_branches(tau, eta, rad)
        fill = (even, odd)[z_parity]
        if fill[0].contains(0):
            raise ArithmeticError("interior radial denominator contains zero")
        radial = jac * shell[0] * (shell[1] - shell[0] * fill[1] / fill[0])
        x, y = wall.real, wall.imag
        weights = [
            radial * x * (x + y),
            radial * x * (x - y),
            radial * y * (y + x),
            radial * y * (y - x),
        ]
        calibrated_weights.append(weights)
        error_in_square = sup_error * (2 * trial_sup + sup_error)
        for row, weight in enumerate(weights):
            proxy_errors[row] += abs(weight) * error_in_square

    selected = arb_mat(
        [[trials[i, j] for j, _, _ in active] for i in range(len(modes))]
    )
    print(
        f"sector={sine}{m_parity}{z_parity} calibrated {len(active)} modes", flush=True
    )
    return modes, selected, arb_mat(calibrated_weights), proxy_errors


def sector_grid(modes, trials, weights, sine, cosines, angles):
    orders = sorted({m for _, m in modes})
    polar_coefficients = []
    for m in orders:
        indices = [i for i, mode in enumerate(modes) if mode[1] == m]
        p = arb_mat([[polar(modes[i][0], m, z) for i in indices] for z in cosines])
        v = arb_mat([[trials[i, j] for j in range(trials.ncols())] for i in indices])
        polar_coefficients.append(p * v)
    azimuth = arb_mat(
        [
            [
                (phi * m).sin() * arb(2).sqrt()
                if sine
                else (phi * m).cos() * (arb(2).sqrt() if m else 1)
                for m in orders
            ]
            for phi in angles
        ]
    )
    for i in range(len(cosines)):
        profile = arb_mat(
            [
                [coefficients[i, j] for j in range(trials.ncols())]
                for coefficients in polar_coefficients
            ]
        )
        values = azimuth * profile
        squares = arb_mat(
            [
                [values[row, j] ** 2 for j in range(values.ncols())]
                for row in range(values.nrows())
            ]
        )
        yield squares * weights


def solve(degree, intervals, stop_after_calibration):
    angles = [arb.pi() * i / (2 * intervals) for i in range(intervals + 1)]
    cosines = [arb(1) if i == 0 else angle.cos() for i, angle in enumerate(angles)]
    totals = [arb_mat(len(angles), 4) for _ in angles]
    proxy_errors = [arb(0) for _ in range(4)]
    for sine in (0, 1):
        for m_parity in (0, 1):
            for z_parity in (0, 1):
                modes, v, weights, errors = calibration(
                    degree, sine, m_parity, z_parity
                )
                for j, error in enumerate(errors):
                    proxy_errors[j] += error
                if not stop_after_calibration:
                    for i, row in enumerate(
                        sector_grid(modes, v, weights, sine, cosines, angles)
                    ):
                        totals[i] += row
    if stop_after_calibration:
        print("Proxy error bounds:", *[value.upper() for value in proxy_errors])
        return

    endpoints = (arb.pi() * (2 * degree) / (4 * intervals)) ** 2 / 2
    if not endpoints < 1:
        raise ValueError("grid too coarse for the Bernstein estimate")
    for j, error in enumerate(proxy_errors):
        max_sample = max(
            row[i, j].upper() for row in totals for i in range(row.nrows())
        )
        max_absolute = max(
            row[i, j].abs_upper() for row in totals for i in range(row.nrows())
        )
        max_radius = max(
            row[i, j].rad().upper() for row in totals for i in range(row.nrows())
        )
        upper = max_sample + 2 * endpoints * max_absolute / (1 - endpoints) ** 2 + error
        print(
            f"scalar={j} max_sample={max_sample} max_abs_sample={max_absolute} "
            f"max_node_radius={max_radius} model_error={error.upper()} upper={upper}",
            flush=True,
        )
        if not upper < 0:
            raise ArithmeticError("a whole-sphere Gershgorin bound was not negative")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=38)
    parser.add_argument("--grid", type=int, default=150)
    parser.add_argument("--precision", type=int, default=128)
    parser.add_argument("--calibration-only", action="store_true")
    args = parser.parse_args()
    ctx.prec = args.precision
    solve(args.degree, args.grid, args.calibration_only)


if __name__ == "__main__":
    main()
