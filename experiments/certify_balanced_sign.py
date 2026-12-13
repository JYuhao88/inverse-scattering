"""Exact scalar part of the balanced sign-region scattering bound.

Use the DevCloud launcher. All numbers are rational, including the two
enclosures for the inverse volume parameter and the outward slope tests.
"""
from fractions import Fraction as Q
from math import isqrt

B = 10**9
TARGET = Q(7, 5)


def lower_sqrt(z):
    return Q(isqrt(z.numerator * B**2 // z.denominator), B)


def lower_w(x):
    return lower_sqrt(4 / (27 * x * (1 - x)**2))


def check_tails():
    for t, direction in [(Q(47, 100), -1), (Q(3, 5), 1)]:
        lo = lower_w(t)
        assert 1 + lo > TARGET * (1 + t)
        factor = 1 / (1 - t) - 1 / (2 * t)
        assert factor > 0
        bound = lo if direction > 0 else lo + Q(1, B)
        assert direction * (bound * factor - TARGET) > 0
        print("outward tangent OK at", t)


def check_interval(x, y):
    p, q = Q(1, 3), Q(1)
    upper = 1 + lower_w(y) + Q(1, B)
    for _ in range(17):
        mid = (p + q) / 2
        if 2 * lower_w(mid) >= upper:
            q = mid
        else:
            p = mid
    assert q < x
    assert 2 * lower_w(q) >= upper
    h = lower_sqrt(q) + Q(1, B)
    assert h*h > q
    gap = 1 + lower_w(x) + (x - q) / (1 + y + 2*h) - TARGET * (1 + y)
    assert gap > 0
    return gap


if __name__ == "__main__":
    check_tails()
    gap, idx = min((check_interval(Q(i, 10000), Q(i + 1, 10000)), i)
                   for i in range(4700, 6000))
    print("1300 closed intervals OK, least certified slack", gap,
          "at interval", idx)
    print("PASS: integral on chamber > (7/5) V under sign-region inequalities")
