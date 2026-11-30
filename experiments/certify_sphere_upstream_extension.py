"""Certify monotone upstream scattering for 12 <= ka <= 20 using Arb balls."""

from certify_upstream_sphere import (
    HALF,
    I,
    bernstein_weights,
    hankel_coefficients,
    inner_product_tail,
    powers,
)
from flint import acb, arb, arb_poly, ctx, fmpq

ctx.prec = 144
LAST_MODE = 53
FIRST_FREQUENCY = 12
LAST_FREQUENCY = 20
CELLS_PER_UNIT = 128
ROWS = hankel_coefficients(LAST_MODE)
TAIL = arb(inner_product_tail(LAST_MODE, LAST_FREQUENCY))


def spherical_j_majorants(b):
    """Return b^ell/(2ell+1)!! by the Poisson integral."""
    bounds = [arb(1)]
    for ell in range(1, LAST_MODE + 2):
        bounds.append(bounds[-1] * b / (2 * ell + 1))
    return bounds


def centered_transfers(lo, hi):
    """Return C and its b derivative at midpoint, and uniform second-order errors."""
    midpoint, radius = arb((lo + hi) / 2), arb((hi - lo) / 2)
    left = arb(lo)
    inverse_powers = powers(I / midpoint, LAST_MODE)
    root = (arb.pi() / (2 * midpoint)).sqrt()
    j_values = [root * midpoint.bessel_j(ell + HALF) for ell in range(LAST_MODE + 2)]
    j_majorants = spherical_j_majorants(arb(hi))
    coefficients = [acb(0) for _ in ROWS]
    derivatives = [acb(0) for _ in ROWS]
    error_C, error_D = arb(0), arb(0)
    phase = acb(1)

    for ell, row in enumerate(ROWS):
        terms = [a * q for a, q in zip(row, inverse_powers)]
        hankel = sum(terms)
        log_derivative = -sum(p * a for p, a in enumerate(terms)) / (midpoint * hankel)
        scale = (2 * ell + 1) * phase / hankel
        j = j_values[ell]
        dj = ell * j / midpoint - j_values[ell + 1]
        for p, term in enumerate(terms):
            coefficients[p] += scale * j * term
            derivatives[p] += scale * term * (dj - j * (p / midpoint + log_derivative))
        phase *= -I

        # Midpoint Taylor, Poisson bounds, derivative recurrence, and the Bessel ODE.
        j_bound = (
            (abs(j) + radius * (abs(dj) + radius / 6)).min(j_majorants[ell]).min(arb(1))
        )
        dj_bound = (
            (abs(dj) + radius / 3)
            .min(ell * j_bound / left + j_majorants[ell + 1])
            .min(HALF)
        )
        ddj_bound = (
            2 * dj_bound / left + (1 + ell * (ell + 1) / left**2) * j_bound
        ).min(arb(1) / 3)

        # Bounds for tL, t²L', t³L'', where L is the outgoing polynomial log derivative.
        alpha = arb(ell * (ell + 1)).sqrt()
        K0 = ell + alpha
        K1 = ell + 2 * ell**2 + 2 * ell * alpha
        K2 = 2 * ell + 6 * ell**2 + 4 * ell**3 + (2 * ell + 8 * ell**2) * alpha
        H_b = 2 * K0 / left
        H_bb = (4 * K0**2 + 2 * K1) / left**2
        D = 1 + K0
        D_b = H_b * D + (K0 + K1) / left
        D_bb = H_bb * D + 2 * H_b * (K0 + K1) / left + (2 * K1 + K2) / left**2
        error_C += (2 * ell + 1) * (ddj_bound + 2 * dj_bound * H_b + j_bound * H_bb)
        error_D += (2 * ell + 1) * (ddj_bound * D + 2 * dj_bound * D_b + j_bound * D_bb)

    return coefficients, derivatives, error_C * radius**2 / 2, error_D * radius**2 / 2


def bernstein_coefficients(coeffs):
    weights = bernstein_weights(len(coeffs) - 1)
    return [sum(w * a for w, a in zip(row, coeffs)) for row in weights]


def bernstein_max_abs(coeffs):
    return max(abs(c).upper() for c in bernstein_coefficients(coeffs))


def real_pairing(first, second):
    first_real = arb_poly([c.real for c in first])
    first_imag = arb_poly([c.imag for c in first])
    second_real = arb_poly([c.real for c in second])
    second_imag = arb_poly([c.imag for c in second])
    return first_real * second_real + first_imag * second_imag


def certify_cell(lo, hi):
    c0, c1, e_c, e_d = centered_transfers(lo, hi)
    d0 = [(p + 1) * c for p, c in enumerate(c0)]
    d1 = [(p + 1) * c for p, c in enumerate(c1)]
    q0 = real_pairing(c0, d0)
    q1 = real_pairing(c1, d0) + real_pairing(c0, d1)
    radial_degree = 2 * LAST_MODE
    bern0 = bernstein_coefficients([q0[p] for p in range(radial_degree + 1)])
    bern1 = bernstein_coefficients([q1[p] for p in range(radial_degree + 1)])

    radius = arb((hi - lo) / 2)
    linear_lower = min((a - radius * abs(b)).lower() for a, b in zip(bern0, bern1))
    c0_max, c1_max = bernstein_max_abs(c0), bernstein_max_abs(c1)
    d0_max, d1_max = bernstein_max_abs(d0), bernstein_max_abs(d1)
    product_error = (
        radius**2 * c1_max * d1_max
        + e_c * (d0_max + radius * d1_max)
        + e_d * (c0_max + radius * c1_max)
        + e_c * e_d
    )
    return (linear_lower - product_error - TAIL).lower()


def main():
    first = FIRST_FREQUENCY * CELLS_PER_UNIT
    last = LAST_FREQUENCY * CELLS_PER_UNIT
    minimum = None
    for index in range(first, last):
        lo, hi = fmpq(index, CELLS_PER_UNIT), fmpq(index + 1, CELLS_PER_UNIT)
        lower = certify_cell(lo, hi)
        if not lower > arb(1) / 64:
            raise RuntimeError(f"inconclusive on b in [{lo}, {hi}], bound {lower}")
        minimum = lower if minimum is None else min(minimum, lower)
    print(
        f"Certified {last - first} frequency cells on 12 <= ka <= 20, lower bound {minimum}"
    )


if __name__ == "__main__":
    main()
