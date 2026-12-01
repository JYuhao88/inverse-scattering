"""Certify weighted cylindrical confinement for the physical sphere b=17/10."""

from math import factorial

from flint import acb, arb, arb_poly, ctx, fmpq

ctx.prec = 128
BALL = fmpq(17, 10)
CYLINDER = fmpq(12, 5)
UPPER_ROOT_RADIUS = fmpq(241, 100)
EDGE = fmpq(1, 2048)
EVANESCENT_END = 28
LAST = 58


def mie_series(ball=BALL, last=LAST):
    """Finite physical Mie amplitude, in the ordinary Legendre basis."""
    b = arb(ball)
    scale = (arb.pi() / (2 * b)).sqrt()
    coefficients = []
    for ell in range(last + 1):
        order = arb(ell) + arb(1) / 2
        j = scale * b.bessel_j(order)
        h = acb(j, scale * b.bessel_y(order))
        coefficients.append(acb(0, 2 * ell + 1) * j / h)
    return coefficients


def amplitude_polynomials(coefficients):
    """Collect both quadratures in the standard polynomial basis."""
    x = arb_poly([0, 1])
    previous, legendre = arb_poly([1]), x
    real = coefficients[0].real * previous
    imag = coefficients[0].imag * previous
    for ell in range(1, len(coefficients)):
        real += coefficients[ell].real * legendre
        imag += coefficients[ell].imag * legendre
        previous, legendre = (
            legendre,
            ((2 * ell + 1) * x * legendre - ell * previous) * (arb(1) / (ell + 1)),
        )
    return real, imag


def mie_truncation_tail(ball=BALL, last=LAST, evanescent_end=EVANESCENT_END):
    """Uniform Mie tail for |xi| <= EVANESCENT_END + 1."""
    ell = last + 1
    b = arb(ball)
    beta = 2 * (evanescent_end + 1) * ball**2
    ratio = fmpq(2 * ell + 3, 2 * ell + 1) * beta / (ell + 1)**2
    assert ratio < fmpq(1, 2)
    first = b * (b**2 / 6).exp() * (2 * ell + 1) * arb(beta)**ell / factorial(ell)**2
    return 2 * first


def absolute_amplitude(polynomials, xi, tail):
    real, imag = polynomials
    modulus = abs(acb(real(xi), imag(xi)))
    return max(arb(0), (modulus - tail).lower()).union((modulus + tail).upper())


def hankel0_abs(x):
    return abs(acb(x.bessel_j(0), x.bessel_y(0)))


def decreasing_range(function, argument):
    """Monotone special function, evaluated only at point endpoints."""
    return function(argument.lower()).union(function(argument.upper()))


def integral_rectangle_bounds(lower, upper, count, integrand):
    step = (upper - lower) / count
    ordinary = arb(0)
    weighted = arb(0)
    for index in range(count):
        midpoint = lower + (fmpq(index) + fmpq(1, 2)) * step
        cell = arb(arb(midpoint), arb(step / 2))
        v, w = integrand(cell)
        ordinary += v * arb(step)
        weighted += w * arb(step)
    return ordinary, weighted


def weight(xi):
    return abs((3 + 5 * xi) / 8)


def propagating_endpoints(coefficients, tail):
    """Both omitted real endpoints use |H_0(x)| <= 4-log x for x <= 1."""
    assert arb(CYLINDER) * (2 * arb(EDGE)).sqrt() < 1
    amplitude_sup = sum(map(abs, coefficients), arb(0)) + tail
    delta = arb(EDGE)
    # The weight is <=1 for |xi|<=1. The two equal caps cancel the 1/2.
    return amplitude_sup * delta * (arb("4.5") - delta.log() / 2)


def evanescent_tails():
    """Upper bounds for both signs of xi, for both integral weights."""
    b, t = arb(BALL), arb(CYLINDER)
    decay = t - b
    amplitude_prefactor = b * (1 + 2 * b) * b.exp()
    delta = arb(EDGE)
    assert t * delta < 1
    # K0(t gamma) <= 2-log(gamma), |weight|<=1+gamma and dxi/dgamma<=gamma.
    near = (
        2 / arb.pi() * amplitude_prefactor * (b * delta).exp()
        * (1 + delta) * delta**2 / 2 * (arb("2.5") - delta.log())
    )
    end = arb(EVANESCENT_END)
    # K0(t gamma) <= sqrt(pi/(2 t gamma)) exp(-t gamma).
    far = (
        2 / arb.pi() * amplitude_prefactor * (arb.pi() / (2 * t * end)).sqrt()
        * (-decay * end).exp() * ((1 + end) / decay + 1 / decay**2)
    )
    return near, far


def finite_integrals(polynomials, tail, t):
    def propagating(xi):
        h = decreasing_range(hankel0_abs, t * (1 - xi**2).sqrt())
        value = h * absolute_amplitude(polynomials, xi, tail) / 2
        return value, weight(xi) * value

    def evanescent(gamma):
        xi = (1 + gamma**2).sqrt()
        kernel = decreasing_range(lambda x: x.bessel_k(0), t * gamma)
        kernel *= gamma / (arb.pi() * xi)
        plus = kernel * absolute_amplitude(polynomials, xi, tail)
        minus = kernel * absolute_amplitude(polynomials, -xi, tail)
        return plus + minus, weight(xi) * plus + weight(-xi) * minus

    # Finer cells through the low evanescent region keep dependency errors small.
    p, pw = integral_rectangle_bounds(-1 + EDGE, 1 - EDGE, 4096, propagating)
    e, ew = integral_rectangle_bounds(EDGE, fmpq(4), 4096, evanescent)
    e_high, ew_high = integral_rectangle_bounds(
        fmpq(4), fmpq(EVANESCENT_END), 4096, evanescent
    )
    return p + e + e_high, pw + ew + ew_high


def main():
    coefficients = mie_series()
    polynomials = amplitude_polynomials(coefficients)
    tail = mie_truncation_tail()
    t = arb(CYLINDER)
    core, core_weighted = finite_integrals(polynomials, tail, t)
    prop_tail = propagating_endpoints(coefficients, tail)
    evan_near, evan_far = evanescent_tails()
    outside = prop_tail + evan_near + evan_far
    ordinary = core + arb(0).union(outside.upper())
    weighted = core_weighted + arb(0).union(outside.upper())
    print(f"Mie mode tail: {tail}")
    print(f"Propagating endpoints, evanescent near and far upper bounds: {prop_tail}, {evan_near}, {evan_far}")
    print(f"Ordinary and weighted integral enclosures: {ordinary}, {weighted}")
    print(f"Directed ordinary lower and weighted upper: {ordinary.lower()}, {weighted.upper()}")
    assert ordinary > arb(fmpq(1097054, 10**6))
    assert weighted < arb(fmpq(759268, 10**6))
    # J_0'=-J_1, with J_1(x)>0 on (0,T] by its decreasing alternating series.
    assert CYLINDER**2 < 8
    assert t.bessel_j(0) > 0
    print(f"J0(12/5) = {t.bessel_j(0)} > 0, before its first positive zero")
    upper_root_radius = arb(UPPER_ROOT_RADIUS)
    assert upper_root_radius.bessel_j(0) < 0
    # The ordinary integral decreases in the radius. Its lower bound beyond
    # the first disk root excludes its use throughout the disk spectral range.
    outside_root_core, _ = finite_integrals(polynomials, tail, upper_root_radius)
    assert outside_root_core > arb(fmpq(1093272, 10**6))
    print(f"Ordinary lower at 241/100 > j0,1: {outside_root_core.lower()}")


if __name__ == "__main__":
    main()
