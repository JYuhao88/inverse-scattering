"""Nonzero side-scattering coefficient for a soft disk. python-flint on DevCloud."""
from functools import lru_cache
from flint import acb, arb, ctx

ctx.prec = 112
N = 24

@lru_cache(None)
def hankel(n, x):
    y = arb(x)
    return acb(y.bessel_j(n), y.bessel_y(n))

def count(a, b, depth=0):
    m, h = (a+b)/2, arb((b-a)/2)
    x = arb(a)
    terms = [hankel(n, m) for n in range(0, N, 2)]
    center = sum((1 if j == 0 else 2*(-1)**j)*v.real/v
                 for j,v in enumerate(terms))
    slope = 2/(arb.pi()*x)*sum((1 if n == 0 else 2)/abs(hankel(n,b))**2
                                 for n in range(0,N,2))
    # -Y_N > -Y_{N-1} > 0 throughout the interval
    def minus_y(n):
        e = h*(abs(hankel(n-1,a)) + (n/x)*abs(hankel(n,a)))
        return -hankel(n,m).imag + arb(0,e)
    seed, last = minus_y(N), minus_y(N-1)
    if seed > last and last > 0 and 2*N/arb(b)-1 > 2:
        if abs(center) > h*slope + 4/seed + arb(1)/1000:
            return 1
    if depth >= 25:
        raise ArithmeticError((a,b,center,h*slope,seed,last))
    return count(a,m,depth+1)+count(m,b,depth+1)

if __name__ == '__main__':
    print("precision",ctx.prec,"N",N,flush=True)
    for i in range(1,61):
        print("side",i,count(i/16,(i+1)/16),flush=True)
    print("verified",flush=True)
