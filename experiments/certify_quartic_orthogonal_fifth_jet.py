#!/usr/bin/env python3
"""Exact fifth-order conformal defect at the orthogonal quartic contact.

Requires python-flint. The parameter R is the root > 1 of 2*R^3-2*R-1.
The ray t(1+i) is not unit normalized.
"""

from flint import fmpq, fmpq_poly


def series_product(left, right, order, reduce):
    return [
        reduce(sum(left[j] * right[n - j] for j in range(n + 1)))
        for n in range(order + 1)
    ]


def poly_eval_interval(poly, lower, upper):
    lo = hi = fmpq(0)
    for coefficient in reversed(poly.coeffs()):
        products = (lo * lower, lo * upper, hi * lower, hi * upper)
        lo, hi = min(products) + coefficient, max(products) + coefficient
    return lo, hi


def main():
    radius = fmpq_poly([0, 1])
    minimal = 2 * radius**3 - 2 * radius - 1

    def reduce(poly):
        return fmpq_poly(poly) % minimal

    s = radius**2 - 1
    assert reduce(2 * s * radius - 1) == 0

    a2 = reduce(s + radius**2)
    a3 = reduce(s * a2 + radius)
    a4 = reduce(s * a2**2 - 2 * radius**2 * a3 + 2 * radius * a2 + fmpq(1, 2))
    leading = reduce(
        16 * (-(s + 2 * radius**2) * a4 + s * a2 * a3
              + radius * a2**2 - radius * a3 + a2)
    )
    assert leading == -8 * radius**2 + 32 * radius + 16

    # Expand the real and imaginary parts of ψ(t(1+i)) independently.
    # The fifth Taylor coefficient a5 is free. Its linear effect on the
    # order-five defect is (-8sR+4)*2*a5 = 0, since 2sR=1.
    for a5 in (0, 1):
        coefficients = [0, 1, a2, a3, a4, a5]
        real, imag = 1, 0
        x, z = [], []
        for coefficient in coefficients:
            x.append(reduce(real * coefficient))
            z.append(reduce(imag * coefficient))
            real, imag = real - imag, real + imag
        x[0] = radius
        xx = series_product(x, x, 5, reduce)
        zz = series_product(z, z, 5, reduce)
        rho_squared_minus_one = [reduce(u + v) for u, v in zip(xx, zz)]
        rho_squared_minus_one[0] -= 1
        squared = series_product(rho_squared_minus_one, rho_squared_minus_one, 5, reduce)
        residual = [reduce(squared[n] - 2 * z[n]) for n in range(6)]
        residual[0] = reduce(residual[0] - s**2)
        assert residual[:5] == [0] * 5
        assert residual[5] == leading

    # The derivative of the defining cubic is positive for R>1.
    lower, upper = fmpq(119, 100), fmpq(6, 5)
    assert 1 < lower < upper
    assert minimal(lower) < 0 < minimal(upper)
    for _ in range(24):
        midpoint = (lower + upper) / 2
        if minimal(midpoint) < 0:
            lower = midpoint
        else:
            upper = midpoint
    lo, hi = poly_eval_interval(leading, lower, upper)
    assert lo > 0
    print(f"a2 = {a2}; a3 = {a3}; a4 = {a4}")
    print(f"defect coefficient = {leading}")
    print(f"root in [{lower}, {upper}]")
    print(f"defect coefficient in [{lo}, {hi}]")


if __name__ == "__main__":
    main()
