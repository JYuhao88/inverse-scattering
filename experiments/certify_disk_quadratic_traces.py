"""Certify the six physical quadratic disk moments on the annulus crossing box.

Run with Python and python-flint. Use the unit disk, unit standing incident
waves, and normalized angular measure d(alpha)/(2*pi).
"""

from flint import arb, arb_mat, ctx

from certify_annulus_double_crossing import K_HIGH, K_LOW


DEGREE = 46
PROBES = (0, 2, 4, 6, 10, 36)


def symmetric_ball(radius):
    return (-radius).union(radius)


def bessel_ranges(order, bessel, interval, midpoint, half_width):
    """Enclose Bessel values by the midpoint plus a derivative bound."""
    center = bessel(midpoint, order)
    if order == 0:
        derivative_bound = abs(bessel(interval, 1))
    else:
        derivative_bound = (
            abs(bessel(interval, order - 1)) + abs(bessel(interval, order + 1))
        ) / 2
    return center + symmetric_ball(half_width * derivative_bound)


def standing_coefficients(degree, interval, midpoint, half_width):
    """Return (Re, Im) for the even cosine and odd sine coefficients."""
    pi = arb.pi()
    values = []
    y_values = []
    for order in range(degree + 1):
        j = bessel_ranges(order, arb.bessel_j, interval, midpoint, half_width)
        y = bessel_ranges(order, arb.bessel_y, interval, midpoint, half_width)
        denominator = j**2 + y**2
        assert denominator > 0, (order, denominator)
        scale = arb(2 if order == 0 else 4) / pi
        values.append((-scale * y / denominator, -scale * j / denominator))
        y_values.append(y)
    return values, y_values


def coefficient_tail(k_high, y_values):
    """Bound the sum of absolute outgoing coefficients beyond DEGREE."""
    order = len(y_values) - 1
    prev, last = -y_values[-2], -y_values[-1]
    assert last > prev and prev > 0
    min_ratio = 2 * order / k_high - 1
    assert min_ratio > 1
    return 4 / (arb.pi() * last * (min_ratio - 1))


def cosine_overlap_units(probe, order):
    """Twice the mean of cos(probe*alpha) times cos(order*alpha)."""
    if probe != order:
        return 0
    return 2 if probe == 0 else 1


def truncated_product_moments(coefficients):
    """Use exact trigonometric orthogonality for the truncated products."""
    rows = [[arb(0) for _ in range(6)] for _ in PROBES]
    sqrt_two = arb(2).sqrt()
    for parity in (0, 1):
        sign = 1 - 2 * parity
        orders = range(parity, len(coefficients), 2)
        first_column = 3 * parity
        for n in orders:
            x_n, y_n = coefficients[n]
            for m in orders:
                x_m, y_m = coefficients[m]
                for probe, row in zip(PROBES, rows):
                    units = cosine_overlap_units(probe, abs(n - m))
                    units += sign * cosine_overlap_units(probe, n + m)
                    if units == 0:
                        continue
                    weight = arb(units) / 4
                    row[first_column] += weight * x_n * x_m
                    row[first_column + 1] += weight * sqrt_two * x_n * y_m
                    row[first_column + 2] += weight * y_n * y_m
    return rows


def certify():
    ctx.dps = 80
    k_low, k_high = arb(K_LOW), arb(K_HIGH)
    k_box = k_low.union(k_high)
    midpoint, half_width = (k_low + k_high) / 2, (k_high - k_low) / 2

    coefficients, y_values = standing_coefficients(DEGREE, k_box, midpoint, half_width)
    tail = coefficient_tail(k_high, y_values)
    coefficient_norms_sq = [x**2 + y**2 for x, y in coefficients]
    pointwise_bound = sum((value.sqrt() for value in coefficient_norms_sq), arb(0))
    moment_error = arb(2).sqrt() * tail * (2 * pointwise_bound + tail)
    error_ball = symmetric_ball(moment_error)
    moments = arb_mat([
        [entry + error_ball for entry in row]
        for row in truncated_product_moments(coefficients)
    ])

    determinant = moments.det()
    assert abs(determinant) > 0, determinant
    inverse_frobenius = sum((entry**2 for entry in moments.inv().entries()), arb(0)).sqrt()
    sigma_lower = 1 / inverse_frobenius
    joint_truncated_sq = coefficient_norms_sq[0] + sum(coefficient_norms_sq[1:], arb(0)) / 2
    joint_norm_upper = joint_truncated_sq.sqrt() + tail
    distance_lower = sigma_lower / (2 * arb(6).sqrt() * joint_norm_upper)

    assert tail < arb("1.1e-14")
    assert sigma_lower > arb("2.14")
    assert joint_norm_upper < arb("17.43")
    assert distance_lower > arb("0.025")
    print(f"coefficient tail upper bound: {tail.str(10)}")
    print(f"entrywise moment error bound: {moment_error.str(10)}")
    print(f"full determinant enclosure: {determinant.str(12)}")
    print(f"singular-value lower bound: {sigma_lower.str(12)}")
    print(f"joint normalized trace norm upper bound: {joint_norm_upper.str(12)}")
    print(f"normalized distance lower bound: {distance_lower.str(12)}")


if __name__ == "__main__":
    certify()
