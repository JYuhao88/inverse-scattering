"""Certify the odd effective action for ka=1 and kb=11/2 using exact rationals."""

from fractions import Fraction
from math import factorial


def hankel_square_coefficients(degree: int) -> tuple[Fraction, ...]:
    return tuple(
        Fraction(
            factorial(2 * m) * factorial(degree + m),
            4**m * factorial(m) ** 2 * factorial(degree - m),
        )
        for m in range(degree + 1)
    )


def main() -> None:
    left, right = Fraction(1), Fraction(11, 2)
    panels = 256
    step = (right - left) / panels
    degrees = (1, 3, 5)
    weights = tuple(2 * degree + 1 for degree in degrees)
    polynomials = tuple(map(hankel_square_coefficients, degrees))

    def phase_rates(x: Fraction) -> tuple[Fraction, ...]:
        return tuple(
            2 / sum(coefficient * x ** (-2 * m) for m, coefficient in enumerate(poly))
            for poly in polynomials
        )

    effective_upper, odd_operator_lower = Fraction(0), Fraction(0)
    lower_rates = phase_rates(left)
    for panel in range(1, panels + 1):
        upper_rates = phase_rates(left + step * panel)
        numerator = sum(w * upper_rates[i] ** 2 for i, w in enumerate(weights))
        denominator = sum(w * lower_rates[i] for i, w in enumerate(weights))
        effective_upper += step * numerator / denominator
        odd_operator_lower += step * lower_rates[0]
        lower_rates = upper_rates

    effective_target = Fraction(23, 4)
    odd_operator_target = Fraction(77, 10)
    full_operator = 2 * (right - left)
    # Circumference bounds from regular hexagons give 6 < 2*pi < 7.
    if not effective_upper < effective_target < 6:
        raise ArithmeticError("The effective-action upper bound failed.")
    if not 7 < odd_operator_target < odd_operator_lower < full_operator:
        raise ArithmeticError("The operator-action comparison failed.")

    energy_lower = Fraction(3, 14) * odd_operator_target
    mass_upper = Fraction(5, 2)
    initial_norm_squared_upper = Fraction(4, 3) / (1 - Fraction(1, 16))
    linear_target, quadratic_target = 27, 9
    root_allowance = linear_target - 7 * mass_upper / energy_lower
    if not (
        initial_norm_squared_upper < (mass_upper - 1) ** 2
        and root_allowance > 0
        and 4 * 14 * effective_target / energy_lower < root_allowance**2
        and 14 / energy_lower < quadratic_target
    ):
        raise ArithmeticError("The endpoint inequality constants failed.")
    gap_lower = Fraction(1, 110)
    if not linear_target * gap_lower + quadratic_target * gap_lower**2 < (
        6 - effective_target
    ):
        raise ArithmeticError("The endpoint gap bound failed.")

    print(f"ka={left}, kb={right}, {panels} panels, odd degrees {degrees}")
    print(f"odd effective action < {effective_target}")
    print(f"odd operator action > {odd_operator_target}")
    print(f"full operator action = {full_operator}")
    print("Effective action is below 2*pi by more than 1/4.")
    print(f"Normalized endpoint far-field gap > {gap_lower}")


if __name__ == "__main__":
    main()
