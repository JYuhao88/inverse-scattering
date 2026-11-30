"""Verify the inward equatorial derivative margin for 5 <= ka <= 20.

At each frequency node Arb bounds a real polynomial on the full compactified
radius using its Bernstein coefficients. An analytic second-derivative bound
covers the interval between consecutive frequency nodes.
"""

from functools import lru_cache
from math import comb, factorial

from certify_upstream_sphere import HALF, HANKEL_COEFFICIENTS, I, powers
from flint import acb, acb_poly, arb, arb_poly, ctx, fmpq

ctx.prec = 168
PHASE_DEGREE = 85
FREQUENCY_CELLS = 1024
MARGIN = fmpq(1, 1000)


def radial_polynomial(b, degree):
    """Remove the phase from −x^(N+2) times the finite radial derivative."""
    inverse_powers = powers(I / b, degree)
    bessel_factor = (arb.pi() / (2 * b)).sqrt()
    c = [acb(0) for _ in range(degree + 1)]
    for ell in range(0, degree + 1, 2):
        row = HANKEL_COEFFICIENTS[ell]
        hankel = sum(a * z for a, z in zip(row, inverse_powers))
        j = bessel_factor * b.bessel_j(ell + HALF)
        legendre = fmpq(comb(ell, ell // 2), 2**ell)
        weight = (2 * ell + 1) * legendre * j / hankel
        for order, coefficient in enumerate(row):
            c[order] += weight * coefficient * inverse_powers[order]

    poly = [acb(0) for _ in range(degree + 2)]
    for order, coefficient in enumerate(c):
        poly[degree - order] += (order + 1) * coefficient
        poly[degree + 1 - order] -= I * b * coefficient
    return acb_poly(poly)


@lru_cache
def bernstein_factors(degree):
    convolution = arb_poly([arb(1) / factorial(i) for i in range(degree + 1)])
    row_factors = [arb(factorial(i)) / factorial(degree) for i in range(degree + 1)]
    return convolution, row_factors


def node_lower_bound(frequency, degree):
    """Minimum Bernstein coefficient of the phase-approximated real part."""
    b = arb(frequency)
    phase_coeffs = [acb(1)]
    for n in range(1, PHASE_DEGREE + 1):
        phase_coeffs.append(phase_coeffs[-1] * I * b / n)
    product = radial_polynomial(b, degree) * acb_poly(phase_coeffs) * (-I * b).exp()
    real = [value.real for value in product.coeffs()]
    m = len(real) - 1
    kernel, row_factors = bernstein_factors(m)
    scaled = arb_poly([value * factorial(m - k) for k, value in enumerate(real)])
    convolution = scaled * kernel
    return min(
        (convolution[i] * factor).lower() for i, factor in enumerate(row_factors)
    )


def uniform_error(left, right, degree):
    """Taylor remainder in the phase and second-order frequency interpolation error."""
    amplitude = arb(0)
    second_derivative = arb(0)
    for ell in range(0, degree + 1, 2):
        angular = arb((2 * ell + 1) * comb(ell, ell // 2)) / 2**ell
        h = 1 + arb(ell + 1) / left
        first = 2 * h
        second = (
            2 * (1 + arb(2) / left + arb((ell + 1) * (ell + 2)) / left**2) + 4 * h**2
        )
        size = ell + 1 + right
        amplitude += angular * size
        second_derivative += angular * (
            arb(size) / 3 + size * first + 1 + size * second + 2 * first
        )
    phase_order = PHASE_DEGREE + 1
    phase_error = amplitude * arb(right) ** phase_order / factorial(phase_order)
    return phase_error + second_derivative / (8 * FREQUENCY_CELLS**2)


def certify_band(left):
    right = left + 1
    degree = 2 * (right // 2)
    if (degree + 2) * (degree + 3) < right**2:
        raise RuntimeError("omitted modes fall below the Riccati barrier")
    error = uniform_error(left, right, degree)
    minimum = None
    for index in range(FREQUENCY_CELLS + 1):
        b = left + fmpq(index, FREQUENCY_CELLS)
        lower = (node_lower_bound(b, degree) - error).lower()
        if not lower > MARGIN:
            raise RuntimeError(f"could not certify the margin near ka = {b}")
        minimum = lower if minimum is None else min(minimum, lower)
    print(
        f"[{left},{right}] verified at degree {degree} in {FREQUENCY_CELLS} frequency "
        f"cells, lower bound {minimum}",
        flush=True,
    )


if __name__ == "__main__":
    for left_endpoint in range(5, 20):
        certify_band(left_endpoint)
    print(f"Scaled finite derivative > {MARGIN} on each band throughout 0 <= r/a <= 1.")
