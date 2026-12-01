"""Certify the ten-coefficient box about the refined pair on 0 < k <= 1.08.

Reuse the Arb far-field checker on exactly scaled copies across [0.94, 1.08].
A rational bound on the radial gap excludes a shell resonance below 0.94.
"""

import argparse
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from math import comb
from pathlib import Path
import json
import os
import time

os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("VECLIB_MAXIMUM_THREADS", "1")

import certify_refined_farfield as farfield


START = Fraction(94, 100)
STOP = Fraction(108, 100)
CELLS = 2048
GAP_CELLS = 32
COEFFICIENT_TOL = Fraction(1, 100000)

# P_0, P_2, P_4, P_6, P_8 as ascending powers of x^2.
EVEN_LEGENDRE = (
    (Fraction(1),),
    tuple(Fraction(a, 2) for a in (-1, 3)),
    tuple(Fraction(a, 8) for a in (3, -30, 35)),
    tuple(Fraction(a, 16) for a in (-5, 105, -315, 231)),
    tuple(Fraction(a, 128) for a in (35, -1260, 6930, -12012, 6435)),
)


def gap_upper_bound(gap):
    """An exact central upper bound by the Bernstein convex-hull property."""
    degree = len(gap) - 1
    power = [
        sum(a * p[j] for a, p in zip(gap, EVEN_LEGENDRE) if j < len(p))
        for j in range(degree + 1)
    ]
    step = Fraction(1, GAP_CELLS)
    upper = None
    for index in range(GAP_CELLS):
        left = index * step
        local = [
            step**i * sum(power[j] * comb(j, i) * left ** (j - i)
                          for j in range(i, degree + 1))
            for i in range(degree + 1)
        ]
        control = max(
            sum(local[i] * Fraction(comb(j, i), comb(degree, i))
                for i in range(j + 1))
            for j in range(degree + 1)
        )
        upper = control if upper is None else max(upper, control)
    return upper


def radial_lower(coefficients):
    return coefficients[0] - sum(map(abs, coefficients[1:])) - len(coefficients) * COEFFICIENT_TOL


def cell_margin(pair, interval):
    """Certify one closed cell in the original unscaled far-field units."""
    farfield.ctx.prec = 192
    left, right = interval
    center = (left + right) / 2
    relative_width = (right - left) / (right + left)
    scaled_tol = center * COEFFICIENT_TOL
    eps = farfield.fmpq(relative_width.numerator, relative_width.denominator)
    tol = farfield.fmpq(scaled_tol.numerator, scaled_tol.denominator)
    inner = farfield.amplitude_disk([center * a for a in pair[0]], tol, eps, nodes=1536)
    outer = farfield.amplitude_disk([center * a for a in pair[1]], 2 * tol, eps, nodes=1536)
    separation = abs(inner.forward_numerator - outer.forward_numerator) / (1 + farfield.arb(eps))
    margin = (separation - inner.error - outer.error) / farfield.exact_real(center)
    if not margin > 0:
        raise ArithmeticError(f"forward separation not certified on [{left}, {right}]: {margin}")
    bounds = [margin]
    for response in farfield.parity_response_bounds(inner, outer, 1 + farfield.arb(eps)):
        bounds.append(response / farfield.exact_real(center))
    lower = [bound.lower().fmpq() for bound in bounds]
    return tuple(Fraction(int(x.numerator), int(x.denominator)) for x in lower)


def low_frequency_parity_bounds(wall, upper_k):
    """Lower bounds on the cosine trace and on the sine trace divided by k."""
    pi = farfield.arb.pi()
    even_width = min(farfield.arb(1), pi / (4 * upper_k * wall.upper))
    odd_width = min(farfield.arb(1), pi / (2 * upper_k * wall.upper))
    even = wall.lower**2 / wall.jacobian * (2 * pi * even_width).sqrt()
    odd_per_k = 4 * wall.lower**3 / wall.jacobian * (odd_width**3 / (3 * pi)).sqrt()
    return even, odd_per_k


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--workers", default=4, type=int)
    args = parser.parse_args()
    if args.workers < 1:
        parser.error("--workers must be positive")
    start_time = time.monotonic()
    params = json.loads((Path(__file__).with_name("baseline") / "refined_pair.json").read_text(),
                        parse_float=Fraction, parse_int=Fraction)["p"]
    if len(params) != 10:
        raise ValueError("expected five radius and five gap coefficients")
    inner, gap = params[:5], params[5:]
    if radial_lower(inner) <= 0:
        raise ArithmeticError("positive inner radius has not been certified")
    gap_lower = radial_lower(gap)
    if gap_lower <= 0:
        raise ArithmeticError("strict nesting has not been certified")
    outer = [a + b for a, b in zip(inner, gap)]
    width = gap_upper_bound(gap) + len(gap) * COEFFICIENT_TOL
    farfield.ctx.prec = 192
    cutoff = farfield.arb.pi() / farfield.exact_real(width)
    if not farfield.exact_real(START) < cutoff:
        raise ArithmeticError("the radial cutoff does not reach the first numerical cell")
    print(f"rigorous radial gap upper bound: {farfield.exact_real(width).upper()}", flush=True)
    print(f"exclusive radial spectral cutoff lower bound: {cutoff.lower()}", flush=True)
    endpoints = [START + i * (STOP - START) / CELLS for i in range(CELLS + 1)]
    intervals = list(zip(endpoints, endpoints[1:]))
    pair = (inner, outer)
    with ProcessPoolExecutor(max_workers=args.workers) as pool:
        margins = list(pool.map(cell_margin, [pair] * CELLS, intervals))
    index = min(range(CELLS), key=lambda i: margins[i][0])
    margin = farfield.exact_real(margins[index][0])
    shape_tol = farfield.exact_real(COEFFICIENT_TOL)
    wall_i = farfield.radial_bounds(list(map(farfield.exact_real, inner)), shape_tol)
    wall_o = farfield.radial_bounds(list(map(farfield.exact_real, outer)), 2 * shape_tol)
    low_even, low_odd_per_k = low_frequency_parity_bounds(wall_o, farfield.exact_real(START))
    probe = farfield.reciprocal_probe_bound(wall_i, wall_o, farfield.exact_real(gap_lower),
                                            farfield.exact_real(STOP))
    # Below START no nonzero shell mode exists. The wall single-layer equation
    # and the Schur bound ||S_k|| <= J_o / m_o give a static-uniform trace gap.
    low_trace_margin = (4 * farfield.arb.pi()).sqrt() * wall_o.lower**2 / wall_o.jacobian
    if not low_trace_margin > 1:
        raise ArithmeticError("the low-frequency wall Neumann bound was not certified")
    integral2, integral4 = farfield.separated_angular_integrals(wall_i, wall_o, farfield.exact_real(gap_lower))
    green_bound = farfield.inner_green_layer_bound(wall_i, wall_o, integral2, integral4, farfield.exact_real(STOP))
    trace_scale = 4 * farfield.arb.pi() / green_bound
    quadratic_margin = (trace_scale * margin).sqrt()
    parity_bounds = [farfield.exact_real(min(values[j] for values in margins)) for j in (1, 2)]
    if not all(bound > 0 for bound in parity_bounds):
        raise ArithmeticError("an axial parity combination was not separated on the band")
    parity_trace = [(trace_scale * bound).sqrt() for bound in parity_bounds]
    trace_margin = 4 * farfield.arb.pi() * margin / probe
    if not (margin > farfield.arb("42.1387") and quadratic_margin > farfield.arb("0.1981")
            and low_even > farfield.arb("0.20548") and low_odd_per_k > farfield.arb("0.18258")
            and parity_trace[0] > farfield.arb("0.1221") and parity_trace[1] > farfield.arb("0.1161")):
        raise ArithmeticError("the uniform bounds did not meet the stated margins")
    print(f"low-frequency shell trace L2 lower bound: {low_trace_margin.lower().str(12)}")
    print(f"low-frequency even trace and odd trace/k lower bounds: "
          f"{low_even.lower().str(12)}, {low_odd_per_k.lower().str(12)}")
    print(f"certified closed frequency cells: {CELLS}")
    print(f"smallest forward separation lower bound: {margin.lower().str(12)}")
    print(f"minimizing certificate cell: [{intervals[index][0]}, {intervals[index][1]}]")
    print(f"uniform reciprocal probe norm upper bound: {probe.upper().str(12)}")
    print(f"uniform shell trace L2 residual lower bound: {trace_margin.lower().str(12)}")
    print(f"uniform quadratic trace lower bound: {quadratic_margin.lower().str(12)}")
    print(f"band parity response lower bounds: {parity_bounds[0].lower().str(12)}, {parity_bounds[1].lower().str(12)}")
    print(f"band parity trace lower bounds: {parity_trace[0].lower().str(12)}, {parity_trace[1].lower().str(12)}")
    print(f"elapsed seconds: {time.monotonic() - start_time:.1f}")


if __name__ == "__main__":
    main()
