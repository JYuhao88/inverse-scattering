"""Certify a double radial crossing of the planar Dirichlet annulus.

Run with Python and python-flint. Decimal inputs are exact rationals enclosed
by Arb. No unverified numerical root finder is used.
"""

from flint import arb, ctx

T_LEFT = "0.62824197052014"
T_RIGHT = "0.62824197052015"
K_LOW = "16.9362515295228"
K_HIGH = "16.9362515295242"
K_MID_LEFT = "16.93625152952335"
K_MID_RIGHT = "16.93625152952360"


def determinant(order, inner_radius, wavenumber):
    """Dirichlet determinant for the radii inner_radius and 1."""
    inner_argument = wavenumber * inner_radius
    return inner_argument.bessel_j(order) * wavenumber.bessel_y(
        order
    ) - inner_argument.bessel_y(order) * wavenumber.bessel_j(order)


def check_endpoint(radius_text, middle_text, expected_middle_sign):
    """Check that each named radial eigenvalue crosses at this endpoint."""
    radius = arb(radius_text)
    wavenumbers = (K_LOW, middle_text, K_HIGH)
    for order, signs in (
        (1, (-1, expected_middle_sign, 1)),
        (12, (1, expected_middle_sign, -1)),
    ):
        for k_text, sign in zip(wavenumbers, signs):
            value = determinant(order, radius, arb(k_text))
            assert value * sign > 0, (order, radius_text, k_text, value)
            print(f"t={radius_text}, k={k_text}, n={order:2}: {value.str(16)}")


def check_radial_indices():
    """Bracket both covered modes away from every other radial index."""
    t_left, t_right = arb(T_LEFT), arb(T_RIGHT)
    k_low, k_high = arb(K_LOW), arb(K_HIGH)
    pi = arb.pi()
    a_one = arb(3) / 4
    a_twelve = arb(575) / 4
    assert arb(1) / 2 < t_left < t_right < arb(3) / 4

    # For -f'' + (n^2-1/4)/r^2 on (t,1), bound the potential by constants.
    one_first_upper = (pi / (1 - t_right)) ** 2 + a_one / t_left**2
    twelve_second_lower = (2 * pi / (1 - t_left)) ** 2 + a_twelve
    # n=0 has the smallest potential and hence the smallest third eigenvalue.
    all_third_lower = (3 * pi / (1 - t_left)) ** 2 - 1 / (4 * t_left**2)
    assert one_first_upper < k_low**2
    assert k_high**2 < twelve_second_lower
    assert k_high**2 < all_third_lower
    print("Uniform eigenvalue bounds on the entire t interval:")
    print(f"  n=1, radial index 1 upper: {one_first_upper.str(16)}")
    print(f"  n=12, radial index 2 lower: {twelve_second_lower.str(16)}")
    print(f"  all n, radial index 3 lower: {all_third_lower.str(16)}")


def check_physical_trace_probes():
    """Certify both disk moment matrices throughout the crossing-frequency box."""
    k_low, k_high = arb(K_LOW), arb(K_HIGH)
    k = k_low.union(k_high)
    for orders in ((2, 4), (3, 5)):
        rows = []
        for order in orders:
            j, y = k.bessel_j(order), k.bessel_y(order)
            denominator = j**2 + y**2
            assert denominator > 0
            # Disk normal trace -4i/(π H_n); each raw trigonometric test has norm² π.
            rows.append((-4 * y / denominator, -4 * j / denominator))
        (a, b), (c, d) = rows
        determinant = a * d - b * c
        frobenius_norm = (a**2 + b**2 + c**2 + d**2).sqrt()
        lower_bound = abs(determinant) / frobenius_norm
        assert lower_bound > 5, (orders, lower_bound)
        print(
            f"  physical moments {orders}: |det|/Frobenius = {lower_bound.str(10)} > 5"
        )


def check_leading_shape_coefficient():
    """Enclose -(3/8) integral r^3 y(r)^2 for the entire crossing box."""
    t = arb(T_LEFT).union(arb(T_RIGHT))
    k = arb(K_LOW).union(arb(K_HIGH))
    r_lower = arb(31) / 50
    assert r_lower < t < 1 and 16 < k < 17

    # y(1)=0, y'(1)=1 by the Bessel Wronskian. For
    # E=y'^2+(k^2-r^-2)y^2, (r^2 E)'=2 r k^2 y^2 >= 0.
    # Hence |y'|<2 and |y|<1/8. The radial ODE bounds |y''| by 42.
    assert 1 / r_lower < 2 and (16 * r_lower) ** 2 - 1 > 64
    assert 2 / r_lower + arb(17) ** 2 / 8 < 42
    # f''=6r y^2+12r^2 y y'+2r^3(y'^2+y y'') for f=r^3 y^2.
    assert arb(6) / 64 + arb(12) / 4 + 2 * (4 + arb(42) / 8) < 25

    outer_j, outer_y = k.bessel_j(1), k.bessel_y(1)
    normalization = -arb.pi() / 2

    def integrand(radius):
        argument = k * radius
        y = normalization * (
            argument.bessel_j(1) * outer_y - argument.bessel_y(1) * outer_j
        )
        return radius**3 * (y * y)

    panels = 512
    step = (1 - t) / panels
    trapezoid = step * (
        (integrand(t) + integrand(arb(1))) / 2
        + sum(integrand(t + j * step) for j in range(1, panels))
    )
    error = 25 * (1 - t) ** 3 / (12 * panels**2)
    integral = trapezoid + (-error).union(error)
    coefficient = -(arb(3) / 8) * integral
    coefficient_left, coefficient_right = arb("-0.0001642"), arb("-0.0001638")
    assert coefficient_left < coefficient < coefficient_right, coefficient
    print(f"  leading p2 coefficient enclosure: {coefficient.str(12)}")
    print("  certified -0.0001642 < lim p2(epsilon)/epsilon^4 < -0.0001638")


def main():
    ctx.dps = 80
    check_radial_indices()
    check_endpoint(T_LEFT, K_MID_LEFT, 1)
    check_endpoint(T_RIGHT, K_MID_RIGHT, -1)
    check_physical_trace_probes()
    check_leading_shape_coefficient()
    print(f"Certified crossing: {T_LEFT} < t* < {T_RIGHT}")
    print(f"                    {K_LOW} < k* < {K_HIGH}")


if __name__ == "__main__":
    main()
