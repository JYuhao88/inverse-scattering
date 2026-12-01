"""Certify a negative odd core defect at k=6 for body-diagonal incidence.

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
    upper_form = arb(0)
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
                # Real part of the true odd input (p - p composed with S)/(2i)
                # is the imaginary traveling quadrature on the odd sector.
                odd_real_wall = (incident_r - exterior * incident).imag
                upper_form += weight * odd_real_wall**2
                retained += 1
    return counted, retained, upper_form


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=44)
    parser.add_argument("--precision", type=int, default=128)
    args = parser.parse_args()
    ctx.prec = args.precision
    counted, retained, upper_form = certify_negative_odd_defect(args.degree)
    print("Odd angular modes counted below the mixed cutoff:", counted)
    print("Exact low odd modes included:", retained)
    print("Enclosure of finite upper form:", upper_form)
    if not (arb("-373.171") < upper_form < arb("-373.170")):
        raise ArithmeticError("odd real quadrature interval was not certified")


if __name__ == "__main__":
    main()
