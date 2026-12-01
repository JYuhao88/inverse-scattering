"""Enclose the true complex field mass in the confocal shell at k=6."""

import argparse
from functools import cache

import numpy as np
from certify_triaxial_core_angular import (
    components,
    coordinate,
    exact_float,
    floated,
    run_sector,
    square_add,
)
from certify_triaxial_radial_transfer import (
    _coefficient_norm_bound,
    _taylor_polynomials,
    outgoing_log_derivative,
)
from flint import acb, arb, arb_mat, ctx
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import spsolve


def mode_list(degree, sine, m_parity, z_parity):
    return [
        (n, m)
        for n in range(degree + 1)
        for m in range(sine, n + 1)
        if m % 2 == m_parity and (n + m) % 2 == z_parity
    ]


@cache
def coordinate_squares(degree, sine, m_parity, z_parity):
    """Rectangular exact x²,y² matrices through the two added output degrees."""
    modes = mode_list(degree + 2, sine, m_parity, z_parity)
    count = sum(n <= degree for n, _ in modes)
    rows = {
        member: (i, scale)
        for i, mode in enumerate(modes)
        for member, scale in components(mode, sine)
    }
    columns = []
    for mode in modes[:count]:
        entries = {}
        for member, scale in components(mode, sine):
            plus, minus = {}, {}
            for left in "+-":
                for right in "+-":
                    dest = plus if left == right else minus
                    square_add(dest, member, coordinate, left, right, scale / 4)
            for output in plus.keys() | minus.keys():
                if output in rows:
                    row, factor = rows[output]
                    first, second = entries.get(row, (arb(0), arb(0)))
                    same = plus.get(output, arb(0))
                    cross = minus.get(output, arb(0))
                    entries[row] = (
                        first + factor * (same + cross),
                        second + factor * (cross - same),
                    )
        columns.append(entries)
    return len(modes), columns


def multiplier_weights(squares, radius):
    """Arb rectangular W multiplication and a floating finite-section proxy."""
    row_count, columns = squares
    aa = 8 / (radius**2 + 8)
    bb = 3 / (radius**2 + 3)
    matrix = [
        [(i, (1 if i == j else 0) - aa * x - bb * y) for i, (x, y) in col.items()]
        for j, col in enumerate(columns)
    ]
    rr, cc, xx = [], [], []
    for j, column in enumerate(matrix):
        for i, value in column:
            if i < len(columns):
                rr.append(i)
                cc.append(j)
                xx.append(float(value.mid()))
    proxy = coo_matrix((xx, (rr, cc)), shape=(len(columns), len(columns))).tocsc()
    return row_count, matrix, proxy


def real_mean_steps(tau, eta, panels, order):
    """Verified means of the branch S(1)=0, S'(1)=1 on equal real panels."""
    step = -arb("16/25") / panels
    value, derivative = arb(0), arb(1)
    means = []
    for j in range(panels):
        center = 1 + j * step
        d, b, p = _taylor_polynomials(acb(center), arb(6), tau, eta)
        radius = 3 * abs(step).upper()
        size = _coefficient_norm_bound(acb(center), radius, d, b, p)
        state = max(value.abs_upper(), derivative.abs_upper())
        tail = state * (radius * size).exp() / (2 * arb(3) ** order)
        error = arb(0, tail.upper())
        d, b, p = ([coef.real for coef in poly] for poly in (d, b, p))
        coefficients = [value, derivative]
        for n in range(order):
            terms = sum(
                d[i] * (n - i + 2) * (n - i + 1) * coefficients[n - i + 2]
                for i in range(1, min(4, n) + 1)
            )
            terms += sum(
                b[i] * (n - i + 1) * coefficients[n - i + 1]
                for i in range(min(3, n) + 1)
            )
            terms += sum(p[i] * coefficients[n - i] for i in range(min(4, n) + 1))
            coefficients.append(-terms / (d[0] * (n + 2) * (n + 1)))
        value = derivative = mean = arb(0)
        for n in range(order, -1, -1):
            value = value * step + coefficients[n]
            derivative = derivative * step + (n + 1) * coefficients[n + 1]
            mean = mean * step + coefficients[n] / (n + 1)
        value += error
        derivative += error
        means.append(mean + error)
    return means


def exact_complex(z):
    return acb(exact_float(z.real), exact_float(z.imag))


def complex_mid(z):
    return complex(float(z.real.mid()), float(z.imag.mid()))


def multiply_rectangular(row_count, matrix, vector):
    result = [acb(0) for _ in range(row_count)]
    for column, value in zip(matrix, vector, strict=True):
        for i, weight in column:
            result[i] += weight * value
    return result


def weighted_penalty(p, w_min, weights):
    """Bound ||p/sqrt(w)||² by the finite-section inverse residual."""
    row_count, matrix, proxy = weights
    p_mid = np.array([complex_mid(x) for x in p])
    rhs = np.pad(p_mid, (0, proxy.shape[0] - len(p_mid)))
    z = [exact_complex(x) for x in spsolve(proxy, rhs)]
    p = p + [acb(0)] * (row_count - len(p))
    wz = multiply_rectangular(row_count, matrix, z)
    residual = sum(
        ((a - b).real ** 2 + (a - b).imag ** 2 for a, b in zip(p, wz, strict=True)),
        arb(0),
    )
    pair = sum(((zj.conjugate() * p[j]).real for j, zj in enumerate(z)), arb(0))
    energy = sum(((zj.conjugate() * wz[j]).real for j, zj in enumerate(z)), arb(0))
    return (2 * pair - energy + residual / w_min).upper()


def sector_mass(args, sine, m_parity, z_parity):
    modes, _, trial, errors = run_sector(
        args.degree, sine, m_parity, z_parity, k=6, return_trials=True
    )
    selected, all_means = [], []
    for j, mode in enumerate(modes):
        tau, eta = arb(mode["tau"]), arb(mode["eta"])
        if not tau < args.cutoff:
            continue
        exterior = outgoing_log_derivative(
            tau, eta, acb(1, 9), 0, 1, k=6, step_size="1/20"
        )
        incident = acb(*map(arb, mode["inc"]))
        incident_r = acb(*map(arb, mode["inc_r"]))
        coefficient = incident_r - exterior * incident
        means = real_mean_steps(tau, eta, args.panels, args.order)
        selected.append(j)
        all_means.append([coefficient * s for s in means])
    if not selected:
        return arb(0)
    nrows = trial.nrows()
    trial = arb_mat([[trial[i, j] for j in selected] for i in range(nrows)])
    trial_mid = floated(trial)
    distances = [errors[j][0] for j in selected]
    squares = coordinate_squares(args.degree + 6, sine, m_parity, z_parity)
    step = arb("16/25") / args.panels
    total = arb(0)
    for j in range(args.panels):
        left = 1 - (j + 1) * step
        w_min = left**2 / (left**2 + 8)
        weights = multiplier_weights(squares, left)
        proxy = weights[2][:nrows, :nrows]
        c = [row[j] for row in all_means]
        c_mid = np.array([complex_mid(x) for x in c])
        t = [exact_complex(x) for x in trial_mid.T @ (proxy @ (trial_mid @ c_mid))]
        re = trial * arb_mat([[x.real] for x in t])
        im = trial * arb_mat([[x.imag] for x in t])
        p = [acb(re[i, 0], im[i, 0]) for i in range(nrows)]
        angular_error = sum(
            (abs(a).upper() * b for a, b in zip(t, distances, strict=True)),
            arb(0),
        ).upper()
        penalty = weighted_penalty(p, w_min, weights)
        if not penalty >= 0:
            raise ArithmeticError("invalid penalty upper bound")
        penalty = (penalty.sqrt() + angular_error / w_min.sqrt()) ** 2
        dual = (
            2
            * sum(((a * b.conjugate()).real for a, b in zip(c, t, strict=True)), arb(0))
            - penalty
        )
        lower = step * ((left**2 + 8) * (left**2 + 3)).sqrt() * dual
        total += max(arb(0), lower.lower())
    print(
        f"sector={sine}{m_parity}{z_parity} retained={len(selected)} mass_lower={total.lower()}",
        flush=True,
    )
    return total


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=44)
    parser.add_argument("--panels", type=int, default=32)
    parser.add_argument("--order", type=int, default=34)
    parser.add_argument("--cutoff", type=int, default=10)
    args = parser.parse_args()
    if args.panels < 1 or args.order < 1 or args.cutoff > 38:
        raise ValueError("invalid panel, order, or angular cutoff")
    ctx.prec = 128
    total = sum(
        (
            sector_mass(args, sine, m_parity, z_parity)
            for sine in (0, 1)
            for m_parity in (0, 1)
            for z_parity in (0, 1)
        ),
        arb(0),
    )
    print("Certified lower bound on the physical shell mass:", total.lower())
    if not total > arb("2567/100"):
        raise ArithmeticError("mass above 25.67 was not certified")


if __name__ == "__main__":
    main()
