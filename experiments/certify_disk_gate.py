"""Certify the planar disk inputs used by gate-1433.md. DevCloud, python-flint."""
from flint import arb, acb, ctx
from functools import lru_cache

ctx.prec = 100
I = acb(0, 1)
N = 23

@lru_cache(None)
def hank(n, x):
    v = arb(x)
    return acb(v.bessel_j(n), v.bessel_y(n))

def check(cond, *data):
    if not cond:
        raise ArithmeticError(str(data))

# Divide the pressure by its angularly constant prefactor.
@lru_cache(None)
def angular(j, m):
    mid = arb(2*j+1)/(2*m)
    return [(mid*n).cos_pi() for n in range(1, N)]

def pressure(a, b, depth=0):
    x = (a+b)/2
    lo, step = arb(a), arb((b-a)/2)
    H = [hank(n, x) for n in range(N+1)]
    d = [abs(hank(1,a))/abs(hank(0,b))]
    d.extend(1+n/lo for n in range(1,N+1))
    h = [abs(hank(n,b)) for n in range(N+1)]
    seed = -H[N].imag - step*d[N]*abs(hank(N,a))
    last = -H[N-1].imag
    change = step*d[N-1]*abs(hank(N-1,a))
    if not (seed > last+change and last > change):
        check(depth<16, "tail", a,b)
        return pressure(a,x,depth+1)+pressure(x,b,depth+1)
    check(2*N/arb(b)-1 > 2, "ratio")
    coeff = [1/H[0]]+[2*I**n/H[n] for n in range(1,N)]
    ang = sum(2*n/h[n] for n in range(1,N))
    delta = step*(d[0]/h[0] + sum(2*d[n]/h[n] for n in range(1,N))) + 4/seed
    def certify(j,m):
        center = coeff[0]+sum(c*t for c,t in zip(coeff[1:],angular(j,m)))
        width = arb.pi()/(2*m)
        if abs(center) > delta + width*ang + arb(1)/10000:
            return 1
        if m >= 4096 or not abs(center) > delta:
            return 0
        u = certify(2*j,2*m)
        if not u:
            return 0
        v = certify(2*j+1,2*m)
        return u+v if v else 0
    count = certify(0,1)
    if count:
        return count
    check(depth<16,"pressure",a,b)
    return pressure(a,x,depth+1)+pressure(x,b,depth+1)

@lru_cache(None)
def disk(n,a,b):
    # h(x) over [a,b] including all complex phases
    e = arb((b-a)/2)*(abs(hank(0 if n==1 else 1,a)) + (n/arb(a))*abs(hank(n,a)))
    return hank(n,(a+b)/2) + acb(arb(0,e),arb(0,e))

def even(a,b,l,u,depth=0):
    c,f = disk(0,a,b), disk(2,a,b)
    A,B = a+l,b+u
    m,p,q = (disk(j,A,B) for j in range(3))
    if not l:
        val = (-p)/c-2*(p-2*q/arb((A+B)/2,(B-A)/2))/f
    else:
        val = 1 + m/c-2*q/f
    if val.real > 0:
        return 1
    check(depth<27,"even",a,b,l,u,val)
    if b-a > u-l:
        mid=(a+b)/2
        return even(a,mid,l,u,depth+1)+even(mid,b,l,u,depth+1)
    mid=(l+u)/2
    return even(a,b,l,mid,depth+1)+even(a,b,mid,u,depth+1)

print("precision",ctx.prec,"N",N,flush=True)
check(hank(0,19/8).real>0, "start J0")
check(hank(1,61/16).real>0, "end J1")
check(abs(hank(0,50)) / abs(hank(0,4))+2*abs(hank(2,50))/abs(hank(2,4)) < 1, "infinity")
for j in range(38,61):
    c=even(j/16,(j+1)/16,0.,48.)
    print("even",j,c,flush=True)
for j in range(1,61):
    c=pressure(j/16,(j+1)/16)
    print("pressure",j,c,flush=True)
print("verified",flush=True)
