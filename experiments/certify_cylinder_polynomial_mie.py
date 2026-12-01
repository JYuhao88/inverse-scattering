"""Separate a quartic cylindrical data majorant from every affine one."""

from math import comb, factorial

from certify_cylinder_side_mie import (
    absolute_amplitude,
    amplitude_polynomials,
    decreasing_range,
    hankel0_abs,
    integral_rectangle_bounds,
    mie_series,
    mie_truncation_tail,
)
from flint import acb, arb, arb_poly, fmpq

BALL = fmpq(43, 20)
CYLINDER = fmpq(12, 5)
UPPER_ROOT_RADIUS = fmpq(241, 100)
EDGE = fmpq(1, 8192)
END = 128
LAST = 120
COEFFICIENTS = [
    fmpq(1),
    fmpq(578132, 10**6),
    fmpq(-462494, 10**6),
    fmpq(-161175, 10**6),
    fmpq(48302, 10**6),
]
POLYNOMIAL = arb_poly([arb(c) for c in COEFFICIENTS])


def weight(xi):
    return abs(POLYNOMIAL(xi - 1))


def compact_upper(polynomials, tail):
    t = arb(CYLINDER)

    def propagating(xi):
        kernel = decreasing_range(hankel0_abs, t * (1 - xi**2).sqrt())
        value = weight(xi) * absolute_amplitude(polynomials, xi, tail) * kernel / 2
        return value, arb(0)

    def evanescent(gamma):
        return evan_with_kernel(gamma, False)

    def evanescent_far(gamma):
        return evan_with_kernel(gamma, True)

    def evan_with_kernel(gamma, gaussian_bound):
        xi = (1 + gamma**2).sqrt()
        if gaussian_bound:
            x = t * gamma
            bound = (arb.pi() / (2 * x)).sqrt() * (-x).exp()
            kernel = arb(0).union(bound.upper())
        else:
            kernel = decreasing_range(lambda x: x.bessel_k(0), t * gamma)
        kernel *= gamma / (arb.pi() * xi)
        value = sum(weight(y) * absolute_amplitude(polynomials, y, tail) for y in (xi, -xi))
        return value * kernel, arb(0)

    total, _ = integral_rectangle_bounds(-1 + EDGE, 1 - EDGE, 8192, propagating)
    ranges = [
        (EDGE, 4, 8192, evanescent),
        (4, 16, 8192, evanescent_far),
        (16, END, 8192, evanescent_far),
    ]
    for lo, hi, cells, fn in ranges:
        integral, _ = integral_rectangle_bounds(fmpq(lo), fmpq(hi), cells, fn)
        total += integral
    return total


def omitted_upper(coefficients, tail):
    b, t, delta = arb(BALL), arb(CYLINDER), arb(EDGE)
    assert t * (2 * delta).sqrt() < 1
    assert t * delta < 1
    c_a = sum(map(abs, coefficients), arb(0)) + tail

    cap_cell = arb(1 - delta / 2, delta / 2)
    prop = (weight(cap_cell) + weight(-cap_cell)) * c_a
    prop *= delta * (arb("4.5") - delta.log() / 2) / 2

    amplitude_prefactor = b * (1 + 2 * b) * b.exp()
    evan_cell = arb(1).union((1 + delta**2).sqrt().upper())
    near = (weight(evan_cell) + weight(-evan_cell)) * amplitude_prefactor
    near *= (b * delta).exp() * delta**2 / (2 * arb.pi()) * (arb("2.5") - delta.log())

    # For gamma >= END, |xi - 1| <= gamma + 2 and exp decay is t - b.
    decay = t - b
    end = arb(END)
    tail_polynomial = sum(
        comb(4, j) * (end + 2)**(4 - j) * factorial(j) / decay**(j + 1)
        for j in range(5)
    )
    far = 2 / arb.pi() * amplitude_prefactor * (arb.pi() / (2 * t * end)).sqrt()
    far *= arb(sum(map(abs, COEFFICIENTS))) * (-decay * end).exp() * tail_polynomial
    return prop, near, far


def lower_affine(polynomials, tail):
    # Integrate only disjoint compact intervals. Each directed density lower
    # bound gives one signed affine cell average by Jensen's inequality.
    t = arb(UPPER_ROOT_RADIUS)
    atoms = []

    def add_cells(lo, hi, count, kernel):
        step = (hi - lo) / count
        for index in range(count):
            midpoint = lo + (fmpq(index) + fmpq(1, 2)) * step
            xi = arb(arb(midpoint), arb(step / 2))
            density = absolute_amplitude(polynomials, xi, tail) * kernel(xi)
            mass = max(fmpq(0), density.lower().fmpq()) * step
            atoms.append((midpoint - 1, mass))

    def prop_kernel(xi):
        return decreasing_range(hankel0_abs, t * (1 - xi**2).sqrt()) / 2

    def evan_kernel(xi):
        return decreasing_range(lambda x: x.bessel_k(0), t * (xi**2 - 1).sqrt()) / arb.pi()

    add_cells(-1 + EDGE, 1 - EDGE, 8192, prop_kernel)
    for sign in (1, -1):
        for lo, hi, count in [(1 + EDGE, fmpq(4), 8192), (fmpq(4), fmpq(16), 8192)]:
            if sign == -1:
                lo, hi = -hi, -lo
            add_cells(lo, hi, count, evan_kernel)

    # The lower sum is a finite exact L¹ regression. Its optimum occurs at
    # a weighted median of -1/d, with weights mass*|d| and d=midpoint-1.
    breaks = sorted((-1 / d, mass * abs(d)) for d, mass in atoms if d and mass)
    assert breaks
    half = sum((w for _, w in breaks), fmpq(0)) / 2
    partial = fmpq(0)
    for slope, mass in breaks:
        partial += mass
        if partial >= half:
            break
    return sum((mass * abs(1 + slope * d) for d, mass in atoms), fmpq(0))



def equatorial_total():
    """Point value of the physical complex total at rho=241/100, z=0."""
    last = 24
    b, r = arb(BALL), arb(UPPER_ROOT_RADIUS)
    scale = (arb.pi() / (2 * r)).sqrt()
    total = acb(1)
    legendre_zero = fmpq(1)
    for ell in range(0, last + 1, 2):
        if ell:
            legendre_zero *= -fmpq(ell - 1, ell)
        order = arb(ell) + arb(1) / 2
        j = b.bessel_j(order)
        h_b = acb(j, b.bessel_y(order))
        h_r = acb(r.bessel_j(order), r.bessel_y(order))
        total -= (2 * ell + 1) * (-1)**(ell // 2) * arb(legendre_zero) * scale * j * h_r / h_b

    # |h_l(r)/h_l(b)| <= b/r from the positive inverse-power polynomial.
    # Also |j_l(b)| <= exp(b^2/6)*b^l/(2*l+1)!! and |P_l(0)| <= 1.
    first = last + 1
    odd_factorial = factorial(2 * first) // (2**first * factorial(first))
    assert BALL / (2 * first + 1) < fmpq(1, 2)
    tail = 2 * (b**2 / 6).exp() * b**(first + 1) / (r * odd_factorial)
    disk = (abs(total) - tail).lower()
    real = total.real + arb(0, tail.upper())
    imag = total.imag + arb(0, tail.upper())
    assert arb(fmpq(176230, 10**6)) < real < arb(fmpq(176231, 10**6))
    assert arb(fmpq(-150913, 10**6)) < imag < arb(fmpq(-150912, 10**6))
    assert disk > arb(fmpq(232016, 10**6))
    print(f"equatorial complex total at {UPPER_ROOT_RADIUS}: {real} + i*{imag}", flush=True)
    print(f"equatorial degree tail {tail}; modulus lower {disk}", flush=True)


def main():
    coefficients = mie_series(BALL, LAST)
    polynomials = amplitude_polynomials(coefficients)
    tail = mie_truncation_tail(BALL, LAST, END)
    assert tail < arb(fmpq(1, 10**20))
    head = compact_upper(polynomials, tail)
    edges = omitted_upper(coefficients, tail)
    upper = head + sum(edges, arb(0))
    print(f"uniform Mie truncation tail {tail}", flush=True)
    print(f"quartic compact integral {head}; omitted upper bounds {edges}", flush=True)
    print(f"quartic directed upper at {CYLINDER}: {upper.upper()}", flush=True)
    assert upper < arb(fmpq(931921, 10**6))
    assert arb(CYLINDER).bessel_j(0) > 0 > arb(UPPER_ROOT_RADIUS).bessel_j(0)
    lower = lower_affine(polynomials, tail)
    print(f"all-affine directed lower at {UPPER_ROOT_RADIUS}: {arb(lower)}", flush=True)
    assert lower > fmpq(1048696, 10**6)
    equatorial_total()


if __name__ == "__main__":
    main()
