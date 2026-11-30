"""Certify monotone upstream scattering for 6 <= ka <= 12 using Arb balls."""

from functools import lru_cache
from math import comb, factorial

from flint import acb, arb, arb_poly, ctx, fmpq


ctx.prec = 112
LOW_FREQUENCY = 6
HIGH_FREQUENCY = 12
LAST_MODE = 32
MAX_DEPTH = 22
CERTIFIED_MARGIN = fmpq(1, 10_000)
I = acb(0, 1)
HALF = arb(1) / 2


def hankel_coefficients(last_mode):
    return [
        [
            factorial(ell + p) // (factorial(p) * factorial(ell - p) * 2**p)
            for p in range(ell + 1)
        ]
        for ell in range(last_mode + 1)
    ]


HANKEL_COEFFICIENTS = hankel_coefficients(LAST_MODE)


def mode_tail(last_mode=LAST_MODE, high_frequency=HIGH_FREQUENCY):
    """Bound the tails of C and (v C)' in the notation of the proof."""
    first_mode = last_mode + 1
    first_weight = fmpq(high_frequency**first_mode)
    for factor in range(1, 2 * first_mode, 2):
        first_weight /= factor
    ratio = fmpq(high_frequency, 2 * first_mode + 1)
    amplitude_tail = first_weight / (1 - ratio)
    derivative_tail = 2 * first_weight * (
        (first_mode + 1) / (1 - ratio) + ratio / (1 - ratio) ** 2
    )
    return amplitude_tail, derivative_tail


def inner_product_tail(last_mode=LAST_MODE, high_frequency=HIGH_FREQUENCY):
    """Bound the difference of the exact and truncated scalar products."""
    amplitude_tail, derivative_tail = mode_tail(last_mode, high_frequency)
    amplitude_bound = (last_mode + 1) ** 2
    derivative_bound = 2 * (last_mode + 1) * amplitude_bound
    return (
        amplitude_tail * derivative_bound
        + derivative_tail * amplitude_bound
        + amplitude_tail * derivative_tail
    )


@lru_cache
def bernstein_weights(degree):
    return [
        [fmpq(comb(j, k), comb(degree, k)) for k in range(j + 1)]
        for j in range(degree + 1)
    ]


def powers(x, degree):
    result = [acb(1)]
    for _ in range(degree):
        result.append(result[-1] * x)
    return result


def truncated_scalar_product(lo, hi):
    """Enclose polynomial coefficients simultaneously for every b in [lo, hi]."""
    center = arb((lo + hi) / 2)
    radius = arb((hi - lo) / 2)
    frequency = arb(center, radius)
    inverse_powers = powers(I / frequency, LAST_MODE)
    center_powers = powers(I / center, LAST_MODE)
    root = (arb.pi() / (2 * center)).sqrt()
    midpoint_j = [root * center.bessel_j(ell + HALF) for ell in range(LAST_MODE + 2)]
    coeffs = [acb(0) for _ in range(LAST_MODE + 1)]
    phase = acb(1)

    for ell, row in enumerate(HANKEL_COEFFICIENTS):
        j_center = midpoint_j[ell]
        j_derivative = ell * j_center / center - midpoint_j[ell + 1]
        # Taylor bound uses |j_ell''| <= 1/3 on the real axis.
        j_radius = radius * (abs(j_derivative) + radius / 6)
        j_interval = j_center + arb(0, j_radius)

        inverse_center = 1 / sum(x * c for x, c in zip(center_powers, row))
        # D_ell(b) = p_ell(i/b) has |D_ell'/D_ell| <= ell/b + 1.
        inverse_radius = abs(inverse_center) * (
            radius * (1 + ell / arb(lo))
        ).expm1()
        error = arb(0, inverse_radius)
        inverse_interval = inverse_center + acb(error, error)

        scale = phase * (2 * ell + 1) * j_interval * inverse_interval
        if not scale.is_finite():
            return None
        for p, coefficient in enumerate(row):
            coeffs[p] += scale * coefficient * inverse_powers[p]
        phase *= -I

    real_part = arb_poly([c.real for c in coeffs])
    imag_part = arb_poly([c.imag for c in coeffs])
    real_derivative = arb_poly([(p + 1) * c.real for p, c in enumerate(coeffs)])
    imag_derivative = arb_poly([(p + 1) * c.imag for p, c in enumerate(coeffs)])
    return (
        real_part * real_derivative
        + imag_part * imag_derivative
        - arb_poly([arb(inner_product_tail())])
    )


def certify_box(lo, hi):
    """Certify the claimed margin on [lo, hi] x [0, 1], or return None."""
    polynomial = truncated_scalar_product(lo, hi)
    if polynomial is None:
        return None
    coeffs = polynomial.coeffs()
    if not coeffs:
        return None

    minimum = None
    for row in bernstein_weights(len(coeffs) - 1):
        bound = sum(x * c for x, c in zip(row, coeffs)).lower()
        if not bound > CERTIFIED_MARGIN:
            return None
        minimum = bound if minimum is None else min(minimum, bound)
    return minimum


def main():
    """Bisect frequency cells until every cell is proved or report failure."""
    for half_step in range(2 * LOW_FREQUENCY, 2 * HIGH_FREQUENCY):
        left, right = fmpq(half_step, 2), fmpq(half_step + 1, 2)
        pending = [(left, right, 0)]
        covered = 0
        minimum = None
        while pending:
            lo, hi, depth = pending.pop()
            bound = certify_box(lo, hi)
            if bound is not None:
                minimum = bound if minimum is None else min(minimum, bound)
                covered += 1
                continue
            if depth == MAX_DEPTH:
                raise RuntimeError(f"inconclusive on b in [{lo}, {hi}]")
            mid = (lo + hi) / 2
            pending.extend(((mid, hi, depth + 1), (lo, mid, depth + 1)))
        print(f"[{left}, {right}] certified by {covered} boxes, lower bound {minimum}", flush=True)
    print(f"Certified Q > {CERTIFIED_MARGIN} on 6 <= ka <= 12 and 0 <= a/r <= 1.")


if __name__ == "__main__":
    main()
