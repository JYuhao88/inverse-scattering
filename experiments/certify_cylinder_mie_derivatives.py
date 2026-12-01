"""Uniform radial and mixed derivative bounds for the demodulated Mie field."""

from math import comb, factorial

from certify_cylinder_polynomial_mie import BALL, CYLINDER, EDGE, END, LAST
from certify_cylinder_side_mie import (
    absolute_amplitude,
    amplitude_polynomials,
    decreasing_range,
    mie_series,
    mie_truncation_tail,
)
from flint import acb, arb, fmpq


def kernel_range(order, x, evanescent, gaussian):
    if gaussian:
        # cosh s >= 1+s^2/2 in the integral for K_order, then complete a square.
        bound = (arb.pi() / (2 * x)).sqrt() * (-x + order**2 / (2 * x)).exp()
        return arb(0).union(bound.upper())
    if evanescent:
        return decreasing_range(lambda p: p.bessel_k(order), x)
    return decreasing_range(lambda p: abs(acb(p.bessel_j(order), p.bessel_y(order))), x)


def core_integrals(polynomials, tail):
    t = arb(CYLINDER)
    totals = [arb(0) for _ in range(4)]

    def add_cells(lo, hi, count, evanescent, gaussian=False):
        step = (hi - lo) / count
        for index in range(count):
            mid = lo + (fmpq(index) + fmpq(1, 2)) * step
            point = arb(arb(mid), arb(step / 2))
            if evanescent:
                transverse = point
                xi = (1 + transverse**2).sqrt()
                signs = (xi, -xi)
                jac = transverse / (arb.pi() * xi)
            else:
                transverse = (1 - point**2).sqrt()
                signs = (point,)
                jac = arb(1) / 2
            kernels = [
                kernel_range(order, t * transverse, evanescent, gaussian)
                for order in range(3)
            ]
            radial = transverse * kernels[1]
            double = transverse**2 * (kernels[0] + kernels[2]) / 2
            for axial in signs:
                amp = absolute_amplitude(polynomials, axial, tail)
                shifted = abs(axial - 1)
                mass = amp * jac * arb(step)
                for i, value in enumerate((radial, radial * shifted, radial * shifted**2, double)):
                    totals[i] += mass * value

    add_cells(-1 + EDGE, 1 - EDGE, 8192, False)
    add_cells(EDGE, fmpq(4), 8192, True)
    add_cells(fmpq(4), fmpq(16), 8192, True, True)
    add_cells(fmpq(16), fmpq(END), 8192, True, True)
    return totals


def omitted_integrals(coefficients, tail):
    b, t, delta = arb(BALL), arb(CYLINDER), arb(EDGE)
    assert t * (2 * delta).sqrt() < 1
    assert t * delta < 1
    c_a = sum(map(abs, coefficients), arb(0)) + tail
    # H1(x) <= 4/x and (|H0(x)|+|H2(x)|)/2 <= 9/x^2 on 0<x<=1.
    propagating = [c_a * delta * value for value in (4/t, 8/t, 16/t, 9/t**2)]
    amplitude_prefactor = b * (1 + 2 * b) * b.exp()
    # Here gamma K1(t gamma) <= 2/t, gamma^2 K2(t gamma) <= 4/t^2.
    # gamma^2 K0(t gamma) <= 3 by K0 <= 2-log(gamma) and gamma<=1.
    near_mass = amplitude_prefactor * (b * delta).exp() * delta**2 / arb.pi()
    near = [near_mass * value for value in (2/t, 6/t, 18/t, (3+4/t**2)/2)]
    # At large gamma each multiplier is bounded by (gamma+2)^3.
    end = arb(END)
    decay = t - b
    moment = sum(
        comb(3, j) * (end + 2)**(3-j) * factorial(j) / decay**(j+1)
        for j in range(4)
    )
    far = (
        2 / arb.pi() * amplitude_prefactor * (arb.pi() / (2*t*end)).sqrt()
        * (-decay*end + 2/(t*end)).exp() * moment
    )
    return [p + n + far for p, n in zip(propagating, near)]


def main():
    coefficients = mie_series(BALL, LAST)
    polynomials = amplitude_polynomials(coefficients)
    tail = mie_truncation_tail(BALL, LAST, END)
    core = core_integrals(polynomials, tail)
    omitted = omitted_integrals(coefficients, tail)
    upper = [c + o for c, o in zip(core, omitted)]
    names = ("rho", "rho z", "rho zz", "rho rho")
    thresholds = (1169, 1003, 1415, 1288)
    for name, value, threshold in zip(names, upper, thresholds):
        print(f"v_{name}: {value.upper()}", flush=True)
        assert value < arb(fmpq(threshold, 1000))


if __name__ == "__main__":
    main()
