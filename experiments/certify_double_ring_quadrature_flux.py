"""Check parity flux margins and wall norms on the validated annulus crossing box."""

from math import factorial

from certify_annulus_double_crossing import K_HIGH, K_LOW, T_LEFT, T_RIGHT
from certify_double_ring_poles import FIRST_OMITTED, disk_sums, magnitude
from flint import acb, arb, ctx


def ratio(x, n):
    j = x.bessel_j(n)
    return acb(j) / acb(j, x.bessel_y(n))


def complete_response(inner_argument, outer_argument, parity, tail):
    """Enclose the full relative response D_c, using unit-modulus tail factors."""
    head = acb(0)
    for n in range(parity, FIRST_OMITTED, 2):
        inner, outer = ratio(inner_argument, n), ratio(outer_argument, n)
        head += (1 if n == 0 else 2) * (inner - outer) * (1 - 2 * outer.conjugate())
    # 1 - 2 conjugate(J/H) = -H/conjugate(H) on the positive real axis.
    return magnitude(head, tail)


def standing_trace_l2(inner_argument, outer_argument, parity):
    """L_s = squared planar standing trace norm divided by 2 pi."""
    maximum = arb(17)
    assert 0 < inner_argument < outer_argument < maximum
    n = FIRST_OMITTED
    first = ((maximum / 2)**n / factorial(n)
             * (maximum**2 / (4 * (n + 1))).exp())
    assert maximum / (2 * (n + 1)) < arb(1) / 3
    # At high orders both J terms are bounded by B_n, because the
    # exterior Hankel modulus ratio is <= 1. The weight is at most two.
    omitted = 8 * first**2 / (1 - arb(1) / 9)
    finite = arb(0)
    for n in range(parity, FIRST_OMITTED, 2):
        j_i, y_i = inner_argument.bessel_j(n), inner_argument.bessel_y(n)
        j_o, y_o = outer_argument.bessel_j(n), outer_argument.bessel_y(n)
        h_i, h_o = acb(j_i, y_i), acb(j_o, y_o)
        assert abs(h_i) > 0
        trace = acb(j_o) - acb(j_i) * h_o / h_i
        finite += (1 if n == 0 else 2) * abs(trace)**2
    return finite + arb(0).union(omitted.upper()), omitted


def main():
    ctx.dps = 80
    t_lo, t_hi, k_lo, k_hi = (arb(v) for v in (T_LEFT, T_RIGHT, K_LOW, K_HIGH))
    t, k = t_lo.union(t_hi), k_lo.union(k_hi)
    t_center, k_center = (t_lo + t_hi) / 2, (k_lo + k_hi) / 2
    inner_argument = k_center * t_center
    inner, inner_variation, inner_tail = disk_sums(k * t, inner_argument)
    outer, outer_variation, outer_tail = disk_sums(k, k_center)
    finite_variation = inner_variation + outer_variation
    tail = inner_tail + outer_tail
    assert finite_variation + tail < arb("3e-11")
    print(f"combined variation upper: {finite_variation.upper()}")
    print(f"combined tail upper: {tail.upper()}")

    thresholds = (
        ("even", "4.1491670", "0.434211", "12.593", "12.6365"),
        ("odd", "3.9485401", "0.434156", "11.985", "12.0302"),
    )
    for parity, (name, threshold, trace_upper, gap_lower, full_lower) in enumerate(thresholds):
        center_squared_norm = sum(
            (1 if n == 0 else 2) * abs(ratio(inner_argument, n) - ratio(k_center, n)) ** 2
            for n in range(parity, FIRST_OMITTED, 2)
        )
        center_norm = center_squared_norm.sqrt()
        # The weighted L2 norm is at most the weighted L1 norm for
        # weights >= 1; use the existing variation and infinite-tail bounds.
        assert center_norm - finite_variation > 0
        energy_lower = (center_norm - finite_variation).lower() ** 2
        energy_upper = (center_norm + finite_variation).upper() ** 2 + tail.upper() ** 2
        energy = energy_lower.union(energy_upper)
        directional = magnitude(inner[name] - outer[name], finite_variation + tail)
        margin = energy - directional
        print(f"{name}: E = {energy.str(18)}, |D| = {directional.str(18)}, "
              f"E - |D| = {margin.str(18)} > {threshold}")
        assert margin > arb(threshold), (name, margin)
        trace_l2, trace_tail = standing_trace_l2(k * t, k, parity)
        assert 0 < trace_l2 < arb(trace_upper), (name, trace_l2)
        gap = 2 * margin / trace_l2.sqrt()
        assert gap > arb(gap_lower), (name, gap)
        print(f"{name}: L <= {trace_l2.upper().str(18)} < {trace_upper}, "
              f"trace tail <= {trace_tail.upper().str(8)}, "
              f"scaled trace distance liminf >= {gap.lower().str(18)} > {gap_lower}")
        full_magnitude = complete_response(k * t, k, parity, tail)
        # At real arguments |inner - outer| <= 1 because each ratio lies
        # on the same circle of radius 1/2. With |1 - 2*outer| = 1, the
        # finite response variation is at most inner_var + 3*outer_var.
        central_full = complete_response(
            inner_argument, k_center, parity, inner_variation + 3 * outer_variation + tail
        )
        full_magnitude = full_magnitude.intersection(central_full)
        full_gap = 2 * (full_magnitude - directional) / trace_l2.sqrt()
        assert full_gap > arb(full_lower), (name, full_gap)
        print(f"{name}: full |D_c| = {full_magnitude.str(18)}, "
              f"scaled complete-response gap >= {full_gap.lower().str(18)} > {full_lower}")


if __name__ == "__main__":
    main()
