"""Arb enclosures of the low joint angular modes for the (3,2,1) core."""

import argparse
import json
import os
from functools import cache
from itertools import pairwise
from math import factorial

for variable in (
    "OPENBLAS_NUM_THREADS",
    "VECLIB_MAXIMUM_THREADS",
    "MKL_NUM_THREADS",
    "OMP_NUM_THREADS",
):
    os.environ[variable] = "1"

import numpy as np
from flint import acb, arb, arb_mat, ctx, fmpq
from scipy.linalg import eigh


def exact_float(value):
    return arb(fmpq(*float(value).as_integer_ratio()))


def root(numerator, denominator=1):
    return arb(fmpq(numerator, denominator)).sqrt()


@cache
def coordinate(mode, axis):
    """Columns of multiplication by x+iy, x-iy, or z."""
    n, m = mode
    up, down = (2 * n + 1) * (2 * n + 3), (2 * n - 1) * (2 * n + 1)
    if axis == "+":
        entries = (
            ((n + 1, m + 1), -(n + m + 1) * (n + m + 2), up),
            ((n - 1, m + 1), (n - m) * (n - m - 1), down),
        )
    elif axis == "-":
        entries = (
            ((n + 1, m - 1), (n - m + 1) * (n - m + 2), up),
            ((n - 1, m - 1), -(n + m) * (n + m - 1), down),
        )
    else:
        entries = (
            ((n + 1, m), (n + 1) ** 2 - m * m, up),
            ((n - 1, m), n * n - m * m, down),
        )
    return {
        target: (1 if numerator > 0 else -1) * root(abs(numerator), denominator)
        for target, numerator, denominator in entries
        if abs(target[1]) <= target[0] and numerator != 0
    }


@cache
def rotation(mode, sign):
    n, m = mode
    if sign == "+" and m < n:
        return {(n, m + 1): root((n - m) * (n + m + 1))}
    if sign == "-" and m > -n:
        return {(n, m - 1): root((n + m) * (n - m + 1))}
    return {}


def add(target, mode, value):
    target[mode] = target.get(mode, arb(0)) + value


def square_add(target, mode, operation, left, right, factor):
    for intermediate, first in operation(mode, right).items():
        for output, second in operation(intermediate, left).items():
            add(target, output, factor * first * second)


@cache
def angular_column(mode, k=5):
    """Columns of 4T and 4H in round complex harmonics."""
    n, _ = mode
    t = {mode: arb(n * (n + 1) - 11 * k * k)}
    h = {}
    for left in "+-":
        for right in "+-":
            square_add(
                t,
                mode,
                coordinate,
                left,
                right,
                arb(fmpq(k * k * (5 if left == right else 11), 4)),
            )
            square_add(
                h,
                mode,
                rotation,
                left,
                right,
                arb(fmpq(-5 if left == right else -11, 4)),
            )
    square_add(h, mode, coordinate, "z", "z", arb(24 * k * k))
    return t, h


def components(mode, sin_sector):
    n, m = mode
    if m == 0:
        return ((mode, arb(1)),)
    half = root(1, 2)
    return ((mode, half), ((n, -m), (-1) ** (m + sin_sector) * half))


def sector_operators(nmax, sin_sector, m_parity, z_parity, *, k=5):
    modes = [
        (n, m)
        for n in range(nmax + 3)
        for m in range(sin_sector, n + 1)
        if m % 2 == m_parity and (n + m) % 2 == z_parity
    ]
    count = sum(n <= nmax for n, _ in modes)
    rows = {}
    for index, mode in enumerate(modes):
        for member, scale in components(mode, sin_sector):
            rows[member] = (index, scale)
    t, h = arb_mat(len(modes), count), arb_mat(len(modes), count)
    for col, mode in enumerate(modes[:count]):
        for member, col_scale in components(mode, sin_sector):
            for matrix, angular in zip((t, h), angular_column(member, k)):
                for output, value in angular.items():
                    if output in rows:
                        row, row_scale = rows[output]
                        matrix[row, col] += value * row_scale * col_scale / 4
    return modes, count, t, h


def top(matrix, count):
    return arb_mat([[matrix[i, j] for j in range(count)] for i in range(count)])


def arb_array(array):
    return arb_mat([[exact_float(x) for x in row] for row in array])


def floated(matrix):
    return np.array(
        [
            [float(matrix[i, j].mid()) for j in range(matrix.ncols())]
            for i in range(matrix.nrows())
        ]
    )


def ball(mid, radius):
    return mid + arb(0, radius.abs_upper())


def checked_ball_string(value):
    encoded = str(value)
    if not arb(encoded).contains(value):
        raise ArithmeticError("could not export an outward interval")
    return encoded


def norm_columns(matrix):
    return [
        sum((matrix[i, j] ** 2 for i in range(matrix.nrows())), arb(0))
        .abs_upper()
        .sqrt()
        for j in range(matrix.ncols())
    ]


def confirm_count(a, expected, cutoff, edge, penalty):
    """Bound strict exact count above via positivity on a finite complement."""
    corrected = arb_mat(a)
    for j in edge:
        corrected[j, j] -= penalty
    for j in range(a.nrows()):
        corrected[j, j] -= cutoff
    _, vectors = eigh(floated(corrected))
    complement = arb_array(vectors[:, expected:])
    gram = complement.transpose() * corrected * complement
    margins = [
        gram[i, i]
        - sum(
            (gram[i, j].abs_upper() for j in range(gram.ncols()) if j != i),
            arb(0),
        )
        for i in range(gram.nrows())
    ]
    if any(not margin > 0 for margin in margins):
        raise ArithmeticError("could not certify the spectral count")
    return min(margin.lower() for margin in margins)


@cache
def incident_coefficient(n, m, k=5):
    """Round complex coefficient 4π i^n j_n(k|Md|) conjugate(Y_nm(Md/|Md|))."""
    if m < 0:
        positive = incident_coefficient(n, -m, k)
        return (-1) ** m * (-1) ** n * positive.conjugate()
    pi = arb.pi()
    frequency = k * root(14, 3)
    radial = (pi / (2 * frequency)).sqrt() * frequency.bessel_j(arb(n) + arb(1) / 2)
    z = 1 / root(14)
    phase = acb(arb(3) / root(13), -arb(2) / root(13)) ** m
    normalization = (
        arb(fmpq((2 * n + 1) * factorial(n - m), factorial(n + m))) / (4 * pi)
    ).sqrt()
    # Ferrers associated Legendre uses the Condon–Shortley sign.
    angular = z.legendre_p(n, m)
    return 4 * pi * acb(0, 1) ** n * radial * normalization * phase * angular


def incident_derivative(n, m, k=5):
    # Multiplication by w=(ω1/3+ω2/2+ω3)/sqrt(3) is selfadjoint.
    coord = {}
    for axis, factor in (
        ("+", acb(arb(1) / 6, -arb(1) / 4)),
        ("-", acb(arb(1) / 6, arb(1) / 4)),
        ("z", acb(1)),
    ):
        for mode, value in coordinate((n, m), axis).items():
            coord[mode] = coord.get(mode, acb(0)) + factor * value
    return (
        acb(0, k)
        / root(3)
        * sum(
            (
                factor.conjugate() * incident_coefficient(*mode, k)
                for mode, factor in coord.items()
            ),
            acb(0),
        )
    )


def incident_vectors(modes, sin_sector, *, k=5):
    values, derivatives = [], []
    for n, m in modes:
        member_list = components((n, m), sin_sector)
        phase = acb(0, 1) if sin_sector else acb(1)
        values.append(
            phase
            * sum(
                (
                    scale * incident_coefficient(*member, k)
                    for member, scale in member_list
                ),
                acb(0),
            )
        )
        derivatives.append(
            phase
            * sum(
                (
                    scale * incident_derivative(*member, k)
                    for member, scale in member_list
                ),
                acb(0),
            )
        )
    return values, derivatives


def run_sector(nmax, sin_sector, m_parity, z_parity, *, return_trials=False, k=5):
    if k not in (5, 6):
        raise ValueError("no mixed counting cutoff configured for this wavenumber")
    cutoff = arb(fmpq(135, 4) if k == 5 else 50)
    mix = arb(fmpq(1, 20))
    # The kinetic part is at least (3/20)(-Delta). The potential
    # k²(-49 + 34*x² + 9*y²)/20 has norm and half range as below.
    potential_norm = arb(fmpq(49 * k * k, 20))
    potential_half_range = arb(fmpq(17 * k * k, 20))
    tail_floor = arb(fmpq(3 * (nmax + 1) * (nmax + 2), 20)) - potential_norm
    if not tail_floor > cutoff:
        raise ValueError("increase the spherical cutoff")
    penalty = potential_half_range**2 / (tail_floor - cutoff)
    modes, count, t, h = sector_operators(nmax, sin_sector, m_parity, z_parity, k=k)
    l = t + mix * h
    a = top(l, count)
    centers, proposals = eigh(floated(a))
    selected = int(np.count_nonzero(centers < float(cutoff)))
    margin = confirm_count(
        a,
        selected,
        cutoff,
        [j for j, (n, _) in enumerate(modes[:count]) if n >= nmax - 1],
        penalty,
    )
    v = arb_array(proposals[:, :selected])
    # Compute point vectors divided by interval lengths to bound the exact
    # normalized binary64 proposals. They need not be exactly orthogonal.
    for j in range(selected):
        squared = sum((v[i, j] ** 2 for i in range(count)), arb(0))
        for i in range(count):
            v[i, j] /= squared.sqrt()
    tv, hv, lv = t * v, h * v, l * v
    projected_t = v.transpose() * arb_mat(
        [[tv[i, j] for j in range(selected)] for i in range(count)]
    )
    projected_h = v.transpose() * arb_mat(
        [[hv[i, j] for j in range(selected)] for i in range(count)]
    )
    tau = [projected_t[i, i].mid() for i in range(selected)]
    eta = [projected_h[i, i].mid() for i in range(selected)]
    center = [exact_float(x) for x in centers[:selected]]
    for row in range(count):
        for j in range(selected):
            tv[row, j] -= tau[j] * v[row, j]
            hv[row, j] -= eta[j] * v[row, j]
            lv[row, j] -= center[j] * v[row, j]
    t_error, h_error, l_error = map(norm_columns, (tv, hv, lv))
    intervals = [ball(c, e) for c, e in zip(center, l_error)]
    if intervals and not intervals[-1] < cutoff:
        raise ArithmeticError("could not enclose the last low mode below cutoff")
    if any(not left < right for left, right in pairwise(intervals)):
        raise ArithmeticError("low mode residual intervals overlap")

    values, derivatives = incident_vectors(modes[:count], sin_sector, k=k)
    records = []
    max_angle = arb(0)
    trial_errors = []
    for j, value in enumerate(center):
        gaps = [cutoff - value]
        if j:
            gaps.append(value - intervals[j - 1])
        if j + 1 < selected:
            gaps.append(intervals[j + 1] - value)
        if not all(gap > 0 for gap in gaps):
            raise ArithmeticError("could not separate the matched spectral line")
        gap = min(gap.lower() for gap in gaps)
        angle = l_error[j] / gap
        if not angle < arb(fmpq(1, 2)):
            raise ArithmeticError("spectral-angle bound too weak")
        max_angle = max(max_angle, angle.abs_upper())
        distance = root(2) * angle
        overlap = (1 - angle**2).sqrt()
        if return_trials:
            # With K the kinetic part of L, K >= (3/20)(-Delta)
            # on each round degree, and ||L-K|| <= potential_norm.
            h2_error = distance + arb(fmpq(20, 3)) * (
                2 * l_error[j] + (abs(value) + potential_norm) * distance
            )
            sup_error = h2_error / (2 * arb.pi()).sqrt()
            trial_errors.append((distance, sup_error))
        incidence = sum((v[i, j] * values[i] for i in range(count)), acb(0))
        incidence_r = sum((v[i, j] * derivatives[i] for i in range(count)), acb(0))
        primal = distance * (4 * arb.pi()).sqrt()
        derivative = k * primal
        records.append(
            {
                "parity": z_parity,
                "sector": [sin_sector, m_parity, z_parity],
                "tau": checked_ball_string(ball(tau[j], t_error[j] / overlap)),
                "eta": checked_ball_string(ball(eta[j], h_error[j] / overlap)),
                "inc": [
                    checked_ball_string(ball(incidence.real, primal)),
                    checked_ball_string(ball(incidence.imag, primal)),
                ],
                "inc_r": [
                    checked_ball_string(ball(incidence_r.real, derivative)),
                    checked_ball_string(ball(incidence_r.imag, derivative)),
                ],
            }
        )
    print(
        f"sector={sin_sector}{m_parity}{z_parity} count={selected} "
        f"inertia margin>{float(margin.lower()):.4g} angle<={float(max_angle):.4g}",
        flush=True,
    )
    if return_trials:
        return records, modes[:count], v, trial_errors
    return records


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=38)
    parser.add_argument("--output")
    args = parser.parse_args()
    ctx.prec = 96
    records = []
    for s in (0, 1):
        for m in (0, 1):
            for z in (0, 1):
                records.extend(run_sector(args.degree, s, m, z))
    print(f"certified {len(records)} angular modes below 135/4")
    if args.output:
        with open(args.output, "w", encoding="utf-8") as stream:
            json.dump(
                {"schema": 1, "round_cutoff": args.degree, "k": 5, "modes": records},
                stream,
                indent=2,
            )


if __name__ == "__main__":
    main()
