"""Enclose a Loewner upper bound for the physical triaxial core matrix.

Run with python-flint, NumPy and SciPy from the repository root:
    python experiments/certify_triaxial_core_sign.py
"""

import argparse
import json
from pathlib import Path

from certify_triaxial_core_angular import run_sector
from certify_triaxial_radial_transfer import (
    outgoing_log_derivative,
    real_radial_branches,
)
from flint import acb, arb, ctx


def angular_records(degree):
    records = []
    for sine in (0, 1):
        for m_parity in (0, 1):
            for z_parity in (0, 1):
                for record in run_sector(degree, sine, m_parity, z_parity):
                    record["parity"] = z_parity
                    records.append(record)
    return records


def matrix_enclosure(records):
    radius = arb("9/25")
    surface_factor = ((radius**2 + 8) * (radius**2 + 3)).sqrt()
    q00, q01, q11 = arb(0), arb(0), arb(0)
    included = 0
    for mode in records:
        tau, eta = arb(mode["tau"]), arb(mode["eta"])
        if tau >= 25:
            continue
        if not tau < 25:
            raise ArithmeticError("angular enclosure straddles the cutoff at 25")
        shell, even, odd = real_radial_branches(tau, eta, radius)
        regular = (even, odd)[mode["parity"]]
        if regular[0].contains(0):
            raise ArithmeticError("could not exclude a zero of a regular branch")
        weight = surface_factor * shell[0] * (
            shell[1] - shell[0] * regular[1] / regular[0]
        )
        # In this spectral range the true outgoing transformed initial slope is
        # in the closed unit disk at 1+8i (notes/triaxial-outgoing-terminal.md).
        exterior = outgoing_log_derivative(tau, eta, acb(1, 8), 0, 1)
        incident = acb(*map(arb, mode["inc"]))
        incident_r = acb(*map(arb, mode["inc_r"]))
        wall = incident_r - exterior * incident
        x, y = wall.real, wall.imag
        q00 += weight * x**2
        q01 += weight * x * y
        q11 += weight * y**2
        included += 1
    upper = max(q00.upper(), q11.upper()) + abs(q01).upper()
    return included, (q00, q01, q11), upper


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=38)
    parser.add_argument("--precision", type=int, default=128)
    parser.add_argument(
        "--angular-cache",
        type=Path,
        help="reuse JSON previously produced by certify_triaxial_core_angular.py",
    )
    args = parser.parse_args()
    ctx.prec = args.precision
    if args.angular_cache is None:
        records = angular_records(args.degree)
    else:
        angular = json.loads(args.angular_cache.read_text())
        if angular["schema"] != 1 or angular["k"] != 5:
            raise ValueError("unexpected angular file schema or wavenumber")
        records = angular["modes"]
    included, entries, upper = matrix_enclosure(records)
    print("Angular modes below the counting threshold:", len(records))
    print("Low modes included in the matrix:", included)
    print("Entries Q00, Q01, Q11 of the finite upper matrix:", *entries)
    print("Gershgorin upper bound on the largest physical eigenvalue:", upper)
    if not upper < 0:
        raise ArithmeticError("negative definiteness was not certified")


if __name__ == "__main__":
    main()
