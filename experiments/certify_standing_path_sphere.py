"""Certify the two-channel comparison for ka=1 and kb=27/4."""

from fractions import Fraction
from math import prod

from certify_sphere_path_action import hankel_square_coefficients


def main() -> None:
    left, right = Fraction(1), Fraction(27, 4)
    panels, grid = 128, 10**6
    step = (right - left) / panels
    first_omitted = 13
    polynomials = tuple(map(hankel_square_coefficients, range(first_omitted)))
    sectors = {
        "traveling": range(first_omitted),
        "even": range(0, first_omitted, 2),
        "odd": range(1, first_omitted, 2),
    }

    def rates(x: Fraction) -> tuple[Fraction, ...]:
        powers = tuple(x ** (-2 * j) for j in range(first_omitted))
        return tuple(
            2 / sum(c * powers[j] for j, c in enumerate(poly)) for poly in polynomials
        )

    # Sum the top-coefficient bounds at the largest radius, across all degrees
    # starting at first_omitted. This also bounds either parity tail.
    ell = first_omitted
    top = prod(range(1, 2 * ell, 2)) ** 2
    tail_ratio = 2 * right**2 / (2 * ell + 1) ** 2
    if not tail_ratio < 1:
        raise ArithmeticError("The common tail bound does not converge.")
    tail = 2 * (2 * ell + 1) * right ** (2 * ell) / (top * (1 - tail_ratio))

    low_units = dict.fromkeys(sectors, 0)
    third_action_upper = Fraction(0)
    low_rates = rates(left)
    for j in range(1, panels + 1):
        high_rates = rates(left + j * step)
        for name, degrees in sectors.items():
            numerator = sum((2 * l + 1) * low_rates[l] ** 2 for l in degrees)
            denominator = tail + sum((2 * l + 1) * high_rates[l] for l in degrees)
            # Round down on this panel before summing, to keep denominators small.
            low_units[name] += (grid * numerator / denominator) // 1
        third_action_upper += step * high_rates[3]
        low_rates = high_rates

    action_target = Fraction(71, 10)
    third_target = Fraction(591, 100)
    for name, units in low_units.items():
        if not step * Fraction(units, grid) > action_target > 7:
            raise ArithmeticError(f"The {name} action lower bound failed.")
        print(f"original {name} effective action > {action_target}")
    if not third_action_upper < third_target < 6:
        raise ArithmeticError("The degree-three action upper bound failed.")
    print(f"degree-three action < {third_target}")
    print(f"ka={left}, kb={right}, {panels} exact panels")


if __name__ == "__main__":
    main()
