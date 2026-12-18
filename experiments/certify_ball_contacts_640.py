"""Arb enclosure of the radial contact test on the exterior of the pi ball."""
from collections import Counter
from functools import lru_cache
from flint import arb, acb, ctx, fmpq

ctx.prec = 192
N = 24
I = acb(0, 1)
pi = arb.pi()
tail = arb(fmpq(1,10**12))
amp = arb(fmpq(215,100)) + tail
slope = arb(fmpq(45,10)) + tail

def radial_polynomial(r):
    # H_l = r exp(-ir) h_l(r).
    t = 1/r
    values = []
    for l in range(N):
        term = (-I)**(l+1)
        total = term
        for j in range(1,l+1):
            term = term*I*t*((l-j+1)*(l+j))/(2*j)
            total += term
        values.append(total)
    return values

s = radial_polynomial(pi)
# exp(i pi) = -1.  j_l(pi)/h_l(pi) = Re(H_l(pi))/H_l(pi).
coeff = [(2*l+1)*I**l*s[l].real/s[l] for l in range(N)]

@lru_cache(maxsize=4096)
def radial(x,y):
    r = (2*pi+(14-2*pi)*x).union(2*pi+(14-2*pi)*y)
    return r, [a*b for a,b in zip(coeff,radial_polynomial(r))]

@lru_cache(maxsize=4096)
def angular(x,y):
    t = arb(x).union(arb(y))
    mid,rad = arb((x+y)/2),arb((y-x)/2)
    change = (-rad).union(rad)
    p,dp = [arb(1),mid],[arb(0),arb(1)]
    for l in range(2,N):
        p.append(((2*l-1)*mid*p[-1]-(l-1)*p[-2])/l)
        dp.append(((2*l-1)*(mid*dp[-1]+p[-2])-(l-1)*dp[-2])/l)
    # derivative bounds on [-1,1] from the Legendre expansion of P_l'.
    for l in range(N):
        p[l] += change*(l*(l+1)//2)
        dp[l] += change*((l-1)*l*(l+1)*(l+2)//8)
    return t,p,dp,1-arb(max(abs(x),abs(y)))**2


def test(x,y,z,w):
    r,h = radial(x,y)
    t,p,dp,weight = angular(z,w)
    plane = r*(I*r*(t-1)).exp()
    u = plane-sum(a*b for a,b in zip(p,h))
    if abs(u)>amp:
        return "amplitude"
    du = I*r*plane-sum(a*b for a,b in zip(dp,h))
    if weight*abs(du)**2>slope**2:
        return "angular"
    return None

def certify():
    assert pi*2 < 14
    pending = [(fmpq(0), fmpq(1), fmpq(-1), fmpq(1),0)]
    count = Counter()
    area = fmpq(0)
    depth = 0
    while pending:
        x,y,z,w,d = pending.pop()
        result = test(x,y,z,w)
        if result:
            area += (y-x)*(w-z)
            depth = max(depth,d)
            count[result] += 1
        elif d>=47:
            print("UNRESOLVED",x,y,z,w)
            print("r =", 2*pi+(14-2*pi)*(x+y)/2, "t =",arb((z+w)/2))
            raise ArithmeticError("box did not close")
        elif y-x > w-z:
            m = (x+y)/2
            pending.extend([(x,m,z,w,d+1),(m,y,z,w,d+1)])
        else:
            m = (z+w)/2
            pending.extend([(x,y,z,m,d+1),(x,y,m,w,d+1)])
    if area != 2:
        raise ArithmeticError("coverage")
    print("VERIFIED",count,"depth",depth,"normalized area",area)
    print("precision",ctx.prec,"orders",N,"predicate thresholds",amp,slope)
    print("Analytic tails and large-radius estimates are separate.")

if __name__ == "__main__":
    certify()

