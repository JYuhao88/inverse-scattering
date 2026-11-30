"""Certify the cap and disk alternatives for the fifth even ball mode."""

from fractions import Fraction as Q
from math import factorial

from certify_convex_shell_trials import pi_bounds

ALPHA_LO = Q(9095, 1000)
ALPHA_HI = Q(91, 10)
BETA_LO = Q(942, 100)
BETA_HI = Q(66, 7)


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def trig_sum(x, sine, terms):
    offset = int(sine)
    return sum(
        (-1) ** j * x ** (2 * j + offset) / factorial(2 * j + offset)
        for j in range(terms)
    )


def verify_root_bounds():
    pi_lo, pi_hi = pi_bounds()
    require(BETA_LO < 3 * pi_lo < 3 * pi_hi < BETA_HI, "pi bounds")
    for x, below_root in ((ALPHA_LO, True), (ALPHA_HI, False)):
        lo, hi = 3 * pi_lo - x, 3 * pi_hi - x
        require(0 < lo < hi < 1, "trigonometric argument")
        # sin increases and cos decreases on this interval. Six and seven
        # terms bound their alternating Taylor series from below and above.
        lower = 3 * x * trig_sum(hi, False, 6) - (x * x - 3) * trig_sum(hi, True, 7)
        upper = 3 * x * trig_sum(lo, False, 7) - (x * x - 3) * trig_sum(lo, True, 6)
        require(upper < 0 if below_root else lower > 0, "j2 root bracket")


def cap_mass_bound():
    radius = Q(197, 200)
    cap_cosine = Q(97, 100) / radius
    u = cap_cosine
    # Integrals of P0, P2 and P4 on [u,1] times the coefficients in P2^2.
    c0 = (1 - u) / 5
    c2 = (u - u**3) / 7
    c4 = Q(18, 35) * (-7 * u**5 + 10 * u**3 - 3 * u) / 8
    quad = 35 * c4 / 8
    linear = 3 * c2 / 2 - 30 * c4 / 8
    const = c0 - c2 / 2 + 3 * c4 / 8
    require(quad > 0, "angular cap convex quadratic")
    angular = const - linear**2 / (4 * quad)
    # j2'(alpha)=j1(alpha)>1/10. The Taylor error relative to the
    # leading term is bounded by alpha*(1-radius)/(6*j1(alpha)).
    require(
        ALPHA_LO**2 * 100 > ALPHA_HI**4 + 3 * ALPHA_HI**2 + 9
        and ALPHA_HI * (1 - radius) < Q(3, 20),
        "radial Taylor bound",
    )
    radial = radius**2 * (1 - radius) ** 3 / 3
    return 5 * (Q(3, 4) * ALPHA_LO) ** 2 * radial * angular


def disk_trace_bound(radius):
    # j2(x) >= (x^2/15)(1-x^2/14) and j1(alpha)^2 <= 1/alpha^2.
    q = ALPHA_HI**2 / 14
    require(q * radius**2 < 1, "nonnegative disk Bessel lower bound")
    integral = radius**6 / 6 - q * radius**8 / 4 + q**2 * radius**10 / 10
    return Q(5, 4 * 225) * ALPHA_LO**6 * integral


def main():
    verify_root_bounds()
    cap = cap_mass_bound()
    disk = disk_trace_bound(Q(3, 100))
    spectral_fraction = min(cap, disk / (BETA_HI + disk))
    # It suffices to treat alpha <= kR < beta. Use the factorization
    # (kR)^2-alpha^2 = (kR-alpha)(kR+alpha).
    gain = spectral_fraction * (BETA_LO**2 - ALPHA_HI**2) / (BETA_HI + ALPHA_HI)
    require(gain > Q(9, 10**9), "convex-pair gain")
    require(BETA_LO > ALPHA_HI + Q(9, 10**9), "above-sixth-mode case")
    large_disk = disk_trace_bound(Q(1, 3))
    fraction = large_disk / (BETA_HI + large_disk)
    require(
        (1 - fraction) * ALPHA_LO**2 + fraction * BETA_LO**2 > Q(91, 10) ** 2,
        "one-third transverse disk",
    )
    print("Cap and disk bounds certify kR > a_(2,2) + 9/10^9 for convex pairs.")
    print("A missing equatorial disk of radius R/3 certifies kR > 9.10.")


if __name__ == "__main__":
    main()
