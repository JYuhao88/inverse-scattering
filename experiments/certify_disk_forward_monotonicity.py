"""Certify forward disk extinction and intensity derivatives on a full band."""

from __future__ import annotations

from fractions import Fraction
from math import factorial

from flint import acb, arb, ctx


def enclosure(a: arb, b: arb, cutoff: int) -> tuple[arb, arb] | None:
    center, radius = (a + b) / 2, (b - a) / 2
    pi = arb.pi()
    hankel = [acb(center.bessel_j(n), center.bessel_y(n)) for n in range(cutoff + 1)]
    magnitudes, variations = [], []
    for n, h in enumerate(hankel):
        derivative = -hankel[1] if n == 0 else hankel[n - 1] - n * h / center
        scale = 1 + (n + 1) / a
        height = abs(h)
        change = (
            scale
            * radius
            * (2 * scale * radius).exp()
            * (height + abs(derivative) / scale)
        )
        magnitudes.append(height)
        variations.append(change)

    value, slope = acb(0), acb(0)
    value_error, slope_error = arb(0), arb(0)
    for n in range(cutoff):
        h, height, change = hankel[n], magnitudes[n], variations[n]
        lower = height - change
        if not lower > 0:
            return None
        weight = 1 if n == 0 else 2
        value += weight * acb(h.real) / h
        slope -= acb(0, 2 * weight) / (pi * center * h**2)
        value_error += 2 * weight * radius / (pi * a * lower**2)
        inverse_square_change = (2 * height + change) * change / (lower * height) ** 2
        slope_error += (2 * weight / (pi * a)) * (
            radius / (center * height**2) + inverse_square_change
        )

    previous_y = -hankel[cutoff - 1].imag
    first_y = -hankel[cutoff].imag - variations[cutoff]
    if not (
        previous_y - variations[cutoff - 1] > 0
        and first_y > previous_y + variations[cutoff - 1]
    ):
        return None
    if not (2 * cutoff / b - 1 > 2 and b / (2 * (cutoff + 1)) < arb(1) / 3):
        raise ArithmeticError("The cutoff does not give the stated tail ratios.")
    majorant = (b / 2) ** cutoff / factorial(cutoff) * (b**2 / (4 * (cutoff + 1))).exp()
    value_error += 2 * majorant / first_y / (1 - arb(1) / 6)
    slope_error += 4 / (pi * a * first_y**2) / (1 - arb(1) / 4)

    extinction = slope.real - slope_error
    intensity = 2 * (
        (slope * value.conjugate()).real
        - abs(slope) * value_error
        - abs(value) * slope_error
        - value_error * slope_error
    )
    return extinction, intensity


def to_arb(q: Fraction) -> arb:
    return arb(q.numerator) / q.denominator


def certify_small_argument() -> None:
    endpoint = arb(1) / 2
    first = -endpoint.bessel_y(1)
    if not first > -endpoint.bessel_y(0) > 0:
        raise ArithmeticError("The small-argument Y recurrence seed failed.")
    first_majorant = (endpoint / 2) * (endpoint**2 / 8).exp()
    bound = 1 + 2 * first_majorant / first / (1 - arb(1) / 24)
    if not bound < arb(3) / 2:
        raise ArithmeticError("The small-argument modulus bound failed.")
    three = arb(3)
    lower = arb(0)
    for n in range(4):
        j, y = three.bessel_j(n), three.bessel_y(n)
        lower += (1 if n == 0 else 2) * j**2 / (j**2 + y**2)
    if not lower > arb(7) / 2:
        raise ArithmeticError("The forward extinction lower bound at x=3 failed.")
    print("0 < x <= 1/2: |C(x)| < 3/2; Re(C(3)) > 7/2", flush=True)


def certify(left: Fraction, right: Fraction, cutoff: int) -> int:
    pending = [(left, right, 0)]
    accepted = 0
    while pending:
        a, b, depth = pending.pop()
        bounds = (
            enclosure(to_arb(a), to_arb(b), cutoff)
            if b - a <= Fraction(1, 16)
            else None
        )
        if bounds is not None and bounds[0] > arb(1) / 2 and bounds[1] > 1:
            accepted += 1
            continue
        if depth == 19:
            raise ArithmeticError(f"Inconclusive derivative bounds on [{a}, {b}].")
        midpoint = (a + b) / 2
        pending.extend(((a, midpoint, depth + 1), (midpoint, b, depth + 1)))
    return accepted


def main() -> None:
    ctx.dps = 48
    certify_small_argument()
    for left, right, cutoff in (
        (Fraction(1, 2), 2, 14),
        (2, 6, 24),
        (6, 12, 36),
        (12, 20, 48),
        (20, 32, 72),
    ):
        panels = certify(Fraction(left), Fraction(right), cutoff)
        print(
            f"[{left}, {right}]: {panels} certified panels; "
            "d Re(C)/dx > 1/2 and d |C|^2/dx > 1",
            flush=True,
        )


if __name__ == "__main__":
    main()
