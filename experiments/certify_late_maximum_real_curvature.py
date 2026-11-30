"""Verify the exact principal-curvature margins for the late-maximum wall."""

from fractions import Fraction

from late_maximum_profile import FREQUENCY_PARAMETER, PROFILE_TERMS
from shared_minimum_example import require


def main():
    terms = [(center, abs(Fraction(weight))) for center, weight in PROFILE_TERMS]
    inverse_squares = sum(weight / center**2 for center, weight in terms)
    inverse_cubes = sum(weight / center**3 for center, weight in terms)
    value_error = Fraction(2, 100_000)
    first_error = Fraction(41, 10_000)
    second_error = Fraction(281, 10_000)
    require(
        inverse_squares < value_error
        and 4 * FREQUENCY_PARAMETER * inverse_cubes < first_error
        and 28 * FREQUENCY_PARAMETER * inverse_cubes < second_error,
        "derivative margin failed",
    )

    slope_error = value_error + first_error
    denominator_error = Fraction(83, 10_000)
    numerator_error = value_error + 2 * first_error + second_error
    require(slope_error * (2 + slope_error) < denominator_error, "slope margin failed")
    require(numerator_error < 1 and denominator_error < 1, "positivity failed")

    lower = Fraction(19, 20)
    upper = Fraction(21, 20)
    require(
        lower**2 * (1 + denominator_error) ** 3 < (1 - numerator_error) ** 2
        and (1 + numerator_error) ** 2 < upper**2 * (1 - denominator_error) ** 3,
        "meridional curvature bounds failed",
    )
    require(
        lower**2 * (1 + value_error) ** 2 * (1 + denominator_error) < 1
        and 1 < upper**2 * (1 - value_error) ** 2 * (1 - denominator_error),
        "azimuthal curvature bounds failed",
    )
    print("Both physical principal curvatures are strictly between 19/20 and 21/20.")


if __name__ == "__main__":
    main()
