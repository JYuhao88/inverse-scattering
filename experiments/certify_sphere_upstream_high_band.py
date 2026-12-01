"""Certify a zero-free upstream ray on 20 <= ka <= 40."""

import argparse
from concurrent.futures import ProcessPoolExecutor

from flint import acb, arb, fmpq

from certify_upstream_sphere import mode_tail

import certify_sphere_upstream_extension as previous


FIRST = 20
LAST = 40
CELLS_PER_UNIT = 256
LAST_MODE = 86
THRESHOLD = fmpq(1, 25)


def certify_band(left):
    # Configure the unchanged upstream Taylor/Bernstein calculation in this process.
    previous.LAST_MODE = LAST_MODE
    previous.ROWS = previous.hankel_coefficients(LAST_MODE)
    previous.TAIL = arb(previous.inner_product_tail(LAST_MODE, LAST))
    assert previous.TAIL < arb(fmpq(1, 10**10))
    lowest = None
    for index in range(left * CELLS_PER_UNIT, (left + 1) * CELLS_PER_UNIT):
        lo, hi = fmpq(index, CELLS_PER_UNIT), fmpq(index + 1, CELLS_PER_UNIT)
        bound = previous.certify_cell(lo, hi)
        if not bound > arb(THRESHOLD):
            raise ArithmeticError(f"inconclusive on [{lo},{hi}]: {bound}")
        lowest = bound if lowest is None else min(lowest, bound)
    return lowest.str(18), lowest.lower().fmpq()


def certify_fixed_point():
    """Enclose the physical monopole-centered trial and its allowed shape error."""
    phase = acb(0, 1)
    radius, receiver = arb(30), arb(35)
    scale = (arb.pi() / (2 * receiver)).sqrt()
    total = (-phase * receiver).exp()
    for ell in range(LAST_MODE + 1):
        order = arb(ell) + arb(1) / 2
        j = radius.bessel_j(order)
        h_radius = acb(j, radius.bessel_y(order))
        h_receiver = acb(receiver.bessel_j(order), receiver.bessel_y(order))
        total -= (2 * ell + 1) * (-phase)**ell * scale * j * h_receiver / h_radius
    tail, _ = mode_tail(LAST_MODE, 30)
    point_lower = abs(total) - radius / receiver * arb(tail)
    assert point_lower > arb(fmpq(1678, 1000))

    # A bound for the near-wall radial derivative of the trial total.
    smallest = fmpq(2999, 100)
    stretch = 30 / smallest
    assert stretch**(LAST_MODE + 1) < fmpq(11, 10)
    assert 1 + (LAST_MODE + 1) / smallest < 4
    n = LAST_MODE + 1
    first = fmpq(30**n)
    for factor in range(1, 2 * n, 2):
        first /= factor
    first *= stretch**(n + 1) * (1 + (n + 1) / smallest)
    quotient = fmpq(30, 2 * n + 1) * stretch * (smallest + n + 2) / (smallest + n + 1)
    assert quotient < fmpq(1, 4)
    assert 1 + 4 * fmpq(11, 10) * (LAST_MODE + 1)**2 + first / (1 - quotient) < 40000

    # The star-combined point-source estimate for any allowed inner wall.
    # W < 32, distance >= 4, boundary L2 residual <= 21 times pointwise residual.
    assert fmpq(32, 12) * (fmpq(35**2, 4**4) + fmpq(4 * 31**2, 4**2)) < 26**2
    assert 128 * arb.pi() < 21**2
    perturbation_error = fmpq(2 * 26 * 21 * 40000, 10**9)
    assert point_lower - arb(perturbation_error) > arb(fmpq(163, 100))
    print(f"physical trial modulus >= {point_lower.lower().str(18)}; "
          f"allowed inner trace error < {perturbation_error}; perturbed |total| > 1.63", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--workers", type=int, default=4)
    parser.add_argument("--point-only", action="store_true")
    args = parser.parse_args()
    certify_fixed_point()
    if args.point_only:
        return
    if args.workers < 1:
        parser.error("--workers must be positive")
    lowest = None
    with ProcessPoolExecutor(max_workers=args.workers) as pool:
        for left, (label, lower) in zip(range(FIRST, LAST), pool.map(certify_band, range(FIRST, LAST))):
            print(f"[{left},{left + 1}] least certified lower endpoint {label}", flush=True)
            lowest = lower if lowest is None else min(lowest, lower)
    print(f"All {(LAST - FIRST) * CELLS_PER_UNIT} frequency cells passed. "
          f"Global directed lower endpoint {arb(lowest).str(16)}", flush=True)


if __name__ == "__main__":
    main()
