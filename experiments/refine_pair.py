import json
from pathlib import Path

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.linalg import lstsq
from scipy.optimize import root

from optimize_pair import Exterior, Shell, legendre_table


def layer_field(p, degrees, shrink):
    x, weights = leggauss(130)
    sources, sw = leggauss(70)
    azimuth = 2 * np.pi * np.arange(192) / 192
    inner, gap = p.reshape(2, -1)
    r_inner = legendre_table(degrees, x) @ inner
    r_outer = r_inner + legendre_table(degrees, x) @ gap
    r_source = shrink * (legendre_table(degrees, sources) @ inner)
    z_source = r_source * sources
    y_source = r_source * np.sqrt(1 - sources * sources)

    def green_rings(r):
        z = (r * x)[:, None, None]
        y = (r * np.sqrt(1 - x * x))[:, None, None]
        distances = np.sqrt((z - z_source[None, :, None]) ** 2 + y * y + y_source[None, :, None] ** 2
                            - 2 * y * y_source[None, :, None] * np.cos(azimuth)[None, None, :])
        return (np.exp(1j * distances) / (4 * np.pi * distances)).mean(axis=2) * np.sqrt(sw)

    inner_green = green_rings(r_inner)
    incident_inner = np.exp(1j * x * r_inner)
    w = np.sqrt(weights / 2)
    density = lstsq(w[:, None] * inner_green, -w * incident_inner, cond=1e-11)[0]
    u_inner = incident_inner + inner_green @ density
    u_outer = np.exp(1j * x * r_outer) + green_rings(r_outer) @ density
    return [np.linalg.norm(w * u_inner), np.linalg.norm(w * u_outer), max(abs(u_outer))]


def run():
    data = json.loads(Path("pair_results.json").read_text())
    degrees = np.arange(0, 9, 2)
    exterior = Exterior(degrees, 220, 48)
    shell = Shell(degrees, 12, 23)
    high = Shell(degrees, 18, 33)
    best_trace = min(data["stage1"], key=lambda r: r["report"][1])
    best_spectrum = min(data["stage2"], key=lambda r: np.linalg.norm(np.asarray(r["eig"]) - 1))
    p = np.array(best_spectrum["p"])
    print("min-trace parity eigenvalues, higher res:", high.nearest(np.array(best_trace["p"])), flush=True)
    print("best spectral optimization before root:", best_spectrum, flush=True)

    # Alter both mean radii, holding the independent optimized shape coefficients fixed.
    adjustable = [0, len(degrees)]
    def update(x):
        q = p.copy()
        q[adjustable] = x
        return q

    fit = root(lambda x: np.asarray(shell.nearest(update(x))) - 1, p[adjustable], tol=1e-10)
    p = update(fit.x)
    print("root", fit.success, p.tolist(), flush=True)
    print("root spectrum fitted/high:", shell.nearest(p), high.nearest(p), flush=True)
    print("root multipole trace:", exterior.report(p), flush=True)
    for shrink in (.55, .72):
        for label, vector in (("root", p), ("min-trace", np.array(best_trace["p"]))):
            print(f"independent ring-potential validation {label} shrink={shrink}: {layer_field(vector, degrees, shrink)}", flush=True)
    Path("refined_pair.json").write_text(json.dumps(dict(p=p.tolist(), fitted=shell.nearest(p),
        high=high.nearest(p), multipole=exterior.report(p)), indent=2))


if __name__ == "__main__":
    run()
