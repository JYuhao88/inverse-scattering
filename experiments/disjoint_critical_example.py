"""Verify the exact nested example with disjoint positive critical abscissas."""

from sympy import ZZ, Poly, Rational, gcd, resultant, symbols

PROFILE_FACTOR = 10_000
BUMP_CENTER = 100
DIP_CENTER = 2_500
BUMP_STRENGTH = Rational(1, 10)
DIP_STRENGTH = Rational(4, 5)
DILATION = 2


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def profile_polynomials(t):
    d1 = 1 + (PROFILE_FACTOR * t - BUMP_CENTER) ** 2
    d2 = 1 + (PROFILE_FACTOR * t - DIP_CENTER) ** 2
    denominator = 10 * d1 * d2
    numerator = denominator + 10 * BUMP_STRENGTH * d2 - 10 * DIP_STRENGTH * d1
    return numerator, denominator


def certify_geometry(t, profile):
    """Check the rational bounds used for nesting and for both initial folds."""
    global_profile_lower = 1 - DIP_STRENGTH
    require(global_profile_lower > 0, "profile positivity bound failed")

    # At t = -z², the derivative of the positive bump is nonnegative.
    # The other derivative is bounded below using |10000t-2500| >= 2500.
    physical_derivative_lower = -2 * PROFILE_FACTOR * DIP_STRENGTH / DIP_CENTER**3
    require(
        global_profile_lower + 2 * physical_derivative_lower > 0,
        "real radius monotonicity bound failed",
    )

    early_h = Rational(3, 20)
    gap = DIP_CENTER - PROFILE_FACTOR * early_h**2
    require(gap > 0, "early interval touches the dip center")
    early_x_lower = 1 - DIP_STRENGTH / (1 + gap**2) - early_h
    require(early_x_lower > Rational(4, 5), "early x lower bound failed")

    dip_h = Rational(1, 2)
    j_at_dip = profile.subs(t, dip_h**2)
    y_margin = Rational(3, 4) - dip_h
    require(
        j_at_dip > 0 and (1 + dip_h**2) * j_at_dip**2 < y_margin**2,
        "ordinate at the dip is not below 3/4",
    )

    turn_t = Rational(BUMP_CENTER - 1, PROFILE_FACTOR)
    require(0 < turn_t < early_h**2, "test point is outside the early interval")
    derivative_factor = (profile + 2 * (1 + t) * profile.diff(t)).subs(t, turn_t)
    require(
        derivative_factor > 0 and turn_t * derivative_factor**2 > 1 + turn_t,
        "test point does not have F' > 1",
    )
    print("Geometry verified: strict radial nesting, early x > 4/5, and m_inner < 3/4.")


def certify_critical_values(t, numerator, denominator):
    """Eliminate h from P(h,v)=P_h(h,v)=0 and compare with the dilated values."""
    h, v = symbols("h v")
    num_h = numerator.subs(t, h**2)
    den_h = denominator.subs(t, h**2)
    equation = Poly((v + h) ** 2 * den_h**2 - (1 + h**2) * num_h**2, h)
    require(equation.degree() == 17, "unexpected degree in h")
    content, _ = equation.primitive()
    require(content == 1, "unexpected parameter content in P")

    eliminant = Poly(
        resultant(equation.as_expr(), equation.diff().as_expr(), h), v, domain=ZZ
    ).primitive()[1]
    degree = eliminant.degree()
    require(degree == 49, "unexpected resultant degree")
    dilated = Poly(
        DILATION**degree * eliminant.as_expr().subs(v, v / DILATION), v, domain=ZZ
    )
    common = gcd(eliminant, dilated).primitive()[1]
    require(common.as_expr() == v, "unexpected common nonzero critical candidate")
    print(
        f"deg_h P = {equation.degree()}, deg_v R = {degree}, "
        f"primitive gcd(R(v), 2^{degree} R(v/2)) = {common.as_expr()}."
    )


def main():
    t = symbols("t")
    numerator, denominator = profile_polynomials(t)
    certify_geometry(t, numerator / denominator)
    certify_critical_values(t, numerator, denominator)


if __name__ == "__main__":
    main()
