import json
from pathlib import Path

import numpy as np
from scipy.optimize import least_squares

import optimize_pair as base


def recurrence(degrees, radii):
    out = np.empty((len(radii), len(degrees)), dtype=complex)
    inv = 1 / radii
    exp = np.exp(1j * radii) * inv
    out[:, 0] = -1j * exp
    if len(degrees) > 1:
        out[:, 1] = -exp * (1 + 1j * inv)
    for l in range(1, len(degrees) - 1):
        out[:, l + 1] = (2 * l + 1) * inv * out[:, l] - out[:, l - 1]
    return out


def run():
    orig = base.hankel(np.arange(155), np.array([101., 105., 108., 115.]))
    rec = recurrence(np.arange(155), np.array([101., 105., 108., 115.]))
    print("Hankel recurrence relative check:", np.max(abs((rec - orig) / orig)), flush=True)
    base.hankel = recurrence
    degrees = np.array([0, 2, 4, 6, 8, 12, 18, 24, 32])
    seed_degrees = np.arange(0, 81, 2)
    full_shape = base.guo_relative_coefficients(seed_degrees)
    free, fixed = np.isin(seed_degrees[1:], degrees[1:]), ~np.isin(seed_degrees[1:], degrees[1:])
    relative = full_shape[free]

    def models(n_angles, lmax, nr, max_shell):
        exterior = base.Exterior(degrees, n_angles, lmax)
        spectrum = base.Shell(degrees, nr, max_shell)
        for obj in [exterior, spectrum]:
            tail = base.legendre_table(seed_degrees[1:][fixed], obj.x)
            obj.shape[:, 0] += tail @ full_shape[fixed]
            if hasattr(obj, "shape_dx"):
                obj.shape_dx[:, 0] += obj.angular_derivative(seed_degrees[1:][fixed], tail) @ full_shape[fixed]
        return exterior, spectrum

    results = []
    for high in (False, True):
        if high:
            profiles = [(102.6, 5.8), (104.9, 3.50), (105.10, 3.28)]
            exterior, spectrum = models(178, 140, 8, 82)
            verify, check_spectrum = models(235, 164, 10, 96)
            shape_limit = np.array([.35, .25, .20, .17, .13, .16, .07, .05])
            low, top, fit_budget = (102., 3.145), (106., 6.6), 24
        else:
            profiles = [(4., 3.45), (8., 3.6), (10., 5.8), (13., 4.3)]
            exterior, spectrum = models(82, 33, 10, 33)
            verify, check_spectrum = models(172, 52, 14, 43)
            shape_limit = np.array([.85, .65, .50, .40, .25, .25, .12, .09])
            low, top, fit_budget = (2.9, np.pi), (14., 8.), 38
        for radius, width in profiles:
            seed = np.r_[radius, radius * relative, width, width * relative]
            lo = np.r_[low[0], -shape_limit, low[1], -shape_limit]
            hi = np.r_[top[0], shape_limit, top[1], shape_limit]
            fit = least_squares(exterior.objective, seed, bounds=(lo, hi), max_nfev=fit_budget, ftol=2e-6)
            trace = verify.report(fit.x)
            eig = spectrum.nearest(fit.x)
            fine = check_spectrum.nearest(fit.x)
            results.append(dict(scale="original" if high else "scaled", seed=[radius,width],
                                p=fit.x.tolist(), validation=trace, eig=eig, fine=fine))
            print(results[-1], flush=True)
            Path("full_seed_results.json").write_text(json.dumps(results, indent=2))


if __name__ == "__main__":
    run()
