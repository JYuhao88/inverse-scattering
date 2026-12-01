"""Bound the k=6 phase matrix on the confocal core slit by the focal disk."""

import argparse

from certify_triaxial_core_angular import run_sector
from certify_triaxial_radial_transfer import (
    outgoing_log_derivative,
    real_radial_branches,
)
from flint import acb, arb, ctx


def certify(degree):
    k = 6
    radius = arb("9/25")
    surface_factor = ((radius**2 + 8) * (radius**2 + 3)).sqrt()
    q00, q01, q11 = arb(0), arb(0), arb(0)
    counted = retained = 0
    for sine in (0, 1):
        for m_parity in (0, 1):
            for z_parity in (0, 1):
                records = run_sector(degree, sine, m_parity, z_parity, k=k)
                counted += len(records)
                for mode in records:
                    tau, eta = arb(mode["tau"]), arb(mode["eta"])
                    if tau >= 38:
                        continue
                    if not tau < 38:
                        raise ArithmeticError("angular enclosure meets the tail cutoff")

                    shell, _, dirichlet = real_radial_branches(tau, eta, radius, k=k)
                    if not dirichlet[0] > 0:
                        raise ArithmeticError("positive slit filling was not enclosed")
                    value, derivative = shell
                    weight = surface_factor * value * (
                        derivative - value * dirichlet[1] / dirichlet[0]
                    )
                    exterior = outgoing_log_derivative(
                        tau, eta, acb(1, 9), 0, 1, k=k, step_size="1/20"
                    )
                    incident = acb(*map(arb, mode["inc"]))
                    incident_r = acb(*map(arb, mode["inc_r"]))
                    wall_derivative = incident_r - exterior * incident
                    x, y = wall_derivative.real, wall_derivative.imag
                    q00 += weight * x**2
                    q01 += weight * x * y
                    q11 += weight * y**2
                    retained += 1

    upper = max(q00.upper(), q11.upper()) + abs(q01).upper()
    print("Angular modes counted and exact low modes retained:", counted, retained)
    print("Finite upper matrix Q00, Q01, Q11:", q00, q01, q11)
    print("Gershgorin upper bound on the largest eigenvalue:", upper)
    if not upper < -709:
        raise ArithmeticError("the phase-uniform upper bound below -709 was not certified")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=44)
    args = parser.parse_args()
    ctx.prec = 128
    certify(args.degree)
