"""Rational interval certificate for the two real phases of the k=6 unit ball."""

from fractions import Fraction
from math import factorial
from typing import NamedTuple


class Interval(NamedTuple):
    lower: Fraction
    upper: Fraction

    @classmethod
    def point(cls, value):
        return cls(Fraction(value), Fraction(value))

    def __add__(self, other):
        return Interval(self.lower + other.lower, self.upper + other.upper)

    def __neg__(self):
        return Interval(-self.upper, -self.lower)

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        products = [x * y for x in self for y in other]
        return Interval(min(products), max(products))

    def __truediv__(self, other):
        if other.lower <= 0 <= other.upper:
            raise ValueError("denominator interval contains zero")
        return self * Interval(1 / other.upper, 1 / other.lower)


def taylor_interval(x, parity):
    value = sum(
        (-1) ** ((degree - parity) // 2) * x**degree / factorial(degree)
        for degree in range(parity, 61, 2)
    )
    error = x**61 / factorial(61)
    return Interval(value - error, value + error)


def spherical_functions(x, degree):
    sine, cosine = taylor_interval(x, 1), taylor_interval(x, 0)
    argument = Interval.point(x)
    j = [sine / argument, sine / (argument * argument) - cosine / argument]
    y = [-cosine / argument, -cosine / (argument * argument) - sine / argument]
    for order in range(1, degree):
        ratio = Interval.point((2 * order + 1) / x)
        j.append(ratio * j[order] - j[order - 1])
        y.append(ratio * y[order] - y[order - 1])
    return j, y


def main():
    degree = 6
    jt, yt = spherical_functions(Fraction(22, 5), degree)
    jb, yb = spherical_functions(Fraction(6), degree)
    assert jt[1].lower > 0
    xx = xy = yy = Interval.point(0)
    for order in range(degree + 1):
        j, y = jb[order], yb[order]
        modulus_squared = j * j + y * y
        coefficient = Interval.point(2 * order + 1) * (
            j * j * (yt[order] / jt[order]) - j * y
        ) / modulus_squared
        x_phase, y_phase = (y, j) if order % 2 == 0 else (-j, y)
        xx = xx + coefficient * x_phase * x_phase / modulus_squared
        xy = xy + coefficient * x_phase * y_phase / modulus_squared
        yy = yy + coefficient * y_phase * y_phase / modulus_squared
    assert -21 < xx.lower <= xx.upper < -20
    assert 6 < xy.lower <= xy.upper < 7
    assert -38 < yy.lower <= yy.upper < -37
    print("degrees 0–6: -21 < M11 < -20, 6 < M12 < 7, -38 < M22 < -37")
    print("largest eigenvalue < -13")


if __name__ == "__main__":
    main()
