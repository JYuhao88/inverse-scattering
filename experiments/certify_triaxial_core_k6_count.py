"""Count the eigenvalues below 36 in the confocal core and enclose its flux matrix."""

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
    entries = [arb(0) for _ in range(3)]
    roots = counted = retained = 0
    for sine in (0, 1):
        for m_parity in (0, 1):
            for z_parity in (0, 1):
                records = run_sector(degree, sine, m_parity, z_parity, k=k)
                counted += len(records)
                for record in records:
                    tau, eta = arb(record["tau"]), arb(record["eta"])
                    if tau >= 38:
                        continue
                    if not tau < 38:
                        raise ArithmeticError("angular box meets the tail cutoff")
                    shell, even, odd = real_radial_branches(tau, eta, radius, k=k)
                    regular = (even, odd)[z_parity]
                    if regular[0].contains(0):
                        raise ArithmeticError("a core Dirichlet pole was not excluded")
                    if regular[0] < 0:
                        if z_parity:
                            raise ArithmeticError("unexpected odd regular radial zero")
                        roots += 1
                    weight = surface_factor * shell[0] * (
                        shell[1] - shell[0] * regular[1] / regular[0]
                    )
                    mu = outgoing_log_derivative(
                        tau, eta, acb(1, 9), 0, 1, k=k, step_size="1/20"
                    )
                    wall = acb(*map(arb, record["inc_r"])) - mu * acb(
                        *map(arb, record["inc"])
                    )
                    x, y = wall.real, wall.imag
                    for i, value in enumerate((x**2, x * y, y**2)):
                        entries[i] += weight * value
                    retained += 1
    upper = max(entries[0].upper(), entries[2].upper()) + abs(entries[1]).upper()
    print("Mixed modes counted, low modes retained:", counted, retained)
    print("Core Dirichlet eigenvalues strictly below 36:", roots)
    print("Finite upper matrix entries:", *entries)
    print("Physical upper eigenvalue bound:", upper)
    if roots != 6 or not upper < -543:
        raise ArithmeticError("the six-eigenvalue count and measured sign were not certified")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=44)
    args = parser.parse_args()
    ctx.prec = 128
    certify(args.degree)
