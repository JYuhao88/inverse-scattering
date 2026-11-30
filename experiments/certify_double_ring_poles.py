"""Certify planar disk far-field samples throughout the annulus crossing box."""

from math import factorial

from certify_annulus_double_crossing import K_HIGH, K_LOW, T_LEFT, T_RIGHT
from flint import acb, arb, ctx

FIRST_OMITTED = 36


def tail_bound(argument: arb) -> arb:
    n = FIRST_OMITTED
    max_argument = arb(17)
    assert 0 < argument < max_argument
    previous, first = -argument.bessel_y(n - 1), -argument.bessel_y(n)
    assert first > previous > 0

    # For subsequent orders |Y| grows by at least two, while the J majorant
    # drops by at least a factor of three. Include the factor two per mode.
    assert 2 * n / max_argument - 1 > 2
    assert max_argument / (2 * (n + 1)) < arb(1) / 3
    majorant = (
        (max_argument / 2) ** n / factorial(n) * (max_argument**2 / (4 * (n + 1))).exp()
    )
    return 2 * majorant / first / (1 - arb(1) / 6)


def disk_sums(argument: arb, center: arb) -> tuple[dict[str, acb], arb, arb]:
    """Return the finite sums and separate argument-variation and tail bounds."""
    argument = argument.union(center)
    distance = abs(argument - center).upper()
    even, odd = acb(0), acb(0)
    variation = arb(0)
    for n in range(FIRST_OMITTED):
        j, y = argument.bessel_j(n), argument.bessel_y(n)
        modulus_squared = j**2 + y**2
        assert modulus_squared > 0
        j_center, y_center = center.bessel_j(n), center.bessel_y(n)
        weight = 1 if n == 0 else 2
        term = weight * acb(j_center) / acb(j_center, y_center)
        if n % 2:
            odd += term
        else:
            even += term
        # The exact Wronskian gives |(J_n / H_n^(1))'| = 2/(pi x |H_n|²).
        variation += 2 * weight * distance / (arb.pi() * argument * modulus_squared)
    return (
        {"forward": even + odd, "backward": even - odd, "even": even, "odd": odd},
        variation,
        tail_bound(argument),
    )


def magnitude(value: acb, error: arb) -> arb:
    return abs(value) + (-error).union(error)


def main() -> None:
    ctx.dps = 80
    t_lo, t_hi, k_lo, k_hi = (arb(v) for v in (T_LEFT, T_RIGHT, K_LOW, K_HIGH))
    t, k = t_lo.union(t_hi), k_lo.union(k_hi)
    t_center, k_center = (t_lo + t_hi) / 2, (k_lo + k_hi) / 2
    inner, inner_variation, inner_tail = disk_sums(k * t, k_center * t_center)
    outer, outer_variation, outer_tail = disk_sums(k, k_center)

    inner_error = inner_variation + inner_tail
    outer_error = outer_variation + outer_tail
    error = inner_error + outer_error
    assert inner_tail + outer_tail < arb("1.3e-14")
    assert error < arb("3e-11")
    print(
        f"normalized finite-sum variation <= {(inner_variation + outer_variation).upper().str(8)}"
    )
    print(
        f"normalized combined omitted tail <= {(inner_tail + outer_tail).upper().str(8)}"
    )
    print(f"normalized combined error <= {error.upper().str(8)}")

    lower = {"forward": "6.48", "backward": "0.76", "even": "3.16", "odd": "3.36"}
    difference = {name: inner[name] - outer[name] for name in inner}
    for name, value in difference.items():
        result = magnitude(value, error)
        assert result > arb(lower[name]), (name, result)
        print(f"{name:8} |inner - outer| = {result.str(14)} > {lower[name]}")

    for name, target in (("forward", 12), ("backward", 1)):
        result = 2 * (
            magnitude(outer[name], outer_error) - magnitude(inner[name], inner_error)
        )
        assert result > target, (name, result)
        print(f"{name:8} 2(|outer| - |inner|) = {result.str(14)} > {target}")

    # The sum and difference of the complex polar samples are twice the
    # even and odd partial sums, respectively. Include the physical 2i.
    for name, sign in (("even", "+"), ("odd", "-")):
        result = 4 * magnitude(difference[name], error)
        assert result > 12, (name, result)
        print(f"|2i*(delta forward {sign} delta backward)| = {result.str(14)} > 12")
        power_difference = 16 * (
            magnitude(outer[name], outer_error) ** 2
            - magnitude(inner[name], inner_error) ** 2
        )
        assert power_difference > 740, (name, power_difference)
        print(f"{name:8} coherent power difference = {power_difference.str(14)} > 740")


if __name__ == "__main__":
    main()
