"""Floating-point screen of each directional k=6 Morawetz residual."""

import argparse

import numpy as np
from scipy.special import sph_harm_y
from screen_triaxial_core_dtn import chart, integrate_radial, joint_basis


def screen(degree, radius, height):
    k = 6.0
    direction = np.ones(3) / np.sqrt(3)
    wall_axes = np.array([3.0, 2.0, 1.0])
    axes = np.sqrt(np.array([8.0, 3.0, 0.0]) + radius**2)
    data = chart(degree)
    degrees, orders, _, _, omega, weights, harmonics = data
    vectors, tau, eta, _, _ = joint_basis(k, data, np.sqrt(2) / 20)
    modes = harmonics @ vectors

    incident = np.exp(1j * k * ((omega * wall_axes) @ direction))
    incident_r = 1j * k * ((omega / wall_axes) @ direction) * incident
    coeff = modes.conj().T @ (weights * incident)
    coeff_r = modes.conj().T @ (weights * incident_r)
    ones = np.ones(len(tau))
    start = 1 + 1j * height
    outgoing, outgoing_r = integrate_radial(
        k, tau, eta, start, 1, np.r_[ones, (1j * k - 1 / start) * ones], 2e-11
    )
    amplitude = coeff_r - coeff * outgoing_r[:, -1] / outgoing[:, -1]
    field, radial = integrate_radial(
        k, tau, eta, 1, radius, np.r_[0 * ones, amplitude], 2e-11
    )
    round_field = vectors @ field[:, -1]
    value = harmonics @ round_field
    radial_value = modes @ radial[:, -1]
    polar = np.arccos(omega[:, 2])
    azimuth = np.arctan2(omega[:, 1], omega[:, 0])
    _, derivatives = sph_harm_y(
        degrees[None, :], orders[None, :], polar[:, None], azimuth[:, None], diff_n=1
    )
    e_polar = np.column_stack(
        (
            np.cos(polar) * np.cos(azimuth),
            np.cos(polar) * np.sin(azimuth),
            -np.sin(polar),
        )
    )
    e_azimuth = np.column_stack(
        (-np.sin(azimuth), np.cos(azimuth), np.zeros_like(azimuth))
    )
    angular_gradient = (derivatives[:, :, 0] @ round_field)[:, None] * e_polar + (
        (derivatives[:, :, 1] @ round_field) / np.sin(polar)
    )[:, None] * e_azimuth
    normals = omega / axes
    normal_lengths = np.linalg.norm(normals, axis=1)
    physical_gradient = angular_gradient / axes
    normal_coeff = (
        radial_value / radius - np.sum(normals * physical_gradient, axis=1)
    ) / normal_lengths**2
    physical_gradient += normal_coeff[:, None] * normals
    normal_derivative = radial_value / (radius * normal_lengths)
    surface_weights = np.prod(axes) * normal_lengths * weights

    print(f"Floating screen only: k={k:g} n={degree} r={radius:g} height={height:g}")
    for phase in (None, 0, np.pi / 2, np.pi / 4, -np.pi / 4):
        rotation = np.exp(1j * (phase or 0))

        def quadrature(values, phase=phase, rotation=rotation):
            return values if phase is None else (rotation * values).real

        f = quadrature(value)
        gradient = quadrature(physical_gradient)
        g = quadrature(normal_derivative)
        energy_density = k**2 * abs(f) ** 2 - np.sum(abs(gradient) ** 2, axis=1)
        trace_flux = surface_weights @ np.real(f.conj() * g)
        print("phase", "complex" if phase is None else f"{phase:.6f}")
        for axis in range(3):
            stress = (
                2 * np.real(gradient[:, axis].conj() * g)
                + normals[:, axis] / normal_lengths * energy_density
            )
            base = (
                surface_weights * (axes[axis] * omega[:, axis])
            ) @ stress + trace_flux
            slope = -(surface_weights @ stress)
            reflected = omega.copy()
            reflected[:, axis] *= -1
            reflected_field = (
                sph_harm_y(
                    degrees[None, :],
                    orders[None, :],
                    np.arccos(reflected[:, 2])[:, None],
                    np.arctan2(reflected[:, 1], reflected[:, 0])[:, None],
                )
                @ round_field
            )
            fiber = (
                np.prod(axes)
                / (2 * axes[axis] ** 2)
                * (weights @ abs(f - quadrature(reflected_field)) ** 2)
            )
            support = axes[axis] * abs(slope)
            print(
                f"  axis {axis + 1}: M(0)={base:.8f} slope={slope:.8f} V={fiber:.8f} "
                f"residual=[{base - fiber - support:.8f}, {base - fiber + support:.8f}]"
            )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=32)
    parser.add_argument("--radius", type=float, default=0.36)
    parser.add_argument("--height", type=float, default=14)
    args = parser.parse_args()
    screen(args.degree, args.radius, args.height)
