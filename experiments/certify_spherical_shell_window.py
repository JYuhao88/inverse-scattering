"""Bound the axisymmetric Dirichlet spectrum of two spherical comparison domains.

Run with python-flint. Uses positive Hankel modulus polynomials and monotone
Riemann sums for the unwrapped radial phase. A zero inner radius gives a ball.
"""

from flint import arb, ctx


def modulus_coefficients(degree):
    coefficients = [arb(1)]
    angular_energy = degree * (degree + 1)
    for j in range(degree):
        numerator = (2 * j + 1) * (angular_energy - j * (j + 1))
        coefficients.append(coefficients[-1] * numerator / (2 * (j + 1)))
    return coefficients


def phase_derivative(degree, coefficients, x):
    if degree == 0:
        return arb(1)
    # Multiply numerator and denominator by x^(2*degree) to include the origin.
    x_squared = x**2
    denominator = arb(0)
    for coefficient in coefficients:
        denominator = denominator * x_squared + coefficient
    return x_squared**degree / denominator


def count_radial_levels(degree, small, large):
    coefficients = modulus_coefficients(degree)
    cells = 512
    step = (large - small) / cells
    interior_sum = sum(
        (phase_derivative(degree, coefficients, small + j * step) for j in range(1, cells)),
        arb(0),
    )
    left = step * (interior_sum + phase_derivative(degree, coefficients, small))
    right = step * (interior_sum + phase_derivative(degree, coefficients, large))
    phase_over_pi = left.union(right) / arb.pi()
    count = 0
    while phase_over_pi > count + 1:
        count += 1
    assert count < phase_over_pi < count + 1, (degree, phase_over_pi)
    return count


def certify():
    ctx.prec = 128
    comparisons = (
        ("containing ball", arb(0), arb("7.35"), arb("1.04"), (2, 1, 1, 1, 0, 0, 0, 0)),
        ("contained annulus", arb("1.15"), arb("6.65"), arb("0.94"), (1, 1, 1, 0, 0, 0, 0, 0)),
    )
    for name, inner, outer, k, expected in comparisons:
        stop = len(expected)
        assert stop * (stop + 1) > (k * outer)**2
        counts = tuple(count_radial_levels(j, k * inner, k * outer) for j in range(stop))
        assert counts == expected
        print(f"{name}: {counts}, even={sum(counts[::2])}, odd={sum(counts[1::2])}")


if __name__ == "__main__":
    certify()
