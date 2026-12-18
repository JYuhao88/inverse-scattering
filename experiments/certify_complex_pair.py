"""Round 607. Arb proof of the compact estimate (14), with rational boxes."""
from flint import arb, ctx, fmpq
from functools import lru_cache
from collections import Counter
import sys

ctx.prec = 120
R2 = arb(fmpq(1521,100))
one = arb(1)

@lru_cache(maxsize=8192)
def tau(x):
    return arb(fmpq(9,10) + fmpq(53,20)*x)

@lru_cache(maxsize=8192)
def beta(x):
    return arb(fmpq(97,100)*x)

@lru_cache(maxsize=8192)
def weight(x):
    v = 2*tau(x)
    return (v.sinh()/v-1)/2

def bound(box):
    # Endpoint expressions use balls enclosing the exact real values.
    i,j,k,l,m,n = box
    a,b = tau(i),tau(j)
    c,d = beta(k),beta(l)
    e,f = arb(m),arb(n)
    rlo,rhi = R2/(1-c*c),R2/(1-d*d)
    slo,shi = a*e,b*f
    y = e*(1-b*b*(1-e*e)/rlo).sqrt()
    # If ylo > beta_hi is inconclusive, use the larger bound.
    phi = b if not y > d else b*(y*d+((1-y*y)*(1-d*d)).sqrt())
    lam = weight(i)
    lo,hi = rlo-b*b+2*slo*slo, rhi-a*a+2*shi*shi
    if not (lo > 0 and lam > 0):
        raise ArithmeticError(box)
    jup = 1-2*slo*slo.tanh()
    if jup > 0:
        chi = 1+jup/lo
    elif jup < 0:
        chi = 1+jup/hi
    else:
        chi = 1+abs(jup)/lo
    if not chi > 0:
        raise ArithmeticError(("chi",box))
    return (phi.sinh()*shi.cosh()/lam)**2/lo * (1+(phi*phi+rhi-R2)/lo*chi)

def certify():
    stack = [((fmpq(0),fmpq(1))*3,0)]
    seen = bad = 0
    worst = arb(0)
    depths = Counter()
    while stack:
        box,depth = stack.pop()
        val = bound(box)
        seen += 1
        if val < one:
            depths[depth] += 1
            hi = val.upper()
            if hi > worst:
                worst = hi
            continue
        if depth >= 60 or seen >= 5000000:
            print("unresolved",box,depth,val)
            bad += 1
            break
        j = (depth%3)*2
        mid = (box[j]+box[j+1])/2
        stack.append((box[:j]+(mid,)+box[j+1:],depth+1))
        stack.append((box[:j+1]+(mid,)+box[j+2:],depth+1))
    print("bits",ctx.prec,"visited",seen,"certified leaves",sum(depths.values()),
          "unresolved",bad,"pending",len(stack),"worst",worst)
    print("leaf count by depth",sorted(depths.items()))
    volume = sum(fmpq(n,2**d) for d,n in depths.items())
    print("certified normalized volume",volume)
    if bad or stack or volume != 1 or not worst < one:
        sys.exit(1)

if __name__ == "__main__":
    certify()
