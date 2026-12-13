"""Exact scalar checks for the three-dimensional phase-sector volume bound.

Use the DevCloud launcher for this file. All comparisons use rational arithmetic.
The code certifies the numerical inequalities in the proof, not the variational,
heat comparison, or scattering arguments.
"""

from fractions import Fraction as Q


def exp_bounds(x):
    """Taylor enclosure for exp(x), 0 <= x < 31, using 60 terms after 1."""
    assert 0 <= x < 31 and isinstance(x, Q)
    term = total = Q(1)
    for i in range(1, 61):
        term *= x / i
        total += term
    return total, total + 2 * term * x / 61


def atan_partial(x, n):
    return sum((-1)**i * x**(2*i+1) / (2*i+1) for i in range(n+1))


# Machin formula and alternating tails.
pi_lo, pi_hi = Q("3.14159"), Q("3.141593")
assert pi_lo < 16*atan_partial(Q(1, 5), 7) - 4*atan_partial(Q(1, 239), 6)
assert pi_hi > 16*atan_partial(Q(1, 5), 6) - 4*atan_partial(Q(1, 239), 7)


def sector():
    s = Q(37, 40)
    mean = s/4
    g = mean * (s**-2 - 1)
    assert g == Q(231, 5920)
    even, odd = Q(".052"), Q(".368")
    y = 3*pi_hi/40
    second = Q(3, 40) * (1-y*y/6) / (4*(1-s*s))
    assert 1/(8*s) - 8*second**2 < even**2
    assert 1/(8*s) < odd**2
    a, b, m, gap = map(Q, [".76", ".54", ".185", ".004"])
    assert (Q(1, 2) - pi_hi/2*(1/s-1))/2 > m
    assert a**3 * s**5 > Q(2, 3)**3
    assert b**3 * (1+2*gap)**8 < Q(5, 9)**3
    assert (1+Q(".2995")*g/mean)**3 * ((1+gap)*s)**2 < 1
    assert a*gap*odd < Q(".0287")*g
    assert (a*even+2*b*gap*odd)**2 < Q(".109")*g*4*b*m
    assert Q(".0287")**2 < 4*Q(".0035")*Q(".062")
    print("Phase-sector constants OK")


def heat():
    t, a = Q(13, 4), Q(".206889")
    assert (a*pi_hi**2)**3 * Q("2.008")**2 < t**3
    roots = [pi_lo, Q("4.4934"), Q("5.763"), Q("6.987"), Q("8.182")]
    for ell, x in enumerate(roots[1:], 1):
        term = total = Q(1)
        for i in range(1, 24):
            term *= -x*x / (2*i*(2*ell + 2*i + 1))
            total += term
        assert total > Q(1, 10**8)
        assert x < roots[ell-1]+pi_lo
    first = [129781, 46024, 5187, 288, 9]
    second = [284, 18, 1, 1]
    for n, row in enumerate([first, second]):
        for ell, upper in enumerate(row):
            x = roots[ell] + n*pi_lo
            assert (2*ell+1)*10**6 < upper * exp_bounds(a*x*x)[0]
    assert Q(11, 9) < Q(".16") * exp_bounds(10*a)[0]
    assert 1000 < exp_bounds(5*a*pi_lo**2)[0]
    tail = (sum(second)+first[-1]/Q(".84")) / Q(".999")
    assert sum(first[:-1]) + tail < 181610
    assert exp_bounds(t)[1] < Q("25.791")
    assert Q(".181610")*Q("25.791") < Q("4.685")
    print("First spherical Bessel roots, angular and radial tails, trace cap OK")


def ritz():
    t = Q(13, 4)
    assert exp_bounds(Q(".304")*t)[0] > Q("2.685")
    assert exp_bounds(Q(".296")*t)[0] > Q("2.616")
    assert Q("2.616")*Q(".125")*t > Q("1.062")
    assert Q(".13")*exp_bounds(Q(2))[1] < 1
    alpha, beta = Q("2.964"), Q("6.5")
    slope = alpha*(beta-1)
    assert slope > 2*beta
    x = Q(".05")
    lo, hi = exp_bounds(alpha*(1-x)/(1-beta*x))
    assert Q(".0308") < 2/hi < 2/lo < Q(".0310")
    assert Q("1.10") < 2/hi*slope/(1-beta*x)**2
    assert 2/lo*slope/(1-beta*x)**2 < Q("1.11")
    for d in [Q(0), Q(".064")]:
        tangent = Q(".0308") - (d-x)*(Q("1.11") if d > x else Q("1.10"))
        assert tangent > Q(".084")-Q("1.15")*d
        assert Q("4.700")-Q(".088")*d > Q("4.685")
    print("Five-mode Ritz exponential supports and strict contradiction OK")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions for the certificate")
    sector()
    heat()
    ritz()
