"""Arb enclosures for the separated radial equation of the (3,2,1) ellipsoid.

The segment transfer and the two regular initializations are rigorous. An
outgoing logarithmic derivative additionally needs a supplied certified ball
for the transformed slope at the selected positive imaginary height.

Run the rational-parameter smoke test with Python and python-flint:
    python experiments/certify_triaxial_radial_transfer.py
"""

import argparse
import math

from flint import acb, arb, ctx


def radial_denominator(z):
    return (z * z + 8) * (z * z + 3)


def radial_denominator_derivative(z):
    return 2 * z * (2 * z * z + 11)


def _inflate(value, radius):
    error = arb(0, radius.upper())
    return value + acb(error, error)


def _taylor_polynomials(z, k, tau, eta):
    z2 = z * z
    # D v'' + (D'/2) v' + P v = 0, expanded about z.
    d = [
        radial_denominator(z),
        radial_denominator_derivative(z),
        6 * z2 + 11,
        4 * z,
        acb(1),
    ]
    b = [(j + 1) * d[j + 1] / 2 for j in range(4)]
    p = [
        k * k * z2 * z2 - 4 * tau * z2 + 4 * eta,
        4 * k * k * z2 * z - 8 * tau * z,
        6 * k * k * z2 - 4 * tau,
        4 * k * k * z,
        acb(k * k),
    ]
    return d, b, p


def _coefficient_norm_bound(z, radius, d, b, p):
    # Bound |D| below by the distance product to its four complex zeros.
    den = arb(1)
    for square in (3, 8):
        pole = acb(0, arb(square).sqrt())
        for sign in (-1, 1):
            gap = abs(z - sign * pole) - radius
            if not gap > 0:
                raise ValueError("Taylor disk meets a radial pole; reduce the step")
            den *= gap.lower()

    # The polynomial lower bound can improve the pole-distance bound on real steps.
    by_series = abs(d[0]) - sum(abs(d[j]) * radius**j for j in range(1, 5))
    if by_series.lower() > den.lower():
        den = by_series.lower()
    numerator = sum(abs(coef) * radius**j for j, coef in enumerate(b))
    numerator += sum(abs(coef) * radius**j for j, coef in enumerate(p))
    bound = (numerator / den).upper()
    return bound if bound > 1 else arb(1)


def _column(d, b, p, step, first, second, order, tail):
    coefficients = [acb(first), acb(second)]
    for n in range(order):
        terms = sum(
            d[j] * (n - j + 2) * (n - j + 1) * coefficients[n - j + 2]
            for j in range(1, min(4, n) + 1)
        )
        terms += sum(
            b[j] * (n - j + 1) * coefficients[n - j + 1] for j in range(min(3, n) + 1)
        )
        terms += sum(p[j] * coefficients[n - j] for j in range(min(4, n) + 1))
        coefficients.append(-terms / (d[0] * (n + 2) * (n + 1)))

    value = acb(0)
    derivative = acb(0)
    for n in range(order, -1, -1):
        value = value * step + coefficients[n]
        derivative = derivative * step + (n + 1) * coefficients[n + 1]
    return _inflate(value, tail), _inflate(derivative, tail)


def _local_transfer(z, step, k, tau, eta, order):
    d, b, p = _taylor_polynomials(z, k, tau, eta)
    step_bound = abs(step).upper()
    radius = 3 * step_bound
    norm = _coefficient_norm_bound(z, radius, d, b, p)
    # On the Taylor disk the maximum norm of either state column is at
    # most exp(radius*norm). Apply Cauchy to both v and v'.
    tail = (radius * norm).exp() / (2 * arb(3) ** order)
    a, c = _column(d, b, p, step, 1, 0, order, tail)
    b_entry, d_entry = _column(d, b, p, step, 0, 1, order, tail)
    return (a, b_entry), (c, d_entry)


def _matmul(left, right):
    return tuple(
        tuple(sum(left[i][j] * right[j][k] for j in range(2)) for k in range(2))
        for i in range(2)
    )


def _steps(start, finish, step_size):
    span = finish - start
    if span.is_zero():
        return
    count = max(1, math.ceil(float((abs(span) / step_size).upper())))
    step = span / count
    for index in range(count):
        yield start + index * step, step


def radial_transfer(tau, eta, start, finish, *, k=5, order=64, step_size="1/10"):
    """Enclose the map (v,v') at start to (v,v') at finish along a straight line.

    Parameters may be Arb intervals. Complex endpoints may be supplied as acb
    numbers. The step size is a partition hint; the rigorous Taylor radius and
    remainder are calculated from the actual Arb step in every subinterval.
    Raises ValueError if the chosen Taylor disks cannot avoid the radial poles.
    """
    k, tau, eta = arb(k), arb(tau), arb(eta)
    start, finish = acb(start), acb(finish)
    step_size = arb(step_size)
    if order < 1 or not step_size > 0:
        raise ValueError("order and step_size must be positive")
    transfer = ((acb(1), acb(0)), (acb(0), acb(1)))
    for z, step in _steps(start, finish, step_size):
        local = _local_transfer(z, step, k, tau, eta, order)
        transfer = _matmul(local, transfer)
    return transfer


def real_radial_branches(tau, eta, radius, **options):
    """Return (S,S'), (R_even,R_even'), (R_odd,R_odd') at a real core radius.

    S starts at the physical wall r=1 with (0,1). Regular branches start at
    r=0 with (1,0) and (0,1), respectively. Real parts discard only rigorously
    bounded imaginary roundoff from a real path.
    """
    radius = arb(radius)
    wall = radial_transfer(tau, eta, 1, acb(radius), **options)
    core = radial_transfer(tau, eta, 0, acb(radius), **options)
    return (
        (wall[0][1].real, wall[1][1].real),
        (core[0][0].real, core[1][0].real),
        (core[0][1].real, core[1][1].real),
    )


def _mobius_slope(transfer, start, finish, slope, error):
    (a, b), (c, d) = transfer
    value = a + b * slope
    center_lower = abs(value).lower()
    nearby_lower = (center_lower - abs(b).upper() * error).lower()
    if not nearby_lower > 0:
        raise ValueError("outgoing slope enclosure cannot exclude a zero denominator")
    wronskian = (
        abs(radial_denominator(start)) / abs(radial_denominator(finish))
    ).sqrt()
    return (c + d * slope) / value, error * wronskian / (center_lower * nearby_lower)


def _center_and_radius(value):
    center = acb(value.real.mid(), value.imag.mid())
    radius = (value.real.rad() ** 2 + value.imag.rad() ** 2).sqrt().upper()
    return center, radius


def outgoing_log_derivative(
    tau,
    eta,
    start,
    p_center,
    p_error,
    *,
    finish=1,
    k=5,
    order=64,
    step_size="1/10",
    method="stepwise",
):
    """Enclose the ending v'/v from a certified transformed-slope disk.

    At start, the transformed slope is
        p = v'/v - i*k + D'(start)/(4*D(start)).
    The caller supplies |p-p_center| <= p_error. The two fundamental columns
    are enclosed separately, and the slope-disk error is propagated by the
    exact Möbius difference and the modulus of the conserved Wronskian.
    The stepwise method recenters the disk after each short transfer. Use the
    matrix method if an intermediate zero prevents log-slope propagation.
    """
    start, finish = acb(start), acb(finish)
    k, tau, eta = arb(k), arb(tau), arb(eta)
    step_size, p_error = arb(step_size), arb(p_error)
    if order < 1 or not step_size > 0 or not p_error >= 0:
        raise ValueError("invalid step, order, or initial slope radius")
    d_start = radial_denominator(start)
    slope = acb(0, k) - radial_denominator_derivative(start) / (4 * d_start)
    slope += acb(p_center)
    if method == "matrix":
        transfer = radial_transfer(
            tau, eta, start, finish, k=k, order=order, step_size=step_size
        )
        value, error = _mobius_slope(transfer, start, finish, slope, p_error)
        return _inflate(value, error)
    if method != "stepwise":
        raise ValueError("method must be stepwise or matrix")

    center, roundoff = _center_and_radius(slope)
    error = p_error + roundoff
    for z, step in _steps(start, finish, step_size):
        transfer = _local_transfer(z, step, k, tau, eta, order)
        value, error = _mobius_slope(transfer, z, z + step, center, error)
        center, roundoff = _center_and_radius(value)
        error += roundoff
    return _inflate(center, error)


def physical_outgoing_log_derivative(tau, eta, *, height=12, **options):
    """Enclose the actual k=5 outgoing wall slope for a retained exact mode.

    The certified angular input boxes enclose an exact joint eigenpair with
    -275/4 <= tau <= 25 and -750 <= eta <= 150. The terminal unit disk is valid
    for every such exact mode by notes/triaxial-outgoing-terminal.md. An input
    box slightly exceeding the theoretical range is safely intersected with
    that range, without requiring the initialization bound for extraneous
    parameter values in the original interval.
    """
    height = arb(height)
    if not height >= 8:
        raise ValueError("certified outgoing starting height must be at least 8")
    tau_range = arb("-175/8", "375/8")
    eta_range = arb(-300, 450)
    tau, eta = arb(tau), arb(eta)
    if not tau.overlaps(tau_range) or not eta.overlaps(eta_range):
        raise ValueError("angular box misses the physical terminal range")
    return outgoing_log_derivative(
        tau.intersection(tau_range),
        eta.intersection(eta_range),
        acb(1, height),
        0,
        1,
        k=5,
        **options,
    )


def _smoke_test():
    tau, eta = arb("7/4"), arb("-4/3")
    core = arb("9/25")
    forward = radial_transfer(tau, eta, 0, acb(core))
    reverse = radial_transfer(tau, eta, acb(core), 0)
    identity = _matmul(reverse, forward)
    assert all(identity[i][j].contains(int(i == j)) for i in range(2) for j in range(2))
    (a, b), (c, d) = forward
    expected = (radial_denominator(acb(0)) / radial_denominator(acb(core))).sqrt()
    assert (a * d - b * c).overlaps(expected)
    shell, even, odd = real_radial_branches(tau, eta, core)
    assert shell[0] < 0 and shell[1] > 0
    assert even[0] > 0 and odd[0] > 0
    # This is a test slope disk, not a claim about the outgoing solution.
    slope = outgoing_log_derivative(tau, eta, acb(1, 8), 0, arb("1/100"))
    assert slope.real.rad() < arb("1/1000000")
    assert slope.imag.rad() < arb("1/1000000")
    high = outgoing_log_derivative(
        arb(50, "1e-18"), arb(-100, "1e-18"), acb(1, 12), 0, 1, finish=acb(1, 8)
    )
    assert high.real.rad() < arb("1/1000000")
    assert high.imag.rad() < arb("1/1000000")
    print("rational-parameter real branches:", shell, even, odd)
    print("wall log derivative from supplied test disk:", slope)
    print("height-12 to height-8 with input slope radius one:", high)
    physical = physical_outgoing_log_derivative(
        arb("[-63.3056630359 +/- 4.95e-11]"),
        arb("[123.4074788182 +/- 8.85e-11]"),
    )
    assert physical.real.rad() < arb("1/1000000")
    assert physical.imag.rad() < arb("1/1000000")
    print("example physical-parameter outgoing wall derivative:", physical)
    print("transfer inverse and Wronskian checks passed")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--precision", type=int, default=192, help="Arb precision in bits"
    )
    args = parser.parse_args()
    ctx.prec = args.precision
    _smoke_test()
