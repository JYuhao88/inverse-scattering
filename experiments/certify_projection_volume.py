"""Rational margins for the phase-projection volume proof. Run via orbenchtest."""
from fractions import Fraction as Q
from certify_sector_trace import heat, exp_bounds, pi_lo as lo, pi_hi as hi


def root_up(x, n=2):
    """Rational upper nth root. Integers alone determine the enclosure."""
    scale = 10**10
    left, right = 0, scale
    value = x.numerator * scale**n
    while right**n * x.denominator < value:
        right *= 2
    while right - left > 1:
        mid = (left + right) // 2
        if mid**n * x.denominator >= value:
            right = mid
        else:
            left = mid
    assert left**n*x.denominator < value <= right**n*x.denominator
    return Q(right, scale)


def margins():
    heat()
    t = Q("3.264")
    assert (t/Q("3.25"))**3 > (Q("2.02")/Q("2.008"))**2
    assert 2 + exp_bounds(t*Q(".311"))[0] > Q("4.685")*exp_bounds(Q(".014"))[1]
    b = 5*hi/18
    assert (1-b*b/2+b**4/24-b**6/720)**2 > Q(".40")

    def B(x):
        u = root_up(x*x, 3)
        return Q(".27")*Q(19,360)*u/(1-u)

    for x, m in [(Q(".9002"),Q(".20")),(Q(".9184"),Q(".25"))]:
        assert B(x-Q(".01")) + B(x+Q(".01")) < 2*m
    assert (Q(".9002")+Q(".9184"))/2 > Q(".90")*Q("1.01")
    delta = Q(".132")
    assert 1-Q(".27")/Q(".311") < delta
    z = Q(".58")
    assert Q("2.5")*delta < z*z
    var = Q(3,2) - (2-delta)*(8/(3*hi))**2
    assert var < Q(".156")
    coefficient = ((root_up(1/(1+z))+root_up(1/(1-z)))/2-1)/z**2
    assert 1+coefficient*Q(".156") < Q("1.08")
    level = Q(".04")
    upper = Q(".02")+2*level*Q("1.08")*root_up(Q(27,2))/lo * root_up(1/(1-Q("1.02")*level**2/(1-z)))
    print("Projected small-value volume upper bound below", float(upper))
    assert upper < Q(".122")
    c = 6/lo**2
    L = hi/2 * (root_up(Q("1.01")*c)+root_up((1-6/hi**2)*Q("1.02")*Q(".02")/9))
    assert L < Q("1.28")
    assert (hi**2/9)*3*Q("1.28") < Q("4.215")
    assert hi*root_up(Q(4,3)) / 2 < Q("1.82")
    assert lo**2/9 > Q(".42")*root_up(Q("2.02")**4,3)
    start = Q(".7937005")
    assert 2*start**3 < 1
    assert Q("4.215")*(root_up(1/Q("1.72"),3)-start) < Q(".68")*Q(".28")
    for y in [Q(0),Q(".28")]:
        assert Q(".42")*(Q(".27")-Q("1.28")*Q(".68")*y)/Q("1.82") > Q(".060")-Q(".21")*y

    # Monotone upper profile. Round each contribution down before summing.
    def profile(y):
        p = min(y, Q(".28"))
        return Q("4.215")*(root_up(1/(2-y),3)-start) - Q(".06")*p + Q(".105")*p**2

    a = Q("1.2")
    assert 2*level*root_up(a) < lo
    lower = level/hi * Q("1.3145")
    assert Q("1.3145")**2 < a**3
    for j in range(1,801):
        x = level/(2*profile(Q(j,1000)))
        assert x > 0
        term = Q(1) if x >= 1 else 2/hi*(x+x**3/6+3*x**5/40)
        lower += Q(int(term*10**8),10**11)
    print("Angular averaging lower bound", lower, float(lower))
    assert lower > Q(".123")
    print("Strict gap at W=2.02 OK")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    margins()
