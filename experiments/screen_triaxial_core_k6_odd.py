"""Floating-point odd-sector core sign screen at k=6.

The incidence is the actual odd combination of the two reflected body-diagonal
plane waves. Angular projection and radial filling use the z-odd sector.
"""

import argparse

# Import the shared solver first to set BLAS thread limits.
from screen_triaxial_core_dtn import chart, integrate_radial, joint_basis

# isort: split
import numpy as np


def screen(degree, height, mix, low_only, rtol):
    k, radius = 6.0, 0.36
    d = np.ones(3) / np.sqrt(3)
    data = chart(degree)
    _, _, _, _, omega, weights, harmonics = data
    vectors, tau, eta, odd, _ = joint_basis(k, data, mix)
    keep = odd == 1
    if low_only:
        keep &= tau < 38
    y = harmonics @ vectors[:, keep]
    tau, eta = tau[keep], eta[keep]
    count = len(tau)

    # At the reference wall r=1, X=(3ω1,2ω2,ω3) and ∂r X=(ω1/3,ω2/2,ω3).
    x, y_coord, z = omega.T
    transverse = np.exp(1j * k * (3 * d[0] * x + 2 * d[1] * y_coord))
    odd_phase = k * d[2] * z
    incident = transverse * np.sin(odd_phase)
    incident_r = transverse * (
        1j * k * (d[0] * x / 3 + d[1] * y_coord / 2) * np.sin(odd_phase)
        + odd_phase * np.cos(odd_phase)
    )
    projection = y.conj().T * weights
    projected_value = projection @ incident
    projected_derivative = projection @ incident_r

    outset = 1 + 1j * height
    v, vp = integrate_radial(
        k,
        tau,
        eta,
        outset,
        1,
        np.r_[np.ones(count), np.full(count, 1j * k - 1 / outset)],
        rtol,
    )
    derivative = projected_derivative - vp[:, -1] / v[:, -1] * projected_value
    s, sp = integrate_radial(
        k, tau, eta, 1, radius, np.r_[np.zeros(count), np.ones(count)], rtol
    )
    regular, regular_p = integrate_radial(
        k, tau, eta, 0, radius, np.r_[np.zeros(count), np.ones(count)], rtol
    )

    f = y @ (s[:, -1] * derivative)
    g = y @ (sp[:, -1] * derivative)
    f = np.column_stack((f.real, f.imag))
    g = np.column_stack((g.real, g.imag))
    fill = projection @ f
    dtn = regular_p[:, -1] / regular[:, -1]
    area = np.sqrt((radius**2 + 8) * (radius**2 + 3))
    form = area * (f.T @ (weights[:, None] * g) - ((fill.conj().T * dtn) @ fill).real)
    matrix = (form + form.T) / 2
    print(
        f"n={degree} height={height:g} mix={mix:g} low_only={low_only} "
        f"odd_mode_count={count}"
    )
    print("matrix:", np.array2string(matrix, precision=8))
    print("eigenvalues:", np.linalg.eigvalsh(matrix))
    print("antisymmetric residual:", np.max(np.abs(form - form.T)))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=30)
    parser.add_argument("--height", type=float, default=8)
    parser.add_argument("--mix", type=float, default=0.047)
    parser.add_argument("--rtol", type=float, default=4e-11)
    parser.add_argument("--low-only", action="store_true")
    args = parser.parse_args()
    screen(args.degree, args.height, args.mix, args.low_only, args.rtol)


if __name__ == "__main__":
    main()
