"""Certify the explicit conical propagation bound for the c=1, k=6 benchmark.

Use the measured two-height witness m=3/80 for either incident sign and the
convex Poisson bound from the accompanying notes. Work in logarithms throughout.
"""

from flint import arb, ctx


def main():
    ctx.prec = 256
    pi = arb.pi()
    k = 6
    star_margin = arb(1) / 4
    root_two = arb(2).sqrt()
    height_bound = 1 + root_two
    center = (root_two - 1) / 2
    observation_radius = center * star_margin / (4 * height_bound)
    tangent = star_margin / height_bound
    sine = tangent / (1 + tangent**2).sqrt()
    alpha = sine / 8
    ratio = (1 + 2 * alpha) / (1 + alpha)
    outer_anchor = arb(9) / 5
    anchor_amplitude = arb(3) / 80
    radius = alpha * center

    steps = 1
    while not center * ratio**steps > outer_anchor:
        steps += 1
    assert center * ratio ** (steps - 1) < outer_anchor
    pressure = 8 * pi * height_bound**3 * (1 + 4 * k * height_bound) / star_margin**2
    total_bound = 1 + pressure / (2 * pi * center * sine)
    log_step_bound = (16 * total_bound).log() + 4 * k * alpha * outer_anchor
    log_harmonic_norm = log_step_bound + 2**steps * (anchor_amplitude.log() - log_step_bound)

    volume = 4 * pi * observation_radius**3 / 3
    clearance = center - observation_radius
    signed_norm_factor = pi**2 * radius**3 / (8 * total_bound * volume.sqrt())
    log_signed_norm = signed_norm_factor.log() - 2 * k * radius + 2 * log_harmonic_norm
    poisson_denominator = volume.sqrt() / (2 * pi * clearance**2) + 16628
    log_trace_lower = log_signed_norm - poisson_denominator.log()
    assert log_trace_lower < 0
    # For c_trace <= 1 and B=pressure/sqrt(pi), the inverted area bound
    # is at least (c_trace/(B+1))^2.
    log_area_lower = 2 * (log_trace_lower - (1 + pressure / pi.sqrt()).log())
    log_ten = arb(10).log()
    scale = (-log_area_lower / log_ten).log() / log_ten
    assert steps == 172
    assert arb(533461) / 10000 < scale < arb(533462) / 10000
    assert log_area_lower < 0 and 23 * pi / 36 > 1
    print("c=1 k=6 h0=1/4  Y=9/5  m=3/80")
    print("ball-chain steps:", steps)
    print("log10(-log10(explicit area lower bound)):", scale)
    print("This bound is below the geometric upper bound 23*pi/36.")


if __name__ == "__main__":
    main()
