"""Certify the k=6 core defect for a finite Robin penalty on the focal disk.

The even radial fill has initial value 1 and slope alpha; the odd fill
has initial value 0 and slope 1. The omitted-mode sign is proved separately.
"""

import argparse

from certify_triaxial_core_angular import run_sector
from certify_triaxial_radial_transfer import (
    outgoing_log_derivative,
    real_radial_branches,
)
from flint import acb, arb, ctx


def add_mode(matrix, weight, moments):
    for j, moment in enumerate(moments):
        matrix[j] += weight * moment


def gershgorin(matrix):
    q00, q01, q11 = matrix
    return (max(q00.upper(), q11.upper()) + abs(q01).upper()).upper()


def certify(degree, alphas, threshold):
    k = 6
    radius = arb("9/25")
    origin_factor = arb(24).sqrt()
    surface_factor = ((radius**2 + 8) * (radius**2 + 3)).sqrt()
    slit_matrix = [arb(0) for _ in range(3)]
    robin_matrices = [[arb(0) for _ in range(3)] for _ in alphas]
    corrections = [[arb(0) for _ in range(3)] for _ in alphas]
    counted = 0
    retained = [0, 0]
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
                    retained[z_parity] += 1
                    shell, even, odd = real_radial_branches(tau, eta, radius, k=k)
                    value, derivative = shell
                    even_value, even_derivative = even
                    odd_value, odd_derivative = odd
                    if not odd_value > 0:
                        raise ArithmeticError("positive slit filling was not enclosed")
                    wronskian = even_value * odd_derivative - even_derivative * odd_value
                    if not wronskian.overlaps(origin_factor / surface_factor):
                        raise ArithmeticError("radial Wronskian did not pass cross-check")

                    exterior = outgoing_log_derivative(
                        tau, eta, acb(1, 9), 0, 1, k=k, step_size="1/20"
                    )
                    incident = acb(*map(arb, mode["inc"]))
                    incident_r = acb(*map(arb, mode["inc_r"]))
                    wall = incident_r - exterior * incident
                    x, y = wall.real, wall.imag
                    moments = (x**2, x * y, y**2)
                    slit_weight = surface_factor * value * (
                        derivative - value * odd_derivative / odd_value
                    )
                    add_mode(slit_matrix, slit_weight, moments)
                    for alpha, matrix, correction in zip(alphas, robin_matrices, corrections):
                        if z_parity:
                            add_mode(matrix, slit_weight, moments)
                            continue
                        fill = even_value + alpha * odd_value
                        fill_derivative = even_derivative + alpha * odd_derivative
                        if not fill > 0:
                            raise ArithmeticError(f"positive even filling not enclosed at alpha={alpha}")
                        weight = surface_factor * value * (
                            derivative - value * fill_derivative / fill
                        )
                        # The correction is independently obtained from the
                        # exact Sturm–Liouville Wronskian.
                        added = origin_factor * value**2 / (odd_value * fill)
                        if not weight.overlaps(slit_weight + added):
                            raise ArithmeticError("direct and Wronskian weights disagree")
                        add_mode(matrix, weight, moments)
                        add_mode(correction, added, moments)

    slit_upper = gershgorin(slit_matrix)
    if not slit_upper < -709:
        raise ArithmeticError("reference slit bound below -709 was not reproduced")
    print("Angular modes counted:", counted)
    print("Exact low modes retained, even and odd:", *retained)
    print("Slit finite upper matrix Gershgorin bound:", slit_upper)
    for alpha, matrix, correction in zip(alphas, robin_matrices, corrections):
        from_slit = [entry + added for entry, added in zip(slit_matrix, correction)]
        if not all(x.overlaps(y) for x, y in zip(matrix, from_slit)):
            raise ArithmeticError("direct and Wronskian matrices disagree")
        bound = max(gershgorin(matrix), gershgorin(from_slit))
        print("Alpha:", alpha)
        print("Finite upper matrix Q00, Q01, Q11:", *matrix)
        print("Gershgorin upper bound on the largest eigenvalue:", bound)
        if not bound < threshold:
            raise ArithmeticError(f"phase-uniform upper bound below {threshold} was not certified")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=44)
    parser.add_argument("--alpha", action="append", help="even initial slope (repeatable)")
    parser.add_argument("--threshold", default="0", help="strict largest-eigenvalue upper threshold")
    args = parser.parse_args()
    ctx.prec = 128
    alphas = [arb(value) for value in args.alpha or ["100"]]
    if not all(alpha > 0 for alpha in alphas):
        parser.error("all alpha parameters must be positive")
    certify(args.degree, alphas, arb(args.threshold))


if __name__ == "__main__":
    main()
