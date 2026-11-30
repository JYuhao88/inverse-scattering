import json
from pathlib import Path

import numpy as np
from scipy.optimize import minimize_scalar
from scipy.special import eval_legendre, spherical_jn, spherical_yn


def scan(candidate, n_angles, n_modes, n_radii):
    theta = np.linspace(0, np.pi, n_angles)
    meridian = np.polynomial.polynomial.polyval(np.exp(1j * theta), candidate)
    radii = np.abs(meridian)
    cos_angle = meridian.real / radii
    modes = np.arange(n_modes + 1)
    mode_grid = modes[:, None]
    hankel = spherical_jn(mode_grid, radii) + 1j * spherical_yn(mode_grid, radii)
    observation = (1j ** modes * (2 * modes + 1))[:, None] * hankel
    observation *= eval_legendre(mode_grid, cos_angle)
    incident = np.exp(1j * meridian.real)

    def residual(radius):
        j = spherical_jn(modes, radius)
        y = spherical_yn(modes, radius)
        finite = np.isfinite(y)
        ratio = np.zeros(j.size, dtype=complex)
        ratio[finite] = j[finite] / (j[finite] + 1j * y[finite])
        total = incident - ratio @ observation
        magnitude = np.abs(total)
        return np.sqrt(np.mean(magnitude ** 2)), magnitude.max()

    lo = 0.01
    hi = radii.min() - 1e-6
    grid = np.linspace(lo, hi, n_radii)
    scores = [residual(a)[0] for a in grid]
    brackets = [(grid[i - 1], grid[i + 1]) for i in range(1, len(grid) - 1)
                if scores[i] < scores[i - 1] and scores[i] < scores[i + 1]]
    trials = [(scores[0], lo), (scores[-1], hi)]
    for bounds in brackets:
        sol = minimize_scalar(lambda a: residual(a)[0], bounds=bounds, method="bounded")
        trials.append((sol.fun, sol.x))
    assert np.isfinite(scores).all()
    score, radius = min(trials)

    # Check the same multipole formula on its known zero boundary.
    js = spherical_jn(mode_grid, np.array([radius]))
    terms = (1j ** modes * (2 * modes + 1))[:, None] * eval_legendre(mode_grid, cos_angle)
    self_error = np.max(np.abs(np.exp(1j * radius * cos_angle) - (terms * js).sum(axis=0)))
    print(f"angles={n_angles} L={n_modes} shape_radius=[{radii.min():.8f}, {radii.max():.8f}] "
          f"best_inner_radius={radius:.8f} rms={score:.8f} max={residual(radius)[1]:.8f} self_error={self_error:.2e}")


data = json.loads(Path("candidate.json").read_text())
coefficients = np.zeros(max(map(int, data["c"])) + 1)
for mode, (mantissa, exponent) in data["c"].items():
    coefficients[int(mode)] = np.ldexp(float(mantissa), exponent)

scan(coefficients, 401, 240, 501)
scan(coefficients, 801, 280, 1001)
