import json
import time
from pathlib import Path

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.linalg import eigh, lstsq
from scipy.optimize import least_squares
from scipy.special import eval_legendre, spherical_jn, spherical_yn


def legendre_table(degrees, x):
    return eval_legendre(np.asarray(degrees)[None, :], x[:, None])


def hankel(degrees, r):
    return spherical_jn(degrees[None, :], r[:, None]) + 1j * spherical_yn(degrees[None, :], r[:, None])


def guo_relative_coefficients(degrees):
    theta = np.linspace(0, np.pi, 2401)
    c = json.loads(Path("candidate.json").read_text())["c"]
    shape = np.zeros(max(map(int, c)) + 1)
    for degree, (mantissa, exponent) in c.items():
        shape[int(degree)] = np.ldexp(float(mantissa), exponent)
    meridian = np.polynomial.polynomial.polyval(np.exp(1j * theta), shape)
    radius = abs(meridian)
    fit = lstsq(legendre_table(degrees, meridian.real / radius), radius)[0]
    return fit[1:] / fit[0]


class Exterior:
    def __init__(self, degrees, n_angles, lmax):
        self.x, w = leggauss(n_angles)
        self.weight = np.sqrt(w / 2)
        self.shape = legendre_table(degrees, self.x)
        self.degrees = np.arange(lmax + 1)
        self.angular = legendre_table(self.degrees, self.x)

    def evaluate(self, p):
        inner, gap = p.reshape(2, -1)
        r_inner = self.shape @ inner
        r_outer = r_inner + self.shape @ gap
        h_ref = hankel(self.degrees, np.array([min(r_inner)]))
        a_inner = self.angular * hankel(self.degrees, r_inner) / h_ref
        incident_inner = np.exp(1j * r_inner * self.x)
        coeff = lstsq(self.weight[:, None] * a_inner, -self.weight * incident_inner, cond=1e-11)[0]
        u_inner = incident_inner + a_inner @ coeff
        a_outer = self.angular * hankel(self.degrees, r_outer) / h_ref
        u_outer = np.exp(1j * r_outer * self.x) + a_outer @ coeff
        return u_inner, u_outer

    def objective(self, p):
        u_inner, u_outer = self.evaluate(p)
        u_outer *= self.weight
        u_inner *= self.weight
        return np.r_[u_outer.real, u_outer.imag, u_inner.real, u_inner.imag]

    def report(self, p):
        a, b = self.evaluate(p)
        return [float(np.linalg.norm(self.weight * a)), float(np.linalg.norm(self.weight * b)),
                float(np.max(abs(a))), float(np.max(abs(b)))]


class Shell:
    def __init__(self, degrees, n_radial, lmax):
        self.x, wx = leggauss(2 * lmax + 10)
        t, wt = leggauss(2 * n_radial + 8)
        self.t = (t + 1) / 2
        self.w = (wt[:, None] * wx[None, :] / 2).ravel()
        self.shape = legendre_table(degrees, self.x)
        self.shape_dx = self.angular_derivative(degrees, self.shape)
        radial_degrees = np.arange(1, n_radial + 1) * np.pi
        s = np.sqrt(2) * np.sin(self.t[:, None] * radial_degrees)
        st = np.sqrt(2) * np.cos(self.t[:, None] * radial_degrees) * radial_degrees
        self.factors = []
        parity_groups = [np.arange(0, lmax + 1, 2), np.arange(1, lmax + 1, 2)] if np.all(np.asarray(degrees) % 2 == 0) else [np.arange(lmax + 1)]
        for modes in parity_groups:
            a = legendre_table(modes, self.x)
            ax = self.angular_derivative(modes, a)
            norm = np.sqrt((2 * modes + 1) / 2)
            # Quadrature coordinates are rows, basis indices are columns.
            self.factors.append(tuple(np.einsum("ti,xj->txij", f, g * norm).reshape(len(self.w), -1)
                                      for f, g in ((s, a), (st, a), (s, ax))))

    def angular_derivative(self, degrees, a):
        degrees = np.asarray(degrees)
        prev = legendre_table(np.maximum(degrees - 1, 0), self.x)
        return degrees * (prev - self.x[:, None] * a) / (1 - self.x[:, None] ** 2)

    def eigenvalues_near_one(self, p, count):
        inner, gap = p.reshape(2, -1)
        width = self.shape @ gap
        r = (self.shape @ inner)[None, :] + self.t[:, None] * width
        rx = (self.shape_dx @ inner)[None, :] + self.t[:, None] * (self.shape_dx @ gap)
        inv_width = np.broadcast_to(1 / width, r.shape).ravel()
        weighted_width = np.sqrt(self.w / inv_width)
        radial_angle = (rx / width).ravel()
        angular_weight = ((np.sqrt(1 - self.x ** 2) / r).ravel() * weighted_width)[:, None]
        result = []
        for value, dt, dx in self.factors:
            trial = weighted_width[:, None] * value
            b = trial.T @ trial
            radial = (weighted_width * inv_width)[:, None] * dt
            angular = angular_weight * (dx - radial_angle[:, None] * dt)
            a = radial.T @ radial + angular.T @ angular
            eig = eigh(a, b, eigvals_only=True, subset_by_value=(0, 3))
            closest = np.argsort(abs(eig - 1))[:count]
            result.append(eig[closest].tolist())
        return result

    def nearest(self, p):
        return [values[0] if values else 3.0 for values in self.eigenvalues_near_one(p, 1)]


def run():
    start = time.monotonic()
    degrees = np.arange(0, 9, 2)
    relative = guo_relative_coefficients(degrees)
    print("Guo relative Legendre seed", relative, flush=True)
    exterior = Exterior(degrees, 62, 24)
    verify = Exterior(degrees, 150, 40)
    spectrum = Shell(degrees, 8, 15)
    confirm_spectrum = Shell(degrees, 12, 23)
    bounds = np.array([.8, .65, .5, .4])
    lo = np.r_[2.8, -bounds, np.pi, -bounds]
    hi = np.r_[14.0, bounds, 10.0, bounds]
    rng = np.random.default_rng(15059)
    bases = [(a, b) for a in (3.4, 5.5, 8.0, 10.5, 13.5) for b in (3.4, 5.8, 8.0, 9.7)]
    results = []
    for i, (radius, width) in enumerate(bases):
        jitter = 0 if i < 4 else .13 * rng.standard_normal(4)
        p = np.r_[radius, radius * relative + jitter, width, width * relative - jitter]
        seed_eigs = spectrum.nearest(p)
        fit = least_squares(exterior.objective, p, bounds=(lo, hi), max_nfev=50, ftol=1e-7, gtol=1e-7)
        error = exterior.report(fit.x)
        eig = spectrum.nearest(fit.x)
        results.append(dict(id=i, p=fit.x.tolist(), eig=eig, report=error))
        print(f"stage1 {i:02} seed k² neighbours={seed_eigs} rms={error[1]:.6f} eig={eig}", flush=True)

    # Promote both good scattering fits and good matches to the necessary spectral condition.
    by_trace = sorted(results, key=lambda r: r["report"][1])
    by_spectrum = sorted(results, key=lambda r: np.linalg.norm(np.asarray(r["eig"]) - 1))
    promoted = {r["id"]: r for r in by_trace[:4] + by_spectrum[:3]}
    screened = []
    for i, record in promoted.items():
        for weight in (1.0, 5.0):
            def objective(p):
                spectral_error = np.asarray(spectrum.nearest(p)) - 1
                return np.r_[exterior.objective(p), weight * spectral_error]

            fit = least_squares(objective, record["p"], bounds=(lo, hi), max_nfev=45, ftol=2e-7, gtol=2e-7)
            eig = confirm_spectrum.nearest(fit.x)
            trace = verify.report(fit.x)
            screened.append(dict(id=i, w=weight, p=fit.x.tolist(), eig=eig, report=trace))
            print(f"stage2 {i:02} weight={weight:.0f} validation={trace} higher resolution eig={eig}", flush=True)

    for r in by_trace[:5]:
        r["validation"] = verify.report(np.array(r["p"]))
        r["fine_eig"] = confirm_spectrum.nearest(np.array(r["p"]))
    Path("pair_results.json").write_text(json.dumps({"stage1": results, "stage2": screened}, indent=2))
    print("Best exterior-only:", by_trace[0], flush=True)
    print("Best spectrally close:", min(screened, key=lambda r: np.linalg.norm(np.asarray(r["eig"]) - 1)), flush=True)
    print(f"seconds {time.monotonic() - start:.1f}", flush=True)


if __name__ == "__main__":
    run()
