"""Floating-point core DtN screening for the confocal triaxial ellipsoid."""

import argparse
import os

for variable in (
    "OPENBLAS_NUM_THREADS",
    "VECLIB_MAXIMUM_THREADS",
    "MKL_NUM_THREADS",
    "OMP_NUM_THREADS",
):
    os.environ[variable] = "1"

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.integrate import solve_ivp
from scipy.linalg import eigh

try:
    from scipy.special import sph_harm_y
except ImportError:
    from scipy.special import sph_harm

    def angular_harmonic(degree, order, polar, azimuth):
        return sph_harm(order, degree, azimuth, polar)
else:
    angular_harmonic = sph_harm_y


def chart(nmax):
    modes = [(n, m) for n in range(nmax + 1) for m in range(-n, n + 1)]
    degrees, orders = np.asarray(modes).T
    indices = {mode: i for i, mode in enumerate(modes)}
    raise_m = np.zeros((len(modes), len(modes)))
    for i, (n, m) in enumerate(modes):
        if m < n:
            raise_m[indices[n, m + 1], i] = np.sqrt((n - m) * (n + m + 1))
    jx = (raise_m + raise_m.T) / 2
    jy_real = (raise_m - raise_m.T) / 2
    # jy = -i * jy_real. A = diag(-8,-3,0).
    h_kinetic = (-8 * (jx @ jx) + 3 * (jy_real @ jy_real)) / 4

    mu, weights = leggauss(nmax + 4)
    azimuth = 2 * np.pi * np.arange(2 * nmax + 5) / (2 * nmax + 5)
    phi, z = np.meshgrid(azimuth, mu)
    phi, z = phi.ravel(), z.ravel()
    w = np.repeat(weights, len(azimuth)) * (2 * np.pi / len(azimuth))
    xy = np.sqrt(1 - z * z)
    xyz = np.stack([xy * np.cos(phi), xy * np.sin(phi), z], axis=1)
    y = angular_harmonic(
        degrees[None, :], orders[None, :], np.arccos(z)[:, None], phi[:, None]
    )
    d_round = degrees * (degrees + 1) / 4
    return degrees, orders, d_round, h_kinetic, xyz, w, y


def joint_basis(k, data, mix):
    degrees, orders, d_round, h_kinetic, xyz, w, y = data
    t = np.diag(d_round)
    h = h_kinetic.copy()
    if k:
        t_potential = -11 + 8 * xyz[:, 0] ** 2 + 3 * xyz[:, 1] ** 2
        h_potential = 24 * xyz[:, 2] ** 2
        for operator, potential in ((t, t_potential), (h, h_potential)):
            raw = (y.conj().T @ ((k * k / 4 * w * potential)[:, None] * y)).real
            operator += (raw + raw.T) / 2
    vectors, tau, eta, parity, residuals = [], [], [], [], []
    # Treat z-reflection blocks separately, including degenerate eigenvalues.
    for odd in (0, 1):
        selector = np.flatnonzero((degrees + orders) % 2 == odd)
        t_block, h_block = t[np.ix_(selector, selector)], h[np.ix_(selector, selector)]
        _, v = eigh(t_block + mix * h_block)
        u = np.zeros((len(degrees), len(selector)))
        u[selector] = v
        t_local, h_local = v.T @ t_block @ v, v.T @ h_block @ v
        t_diag, h_diag = t_local.diagonal(), h_local.diagonal()
        vectors.append(u)
        tau.extend(t_diag)
        eta.extend(h_diag)
        parity.extend([odd] * u.shape[1])
        off_t = t_local - np.diag(t_diag)
        off_h = h_local - np.diag(h_diag)
        residuals.extend(
            np.maximum(np.linalg.norm(off_t, axis=0), np.linalg.norm(off_h, axis=0))
        )
    return (
        np.column_stack(vectors),
        np.array(tau),
        np.array(eta),
        np.array(parity),
        np.array(residuals),
    )


def integrate_radial(k, tau, eta, start, finish, initial, rtol, samples=None):
    count = len(tau)
    span = finish - start

    def derivative(t, values):
        r = start + t * span
        v, dv = values[:count], values[count:]
        den = (r * r + 8) * (r * r + 3)
        first = r * (2 * r * r + 11) / den
        potential = (4 * r * r * tau - 4 * eta - k * k * r**4) / den
        return span * np.concatenate((dv, potential * v - first * dv))

    times = None if samples is None else (np.asarray(samples) - start) / span
    result = solve_ivp(
        derivative,
        (0, 1),
        initial,
        method="DOP853",
        t_eval=times,
        rtol=rtol,
        atol=rtol * 0.01,
    )
    if not result.success:
        raise RuntimeError(result.message)
    return result.y[:count], result.y[count:]


def screening(nmax, height, mix, rtol, radii):
    k, wall = 5.0, 1.0
    data = chart(nmax)
    _, _, _, _, xyz, weight, y = data
    direction = np.ones(3) / np.sqrt(3)
    vmat, tau, eta, odd, residuals = joint_basis(k, data, mix)
    yk = y @ vmat
    factors = np.array([3, 2, 1])
    incident = np.exp(1j * k * ((xyz * factors) @ direction))
    incident_r = 1j * k * ((xyz / factors) @ direction) * incident
    coef = yk.conj().T @ (weight * incident)
    coef_r = yk.conj().T @ (weight * incident_r)
    start = wall + 1j * height
    outgoing, outgoing_r = integrate_radial(
        k,
        tau,
        eta,
        start,
        wall,
        np.r_[np.ones(len(tau)), (1j * k - 1 / start) * np.ones(len(tau))],
        rtol,
    )
    log_out = outgoing_r[:, -1] / outgoing[:, -1]
    init = np.r_[np.zeros(len(tau)), coef_r - coef * log_out]
    decreasing = sorted(radii, reverse=True)
    total, total_r = integrate_radial(
        k, tau, eta, wall, min(radii), init, rtol, decreasing
    )

    # The zero in the free DtN notation means an empty core. The frequency is k.
    sorted_radii = sorted(radii)
    regular, regular_r = integrate_radial(
        k, tau, eta, 0.0, max(radii), np.r_[1 - odd, odd], rtol, sorted_radii
    )
    strength = np.max(np.abs(total), axis=1)
    active = strength > 1e-4 * np.max(strength)
    print(
        f"n={nmax:2d} h={height:g} mix={mix:.6f} "
        f"joint residual (active columns): {np.max(residuals[active]):.3g}"
    )
    for j, radius in enumerate(decreasing):
        fz, gz = yk @ total[:, j], yk @ total_r[:, j]
        f = np.stack((fz.real, fz.imag), axis=1)
        g = np.stack((gz.real, gz.imag), axis=1)
        regular_coefficients = yk.conj().T @ (weight[:, None] * f)
        column = sorted_radii.index(radius)
        dtn_ratio = regular_r[:, column] / regular[:, column]
        free_form = (
            (regular_coefficients.conj().T * dtn_ratio) @ regular_coefficients
        ).real
        jac = np.sqrt((radius * radius + 8) * (radius * radius + 3))
        raw_form = jac * (f.T @ (weight[:, None] * g))
        form = raw_form - jac * free_form
        symmetry_error = np.max(np.abs(form - form.T))
        symmetry = (form + form.T) / 2
        print(
            f"  r={radius:.6f}  Q00={symmetry[0, 0]: .9f}  Q01={symmetry[0, 1]: .9f}  "
            f"Q11={symmetry[1, 1]: .9f}  eig={np.linalg.eigvalsh(symmetry)}  "
            f"antisym={symmetry_error:.2g}  raw eig={np.linalg.eigvalsh((raw_form + raw_form.T) / 2)}"
        )


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--degree", type=int, nargs="+", default=[16, 20, 24])
    p.add_argument("--height", type=float, nargs="+", default=[10.0])
    p.add_argument("--mix", type=float, nargs="+", default=[np.sqrt(2) / 20])
    p.add_argument("--rtol", type=float, default=2e-10)
    p.add_argument("--radii", type=float, nargs="+", default=[0.355, 0.357, 0.36])
    args = p.parse_args()
    if not args.radii or any(not 0 < radius < 1 for radius in args.radii):
        p.error("each core radius must lie strictly between 0 and 1")
    if len(set(args.radii)) != len(args.radii):
        p.error("core radii must be distinct")
    for degree in args.degree:
        for height in args.height:
            for mix in args.mix:
                screening(degree, height, mix, args.rtol, args.radii)


if __name__ == "__main__":
    main()
