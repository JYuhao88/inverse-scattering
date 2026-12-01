"""Certify a phase-uniform odd core defect at k=6 for body-diagonal incidence.

Run with python-flint, NumPy and SciPy from the repository root:
    python experiments/certify_triaxial_core_k6_odd.py
"""

import argparse

from certify_triaxial_core_angular import run_sector
from certify_triaxial_radial_transfer import (
    outgoing_log_derivative,
    real_radial_branches,
)
from flint import acb, arb, ctx


def certify_negative_odd_defect(degree):
    k = 6
    radius = arb("9/25")
    surface_factor = ((radius**2 + 8) * (radius**2 + 3)).sqrt()
    q00, q01, q11 = arb(0), arb(0), arb(0)
    retained = counted = 0
    for sine in (0, 1):
        for m_parity in (0, 1):
            records = run_sector(degree, sine, m_parity, 1, k=k)
            counted += len(records)
            for mode in records:
                tau, eta = arb(mode["tau"]), arb(mode["eta"])
                if tau >= 38:
                    continue
                if not tau < 38:
                    raise ArithmeticError(
                        "angular enclosure straddles the cutoff at 38"
                    )

                shell, _, odd = real_radial_branches(tau, eta, radius, k=k)
                if odd[0].contains(0):
                    raise ArithmeticError("could not exclude a zero of the odd filling")
                weight = (
                    surface_factor * shell[0] * (shell[1] - shell[0] * odd[1] / odd[0])
                )
                # For all retained exact modes the terminal slope lies in
                # the closed unit disk at 1+9i (triaxial-core-k6-mirror.md).
                exterior = outgoing_log_derivative(
                    tau, eta, acb(1, 9), 0, 1, k=k, step_size="1/20"
                )
                incident = acb(*map(arb, mode["inc"]))
                incident_r = acb(*map(arb, mode["inc_r"]))
                # The true odd input divides the odd traveling coefficient by i.
                wall = (incident_r - exterior * incident) / acb(0, 1)
                x, y = wall.real, wall.imag
                q00 += weight * x**2
                q01 += weight * x * y
                q11 += weight * y**2
                retained += 1
    return counted, retained, (q00, q01, q11)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=44)
    parser.add_argument("--precision", type=int, default=128)
    args = parser.parse_args()
    ctx.prec = args.precision
    counted, retained, (q00, q01, q11) = certify_negative_odd_defect(args.degree)
    upper = max(q00.upper(), q11.upper()) + abs(q01).upper()
    print("Odd angular modes counted below the mixed cutoff:", counted)
    print("Exact low odd modes included:", retained)
    print("Entries Q00, Q01, Q11 of the finite upper matrix:", q00, q01, q11)
    print("Gershgorin upper bound on its largest eigenvalue:", upper)
    if not (arb("-373.171") < q00 < arb("-373.170")):
        raise ArithmeticError("odd real quadrature interval was not certified")
    if not upper < -340:
        raise ArithmeticError("phase-uniform odd gap below -340 was not certified")


if __name__ == "__main__":
    main()
