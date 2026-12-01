"""Exploratory incidence-direction scan for the k=5 triaxial core criterion.

This uses the floating-point modal solver, not the Arb sign certificate.
"""

import argparse
import json
from pathlib import Path

SPECIAL = {
    "axis x": (1, 0, 0),
    "axis y": (0, 1, 0),
    "axis z": (0, 0, 1),
    "face xy": (1, 1, 0),
    "face xz": (1, 0, 1),
    "face yz": (0, 1, 1),
    "body xyz": (1, 1, 1),
}


def normalize(point):
    import numpy as np

    return np.asarray(point, dtype=float) / np.linalg.norm(point)


def directions(grid):
    import numpy as np

    tests = [(name, normalize(point)) for name, point in SPECIAL.items()]
    seen = {tuple(np.round(point, 12)) for _, point in tests}
    for a in range(grid + 1):
        for b in range(grid + 1 - a):
            point = (a, b, grid - a - b)
            unit = normalize(point)
            key = tuple(np.round(unit, 12))
            if key not in seen:
                tests.append((str(point), unit))
                seen.add(key)
    return tests


def build_screen(degree, radius, height, mix, rtol, low_only):
    from screen_triaxial_core_dtn import chart, integrate_radial, joint_basis

    # The shared solver sets BLAS thread limits before NumPy is loaded.
    # isort: split
    import numpy as np

    if not 0 < radius < 1:
        raise ValueError("core radius must lie between zero and one")
    k = 5.0
    data = chart(degree)
    _, _, _, _, xyz, weight, y = data
    vectors, tau, eta, odd, _ = joint_basis(k, data, mix)
    if low_only:
        keep = tau < 25
        vectors, tau, eta, odd = vectors[:, keep], tau[keep], eta[keep], odd[keep]
    print("numerical angular modes used:", len(tau), flush=True)
    yk = y @ vectors
    nmodes = len(tau)
    z = 1 + 1j * height
    exterior, exterior_r = integrate_radial(
        k, tau, eta, z, 1, np.r_[np.ones(nmodes), np.full(nmodes, 1j * k - 1 / z)], rtol
    )
    wall_slope = exterior_r[:, -1] / exterior[:, -1]
    s, sr = integrate_radial(
        k, tau, eta, 1, radius, np.r_[np.zeros(nmodes), np.ones(nmodes)], rtol
    )
    regular, regular_r = integrate_radial(
        k, tau, eta, 0, radius, np.r_[1 - odd, odd], rtol
    )
    area = np.sqrt((radius * radius + 8) * (radius * radius + 3))
    regular_slope = regular_r[:, -1] / regular[:, -1]
    projection = yk.conj().T * weight
    factors = np.array([3, 2, 1])

    def screen(direction):
        incident = np.exp(1j * k * ((xyz * factors) @ direction))
        incident_r = 1j * k * ((xyz / factors) @ direction) * incident
        coeff = projection @ incident_r - wall_slope * (projection @ incident)
        fz, gz = yk @ (s[:, -1] * coeff), yk @ (sr[:, -1] * coeff)
        f = np.column_stack((fz.real, fz.imag))
        g = np.column_stack((gz.real, gz.imag))
        filling = projection @ f
        q = area * (
            f.T @ (weight[:, None] * g)
            - ((filling.conj().T * regular_slope) @ filling).real
        )
        return (q + q.T) / 2

    return screen


def certify_weight_budget(path):
    """Check the uniform incident-polynomial truncation, using a trusted angular cache."""
    from certify_triaxial_radial_transfer import (
        outgoing_log_derivative,
        real_radial_branches,
    )
    from flint import acb, arb, ctx

    ctx.prec = 128
    cache = json.loads(path.read_text())
    if cache["schema"] != 1 or cache["k"] != 5:
        raise ValueError("expected the k=5 angular certifier output")
    radius = arb("9/25")
    area = ((radius**2 + 8) * (radius**2 + 3)).sqrt()
    total = arb(0)
    count = 0
    for mode in cache["modes"]:
        tau, eta = arb(mode["tau"]), arb(mode["eta"])
        if tau >= 25:
            continue
        if not tau < 25:
            raise ArithmeticError("angular enclosure straddles the cutoff")
        shell, *regular = real_radial_branches(tau, eta, radius)
        branch = regular[mode["parity"]]
        if branch[0].contains(0):
            raise ArithmeticError("a regular branch may vanish at the core")
        weight = area * shell[0] * (shell[1] - shell[0] * branch[1] / branch[0])
        outgoing = outgoing_log_derivative(tau, eta, acb(1, 8), 0, 1)
        total += abs(weight) * (5 + abs(outgoing)) ** 2
        count += 1
    budget = 4 * arb.pi() * total
    tail = 2 * (arb(15) / 2) ** 38 / (arb(38).fac() * (1 - arb(15) / 78))
    error = budget * tail * (2 + tail)
    if not (count == 282 and budget < arb("3.2e8") and error < arb("0.006")):
        raise ArithmeticError(
            "the expected angular count and F bound were not certified"
        )
    print("modes:", count, "F:", budget, "uniform matrix error:", error)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=30)
    parser.add_argument("--radius", type=float, default=0.36)
    parser.add_argument("--height", type=float, default=8.0)
    parser.add_argument("--mix", type=float, default=0.047)
    parser.add_argument("--rtol", type=float, default=4e-11)
    parser.add_argument("--grid", type=int, default=8)
    parser.add_argument(
        "--low-only", action="store_true", help="retain only approximate tau<25 modes"
    )
    parser.add_argument(
        "--certified-weight-budget",
        type=Path,
        metavar="ANGULAR_CACHE",
        help="verify the polynomial error bound with an angular certifier cache",
    )
    args = parser.parse_args()
    if args.certified_weight_budget is not None:
        certify_weight_budget(args.certified_weight_budget)
        return
    if args.grid < 1:
        parser.error("--grid must be positive")

    screen = build_screen(
        args.degree, args.radius, args.height, args.mix, args.rtol, args.low_only
    )
    import numpy as np

    results = []
    gershgorin = []
    for name, d in directions(args.grid):
        q = screen(d)
        low, high = np.linalg.eigvalsh(q)
        gershgorin.append(max(q[0, 0], q[1, 1]) + abs(q[0, 1]))
        results.append((high, low, name, d))
        if name in SPECIAL:
            print(f"{name:10} {low: .8f} {high: .8f}")
    print("screened directions:", len(results))
    print("negative-definite samples:", sum(high < 0 for high, *_ in results))
    print("positive larger eigenvalue samples:", sum(high > 0 for high, *_ in results))
    print("largest sampled Gershgorin upper bound:", max(gershgorin))
    print("worst mesh samples by maximum eigenvalue:")
    for high, low, name, d in sorted(results, key=lambda item: item[0], reverse=True)[
        :5
    ]:
        print(f"  {name:12} {low: .8f} {high: .8f} {d}")


if __name__ == "__main__":
    main()
