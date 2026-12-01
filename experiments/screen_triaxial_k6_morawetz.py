"""Screen the k=6 star-shaped criterion and optionally enclose its core terms."""

import argparse

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.linalg import solve
from scipy.special import sph_harm_y
from screen_triaxial_core_dtn import chart, integrate_radial, joint_basis


def screening(degree, radial_nodes, height, core, cutoffs):
    k = 6.0
    direction = np.ones(3) / np.sqrt(3)
    offsets = np.array([8.0, 3.0, 0.0])
    wall_axes = np.sqrt(offsets + 1)
    core_axes = np.sqrt(offsets + core**2)
    data = chart(degree)
    degrees, orders, _, _, omega, weights, harmonics = data
    vectors, tau, eta, _, _ = joint_basis(k, data, np.sqrt(2) / 20)
    modes = harmonics @ vectors
    incident = np.exp(1j * k * ((omega * wall_axes) @ direction))
    incident_derivative = 1j * k * ((omega / wall_axes) @ direction) * incident
    coeff = modes.conj().T @ (weights * incident)
    coeff_derivative = modes.conj().T @ (weights * incident_derivative)
    ones = np.ones(len(tau))
    start = 1 + 1j * height
    outgoing, outgoing_derivative = integrate_radial(
        k, tau, eta, start, 1, np.r_[ones, (1j * k - 1 / start) * ones], 2e-11
    )
    amplitude = coeff_derivative - coeff * outgoing_derivative[:, -1] / outgoing[:, -1]
    wall_normal = omega / wall_axes
    wall_weight = (
        np.prod(wall_axes)
        * abs(modes @ amplitude) ** 2
        / np.sum(wall_normal**2, axis=1)
    )
    wall_flux = weights @ wall_weight
    stress = -(weights * wall_weight) @ wall_normal
    center_support = np.linalg.norm(core_axes * stress)

    nodes, radial_weights = leggauss(radial_nodes)
    radii = core + (1 - core) * (nodes + 1) / 2
    radial_weights *= (1 - core) / 2
    u, u_derivative = integrate_radial(
        k,
        tau,
        eta,
        1,
        core,
        np.r_[0 * ones, amplitude],
        2e-11,
        np.r_[radii[::-1], core],
    )
    core_value = u[:, -1]
    core_derivative = u_derivative[:, -1]
    core_sqrt_d = np.sqrt((core**2 + 8) * (core**2 + 3))
    raw = core_sqrt_d * np.vdot(core_value, core_derivative).real
    included = tau < 38
    raw_upper = (
        core_sqrt_d * np.vdot(core_value[included], core_derivative[included]).real
    )
    round_f = vectors @ np.column_stack((core_value, included * core_value))
    f = harmonics @ round_f
    fiber_bound = np.zeros(2)
    for axis in range(3):
        reflected = omega.copy()
        reflected[:, axis] *= -1
        reflected_f = (
            sph_harm_y(
                degrees[None, :],
                orders[None, :],
                np.arccos(reflected[:, 2])[:, None],
                np.arctan2(reflected[:, 1], reflected[:, 0])[:, None],
            )
            @ round_f
        )
        fiber_bound += (
            np.prod(core_axes)
            / (2 * core_axes[axis] ** 2)
            * (weights @ abs(f - reflected_f) ** 2)
        )

    selections = [tau < cutoff for cutoff in cutoffs]
    selected_modes = [modes[:, selection] for selection in selections]
    shell_mass = 0.0
    dual_mass = np.zeros(len(cutoffs))
    for j, (r, dr) in enumerate(zip(radii[::-1], radial_weights[::-1])):
        d_sqrt = np.sqrt((r**2 + 8) * (r**2 + 3))
        angular_weight = np.sum((r**2 / (r**2 + offsets)) * omega**2, axis=1)
        coeff_r = u[:, j]
        shell_mass += (
            dr * d_sqrt * (weights * angular_weight) @ abs(modes @ coeff_r) ** 2
        )
        for index, (selection, basis) in enumerate(zip(selections, selected_modes)):
            dual_gram = basis.conj().T @ ((weights / angular_weight)[:, None] * basis)
            c = coeff_r[selection]
            dual_mass[index] += (
                dr * d_sqrt * np.vdot(c, solve(dual_gram, c, assume_a="pos")).real
            )

    wall_maximum = wall_flux + center_support
    full = wall_maximum + 2 * raw - 2 * k * k * shell_mass - fiber_bound[0]
    print(f"degree={degree} radial nodes={radial_nodes}")
    print(f"wall flux={wall_flux:.8f} center support={center_support:.8f}")
    print(f"raw={raw:.8f} finite raw upper={raw_upper:.8f}")
    print(
        f"full fiber bound={fiber_bound[0]:.8f} finite fiber bound={fiber_bound[1]:.8f}"
    )
    print(f"shell mass={shell_mass:.8f} screened full maximum={full:.8f}")
    for cutoff, selection, mass in zip(cutoffs, selections, dual_mass):
        finite = wall_maximum + 2 * raw_upper - 2 * k * k * mass - fiber_bound[1]
        print(
            f"tau<{cutoff:g} ({selection.sum()} modes): mass≥{mass:.8f}, screen={finite:.8f}"
        )


def certify_core_terms(degree):
    """Arb one-sided enclosure of two terms at the fixed core radius 9/25."""
    from certify_triaxial_core_angular import run_sector
    from certify_triaxial_radial_transfer import (
        outgoing_log_derivative,
        real_radial_branches,
    )
    from flint import acb, arb, ctx

    ctx.prec = 128
    radius = arb("9/25")
    axes_squared = [8 + radius**2, 3 + radius**2, radius**2]
    surface_factor = (axes_squared[0] * axes_squared[1]).sqrt()
    determinant = radius * surface_factor
    raw = fibers = arb(0)
    retained = 0
    for sine in (0, 1):
        for m_parity in (0, 1):
            for z_parity in (0, 1):
                records = run_sector(degree, sine, m_parity, z_parity, k=6)
                parities = ((m_parity + sine) % 2, sine, z_parity)
                fiber_weight = (
                    2
                    * determinant
                    * sum(
                        arb(parity) / axis
                        for parity, axis in zip(parities, axes_squared)
                    )
                )
                for mode in records:
                    tau, eta = arb(mode["tau"]), arb(mode["eta"])
                    if tau >= 38:
                        continue
                    if not tau < 38:
                        raise ArithmeticError("angular enclosure meets the tail cutoff")
                    shell, _, _ = real_radial_branches(tau, eta, radius, k=6)
                    value, derivative = shell
                    log_slope = outgoing_log_derivative(
                        tau, eta, acb(1, 9), 0, 1, k=6, step_size="1/20"
                    )
                    incident = acb(*map(arb, mode["inc"]))
                    incident_r = acb(*map(arb, mode["inc_r"]))
                    amplitude = abs(incident_r - log_slope * incident) ** 2
                    raw += surface_factor * value * derivative * amplitude
                    fibers += fiber_weight * value**2 * amplitude
                    retained += 1
    print("Arb upper sum for raw core flux:", raw)
    print("Arb lower sum for the core fiber term:", fibers)
    print("Exact modes retained:", retained)
    if not (retained == 416 and raw < -563 and fibers > 809):
        raise ArithmeticError("the rational one-sided core bounds were not certified")


def enclose_wall_tail(degree, cutoff):
    """Bound the omitted physical wall normal using angular Parseval sums."""
    from certify_triaxial_core_angular import run_sector
    from flint import acb, arb, ctx

    ctx.prec = 128
    pi = arb.pi()
    incident_squared = 4 * pi
    graph_squared = 980 * pi
    radial_squared = 196 * pi / 9
    max_tau = arb(0)
    retained = 0
    for sine in (0, 1):
        for m_parity in (0, 1):
            for z_parity in (0, 1):
                for record in run_sector(degree, sine, m_parity, z_parity, k=6):
                    tau = arb(record["tau"])
                    if cutoff is not None and tau >= cutoff:
                        continue
                    if cutoff is not None and not tau < cutoff:
                        raise ArithmeticError("angular enclosure meets the tail cutoff")
                    max_tau = max(max_tau, tau.upper())
                    incident_power = abs(acb(*map(arb, record["inc"]))) ** 2
                    incident_squared -= incident_power
                    graph_squared -= (4 * tau + 397) * incident_power
                    radial_squared -= abs(acb(*map(arb, record["inc_r"]))) ** 2
                    retained += 1
    if any(
        bound.upper() < 0 for bound in (incident_squared, graph_squared, radial_squared)
    ):
        raise ArithmeticError("invalid Parseval residual")
    tangent = arb(6).sqrt() * graph_squared.upper().sqrt()
    multiplier = (arb(4) / 3) * tangent + arb(
        606
    ).sqrt() * incident_squared.upper().sqrt()
    wall_bound = (
        arb(54).sqrt() * radial_squared.upper().sqrt()
        + multiplier
        + (multiplier**2 + tangent**2).sqrt()
    )
    print("Angular count and upper bound on largest retained tau:", retained, max_tau)
    print(
        "Arb residual in L², angular form, and radial L²:",
        incident_squared,
        graph_squared,
        radial_squared,
    )
    print("Upper bound on the omitted weighted wall normal:", wall_bound)
    if cutoff is None and not (
        retained == 561 and max_tau < 119 and wall_bound < arb("0.84")
    ):
        raise ArithmeticError(
            "the full mixed-projector wall-tail targets were not certified"
        )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int)
    parser.add_argument("--radial-nodes", type=int, default=24)
    parser.add_argument("--height", type=float, default=14.0)
    parser.add_argument("--core", type=float, default=0.36)
    parser.add_argument(
        "--dual-cutoffs", type=float, nargs="+", default=[0, 10, 20, 38]
    )
    parser.add_argument("--wall-tau", type=int)
    rigorous = parser.add_mutually_exclusive_group()
    rigorous.add_argument("--arb-core", action="store_true")
    rigorous.add_argument("--arb-wall-tail", action="store_true")
    args = parser.parse_args()
    if args.arb_core:
        certify_core_terms(args.degree or 44)
    elif args.arb_wall_tail:
        enclose_wall_tail(args.degree or 44, args.wall_tau)
    else:
        screening(
            args.degree or 28,
            args.radial_nodes,
            args.height,
            args.core,
            args.dual_cutoffs,
        )
