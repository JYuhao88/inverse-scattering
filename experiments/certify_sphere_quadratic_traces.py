"""Enclose six quadratic moments of the physical Neumann traces on a ball.

Run with Python and python-flint. The central wavenumber times the radius is 17.
The traces are multiplied by the radius and the wall measure is normalized.
"""

from math import prod

from flint import acb, arb, arb_mat, ctx


def legendre_values(x, degree):
    values = [arb(1), x]
    for ell in range(1, degree):
        values.append(((2 * ell + 1) * x * values[-1] - ell * values[-2]) / (ell + 1))
    return values


def standing_coefficients(b, degree):
    """Outgoing Hankel recurrence and the radial Wronskian."""
    imaginary = acb(0, 1)
    phase = (imaginary * b).exp()
    hankel = [-imaginary * phase / b, -phase * (1 + imaginary / b) / b]
    for ell in range(1, degree):
        hankel.append((2 * ell + 1) * hankel[-1] / b - hankel[-2])
    return [
        -imaginary * (-1) ** (ell // 2) * (2 * ell + 1) / (b * h)
        for ell, h in enumerate(hankel)
    ]


def trace_tail(b, degree):
    """Bound the sum of absolute coefficients of both parities beyond degree."""
    ell = degree + 1
    majorant = (2 * ell + 1) * b**ell / prod(range(1, 2 * ell, 2))
    ratio = b * (2 * ell + 3) / (2 * ell + 1) ** 2
    assert ratio < 1
    return majorant / (1 - ratio)


def certify():
    ctx.prec = 320
    degree = 92
    b = arb(17)
    n_nodes = 112
    probe_degrees = (0, 2, 4, 6, 12, 36)
    assert 2 * n_nodes - 1 >= 2 * degree + max(probe_degrees)
    coefficients = standing_coefficients(b, degree)
    rows = [[arb(0) for _ in range(6)] for _ in range(6)]

    # Integrate the polynomial truncation exactly with positive Gauss weights.
    # The normalized wall measure for axial profiles is d(mu)/2 on [-1, 1].
    for node in range(n_nodes):
        mu, weight = arb.legendre_p_root(n_nodes, node, weight=True)
        values = legendre_values(mu, degree)
        even, odd = (
            sum((coefficients[j] * values[j] for j in range(parity, degree + 1, 2)), acb(0))
            for parity in (0, 1)
        )
        products = [
            v for z in (even, odd)
            for v in (z.real**2, arb(2).sqrt() * z.real * z.imag, z.imag**2)
        ]
        for index, row in enumerate(rows):
            factor = weight * values[probe_degrees[index]] / 2
            for j, product in enumerate(products):
                row[j] += factor * product

    tail = trace_tail(b, degree)
    truncated_bound = sum(map(abs, coefficients), arb(0))
    error = arb(2).sqrt() * tail * (2 * truncated_bound + tail)
    error_ball = (-error).union(error)
    moments = arb_mat([[x + error_ball for x in row] for row in rows])
    determinant = moments.det()
    assert 99589 < determinant < 99590
    inverse_frobenius = sum((x**2 for x in moments.inv().entries()), arb(0)).sqrt()
    sigma_lower = 1 / inverse_frobenius
    # Legendre orthogonality gives the joint squared norm of the truncation.
    truncated_norm_sq = sum(
        (abs(c)**2 / (2 * ell + 1) for ell, c in enumerate(coefficients)), arb(0)
    )
    physical_norm_upper = truncated_norm_sq.sqrt() + tail
    distance_lower = sigma_lower / (2 * arb(6).sqrt() * physical_norm_upper)
    print(f"uniform coefficient tail estimate at ka=17: {tail.str(8)}")
    print(f"upper bound for physical trace norm: {physical_norm_upper.str(10)}")
    print(f"determinant: {determinant.str(12)}")
    print(f"lower bound for smallest singular value: {sigma_lower.str(12)}")
    print(f"lower bound for joint trace distance: {distance_lower.str(12)}")
    assert sigma_lower > arb("0.7066") and distance_lower > arb("0.0097")

    # On the band the spherical Hankel sum of squares bounds the derivative
    # of each coefficient by (1+ell/b_low) times its modulus at b_high.
    half_width = arb(1) / 5000
    b_low, b_high = b - half_width, b + half_width
    upper_coeff = standing_coefficients(b_high, degree)
    derivative_sq = sum(
        ((abs(c) * (1 + ell / b_low))**2 / (2 * ell + 1)
         for ell, c in enumerate(upper_coeff)), arb(0)
    )
    # Compare just the polynomial truncations and add both absolute tails.
    change = half_width * derivative_sq.sqrt() + tail + trace_tail(b_high, degree)
    band_norm = physical_norm_upper + change
    band_sigma = sigma_lower - arb(6).sqrt() * (band_norm + physical_norm_upper) * change
    band_distance = band_sigma / (2 * arb(6).sqrt() * band_norm)
    print(f"band lower bound for smallest singular value: {band_sigma.str(12)}")
    print(f"band lower bound for joint trace distance: {band_distance.str(12)}")
    assert band_sigma > arb("0.3538") and band_distance > arb("0.00486")


if __name__ == "__main__":
    certify()
