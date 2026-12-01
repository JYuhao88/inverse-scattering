"""Transfer the k=6 full focal-slit certificate to a contracted proper pin."""

import argparse

from certify_triaxial_core_angular import run_sector
from certify_triaxial_radial_transfer import (
    outgoing_log_derivative,
    real_radial_branches,
)
from flint import acb, arb, ctx


def certify(degree, contraction):
    k = 6
    radius = arb("9/25")
    surface_factor = ((radius**2 + 8) * (radius**2 + 3)).sqrt()
    q00, q01, q11 = arb(0), arb(0), arb(0)
    low_filling_budget = arb(0)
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
                        raise ArithmeticError(
                            "angular enclosure intersects tail cutoff"
                        )
                    shell, _, slit = real_radial_branches(tau, eta, radius, k=k)
                    if not slit[0] > 0:
                        raise ArithmeticError("positive low slit branch not enclosed")
                    exterior = outgoing_log_derivative(
                        tau, eta, acb(1, 9), 0, 1, k=k, step_size="1/20"
                    )
                    incident = acb(*map(arb, mode["inc"]))
                    incident_r = acb(*map(arb, mode["inc_r"]))
                    wall = incident_r - exterior * incident
                    core_trace = shell[0] * wall
                    branch_slope = slit[1] / slit[0]
                    weight = (
                        surface_factor * shell[0] * (shell[1] - shell[0] * branch_slope)
                    )
                    q00 += weight * wall.real**2
                    q01 += weight * wall.real * wall.imag
                    q11 += weight * wall.imag**2
                    # For all unit phases |Re(a f)| <= |f|. Use the normalized
                    # slit branch bound appropriate to the sign of its potential.
                    trace_power = abs(core_trace).upper() ** 2
                    if eta <= -14:
                        normalized_branch = arb(1)
                    elif eta >= 5:
                        normalized_branch = radius / slit[0]
                    elif -15 < eta < 6:
                        normalized_branch = 3 / slit[0]
                    else:
                        raise ArithmeticError("radial branch range was not classified")
                    low_filling_budget += trace_power * (
                        6 * abs(branch_slope).upper()
                        + 37 * 6 * radius * normalized_branch**2
                    )
                    retained += 1
    deformation = 144 * 6000 * contraction
    if not 0 < deformation < arb("1/20"):
        raise ValueError("contraction exceeds the geometric tail-absorption range")
    full_low_upper = max(q00.upper(), q11.upper()) + abs(q01).upper()
    if not full_low_upper < -709:
        raise ArithmeticError("reference slit upper bound was not reproduced")
    pinned_upper = full_low_upper + 4 * deformation * low_filling_budget.upper()
    if not pinned_upper < -150:
        raise ArithmeticError("strict contracted pin threshold was not certified")
    print("Angular count and retained count:", counted, retained)
    print("Upper H1 squared budget on low slit filling:", low_filling_budget.upper())
    print("Full slit finite-block upper bound:", full_low_upper)
    print("Fixed radial contraction amount:", contraction)
    print("Phase-uniform contracted slit defect upper bound:", pinned_upper)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=44)
    parser.add_argument("--contraction", default="1/250000000")
    args = parser.parse_args()
    ctx.prec = 128
    certify(args.degree, arb(args.contraction))


if __name__ == "__main__":
    main()
