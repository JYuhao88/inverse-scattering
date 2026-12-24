"""Unit ball heat trace upper enclosures used in heat-1474.md."""
from flint import arb, ctx
ctx.prec = 160
pi = arb.pi()
t = arb("7/2")
tests = [pi] + [arb(x) for x in ("4.49340945", "5.76345919", "6.987932",
    "8.182561", "9.355812", "10.512835", "11.657032", "12.790781")]

def spherical(ell, x):
    a, b = x.sin()/x, x.sin()/(x*x)-x.cos()/x
    for j in range(1, ell):
        a, b = b, (2*j+1)*b/x-a
    return b

for ell in range(1,len(tests)):
    b = tests[ell]
    assert tests[ell-1] < b and b < tests[ell-1]+pi
    value = spherical(ell,b)
    print("sign",ell,b,value)
    assert value > 0

def heat(v):
    c = t / (pi*pi*(2*v.log()/3).exp())
    full = arb(0)
    for ell, b in enumerate(tests):
        q = (-c*pi*(2*b+3*pi)).exp()
        assert q < 1
        full += (2*ell+1)*((-c*b*b).exp()+(-c*(b+pi)**2).exp()/(1-q))
    L = len(tests)
    q = arb(2*L+3)/(2*L+1)*(-c*(2*L+2)).exp()
    h = (-3*c*pi*pi).exp()
    assert q<1 and h<1
    return full + (2*L+1)*(-c*L*(L+1)).exp()/(1-q)*(-c*pi*pi).exp()/(1-h)

for v in ("2", "2.001", "2.002", "2.003", "2.004", "2.0045", "2.005", "2.006", "2.007", "2.008", "2.01","2.02"):
    upper=heat(arb(v))
    beta=1+(upper-2*(-t).exp()).log()/t
    print("v",v,"Z <=",upper,"1-lambda1 <=",beta)
