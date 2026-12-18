"""Rational sector and heat inequalities for the rank and index exclusions."""
from fractions import Fraction as Q
from certify_sector_trace import heat, exp_bounds, pi_hi
from certify_projection_volume import root_up


def verify(w, time, gamma, eta, s, lower_mass, left, right):
    assert (time/Q("3.25"))**3 > (w/Q("2.008"))**2
    assert 3 + exp_bounds(time*gamma)[0] > Q("4.685")*exp_bounds(time-Q("3.25"))[1]
    angle = pi_hi/(4*s)
    cos_lower = 1-angle**2/2+angle**4/24-angle**6/720
    assert cos_lower > 0 and cos_lower**2/2 > lower_mass
    width = w/2-1
    assert Q(".75") < left-width < right+width < Q(".94")

    def cap(x):
        z = root_up(x*x, 3)
        return eta*(1/s-s)/4*z/(1-z)

    for x, m in [(left,lower_mass),(right,Q(".25"))]:
        assert cap(x-width)+cap(x+width) < 2*m
    assert lower_mass < s/4 < Q(".25")
    lmean = left+(right-left)*(s/4-lower_mass)/(Q(".25")-lower_mass)
    assert lmean > w*s/2
    print("W =", w, "heat gap below", gamma, "sector energy above", eta)
    print("sector chord", lmean, "exceeds", w*s/2)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    heat()
    verify(*map(Q, ["2.10","3.35",".24",".18",".8",".15",".812",".87"]))
    verify(*map(Q, ["2.06","3.307",".205",".205",".85",".18",".867",".897"]))
    print("Both strict rank and index tests OK")
