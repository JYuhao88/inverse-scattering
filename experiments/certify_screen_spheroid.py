"""Rational bounds for the prolate example in round-145-screen, section 7.

The separation of variables, oscillation comparison and min-max arguments
are analytical inputs. These tests check the finite inequalities only.
"""
from fractions import Fraction as F


def normalized_series(x, shift, last):
    """Trailing alternating terms decrease in modulus after this truncation."""
    term = value = F(1)
    for n in range(1, last + 1):
        term *= -x**2 / (2 * n * (2 * n + shift))
        value += term
    assert x**2 < 2 * (last + 1) * (2 * (last + 1) + shift)
    return value


def check():
    a = F(21, 4)
    lo, hi = F(314, 100), F(22, 7)
    for name, x, shift, last in [
        ("J0", F("2.4"), 0, 5),
        ("J2", F("5.12"), 4, 9),
        ("spherical j1", F(4), 3, 7),
        ("spherical j3", F("6.95"), 7, 11),
    ]:
        lower = normalized_series(x, shift, last)
        assert last % 2 and lower > 0
        print(name, x, "normalized lower bound", lower)
    k2 = F("5.8")
    assert normalized_series(k2, 5, 12) < 0
    assert 1 + 1 / (4 * F("2.4")**2) < F("1.044")
    assert (a - F("2.4"))**2 * F("1.044") < lo**2
    assert (F("2.4") / a)**2 + (4 * lo / 14)**2 > 1
    assert (F("5.12") / a)**2 + (lo / 14)**2 > 1
    assert F("6.95")**2 + F(7, 9) > 49
    assert (3 * hi / (2 * a))**2 < 1
    assert 13 * k2**2 < 441
    p0, p2 = F(1, 3), F(11, 21)
    assert hi**2 * (16 - 7 * p0) / 441 < F("0.31")
    assert k2**2 * (16 - 7 * p2) / 441 < F("0.942")
    assert (7 * hi * k2 / 441)**2 * p0 * p2 < F("0.122")**2
    assert F("0.122")**2 < F("0.69") * F("0.058")
    print("All rational sign and spectral inequalities passed.")


if __name__ == "__main__":
    check()
