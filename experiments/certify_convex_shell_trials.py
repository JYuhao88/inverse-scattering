"""Certify four axisymmetric even Dirichlet trials in a clipped ball."""

from fractions import Fraction as Q
from functools import cache
from math import ceil, comb, floor


def atan_bounds(inverse, terms):
    x = Q(1, inverse)
    partial = sum((-1) ** j * x ** (2 * j + 1) / (2 * j + 1) for j in range(terms))
    following = partial + (-1) ** terms * x ** (2 * terms + 1) / (2 * terms + 1)
    return min(partial, following), max(partial, following)


def pi_bounds():
    """Rational enclosure from Machin's identity and alternating remainders."""
    five_lo, five_hi = atan_bounds(5, 36)
    large_lo, large_hi = atan_bounds(239, 36)
    scale = 10**40
    lo = Q(floor(scale * (16 * five_lo - 4 * large_hi)), scale)
    hi = Q(ceil(scale * (16 * five_hi - 4 * large_lo)), scale)
    return lo, hi


@cache
def radial_moment(m):
    """Coefficient of 1 or pi in the integral of t^m sqrt(1-t^2)."""
    if m == 0:
        return Q(1, 4)
    if m == 1:
        return Q(1, 3)
    return Q(m - 1, m + 2) * radial_moment(m - 2)


@cache
def half_disk_moment(m, n):
    """Return coefficients (constant, pi) for the half-disk moment."""
    if n % 2:
        return Q(0), Q(0)
    j = n // 2
    coeff = Q(2, 2 * j + 1) * sum(
        (-1) ** a * comb(j, a) * radial_moment(m + 2 * a) for a in range(j + 1)
    )
    return (coeff, Q(0)) if m % 2 else (Q(0), coeff)


def derivative(poly, coordinate):
    result = {}
    for exponent, coefficient in poly.items():
        power = exponent[coordinate]
        if power:
            index = list(exponent)
            index[coordinate] -= 1
            result[tuple(index)] = coefficient * power
    return result


def weighted_pair(left, right, shift):
    """Integral of (t+shift) * left * right over the unit half-disk."""
    constant = Q(0)
    pi_coeff = Q(0)
    for (i, j), a in left.items():
        for (m, n), b in right.items():
            r, p = half_disk_moment(i + m + 1, j + n)
            sr, sp = half_disk_moment(i + m, j + n)
            constant += a * b * (r + shift * sr)
            pi_coeff += a * b * (p + shift * sp)
    return constant, pi_coeff


def lower_form(radius, cylinder, ceiling, degree):
    """Rational lower matrix for ceiling times mass minus Dirichlet energy."""
    width = radius - cylinder
    height_sq = radius * width
    shift = cylinder / width
    trials = [
        {(i + 1, j): 1, (i + 3, j): -1, (i + 1, j + 2): -1}
        for i in range(degree + 1)
        for j in range(0, degree - i + 1, 2)
    ]
    partial_t = [derivative(trial, 0) for trial in trials]
    partial_v = [derivative(trial, 1) for trial in trials]
    size = len(trials)
    constants = [[Q(0)] * size for _ in trials]
    pi_coeffs = [[Q(0)] * size for _ in trials]
    for i in range(size):
        for j in range(i + 1):
            mass = weighted_pair(trials[i], trials[j], shift)
            stiff_t = weighted_pair(partial_t[i], partial_t[j], shift)
            stiff_v = weighted_pair(partial_v[i], partial_v[j], shift)
            constant, pi_coeff = (
                ceiling * m - kt / width**2 - kv / height_sq
                for m, kt, kv in zip(mass, stiff_t, stiff_v)
            )
            constants[i][j] = constants[j][i] = constant
            pi_coeffs[i][j] = pi_coeffs[j][i] = pi_coeff

    pi_lo, pi_hi = pi_bounds()
    midpoint = (pi_lo + pi_hi) / 2
    entry_error = (pi_hi - pi_lo) / 2 * max(abs(x) for row in pi_coeffs for x in row)
    # |a^T error a| <= entry_error * (sum |a_i|)^2 <= size * entry_error * ||a||^2.
    return [
        [
            constant + midpoint * pi_coeff - (size * entry_error if i == j else 0)
            for j, (constant, pi_coeff) in enumerate(zip(constants[i], pi_coeffs[i]))
        ]
        for i in range(size)
    ]


def pivot_signs(matrix):
    """Exact rational symmetric elimination by congruence."""
    signs = []
    for k in range(len(matrix)):
        pivot = matrix[k][k]
        if pivot == 0:
            raise ArithmeticError("Encountered a zero pivot in exact elimination")
        signs.append("+" if pivot > 0 else "-")
        for i in range(k + 1, len(matrix)):
            coefficient = matrix[i][k] / pivot
            for j in range(k + 1, i + 1):
                matrix[i][j] -= coefficient * matrix[j][k]
    return "".join(signs)


def certify():
    assert half_disk_moment(0, 0) == (0, Q(1, 2))
    assert half_disk_moment(1, 0) == (Q(2, 3), 0)
    assert half_disk_moment(0, 2) == (0, Q(1, 8))
    x = Q(909, 100)
    pi_lo, pi_hi = pi_bounds()
    delta_lo = 3 * pi_lo - x
    if not (
        5 * pi_hi / 2 < x < 3 * pi_lo
        and delta_lo + delta_lo**3 / 3 > 3 * x / (x**2 - 3)
    ):
        raise ArithmeticError(
            "Could not certify the lower bound on the second j_2 zero"
        )
    radius = Q(97, 100)
    degree = 8
    for cylinder, ceiling in ((Q(1, 50), Q(81)), (Q(3, 100), Q(413, 5))):
        matrix = lower_form(radius, cylinder, ceiling, degree)
        signs = pivot_signs(matrix)
        positive_count = signs.count("+")
        if positive_count < 4 or not ceiling < x**2:
            raise ArithmeticError(f"Trial count or ceiling failed for c={cylinder}")
        print(
            f"b={radius}, c={cylinder}, ceiling={ceiling}: {signs} ({positive_count} positive)"
        )


if __name__ == "__main__":
    certify()
