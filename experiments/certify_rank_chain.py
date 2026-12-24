"""Arb proof of a simple singularity of the complete planar shape derivative.
The unknown last continued fraction and its derivative are enclosed, not zeroed.
"""
from flint import acb, arb, ctx
import flint

if not __debug__:
    raise RuntimeError('assertions required')
ctx.prec=384
print('flint',flint.__version__,'prec',ctx.prec)


def cell(lo,hi):
    return (lo+hi)/2+arb(0,(hi-lo)/2)


def j1zero(lo,hi):
    lo,hi=arb(lo),arb(hi)
    assert lo.bessel_j(1)*hi.bessel_j(1)<0
    for k in range(208):
        t=(lo+hi)/2
        v=t.bessel_j(1)*lo.bessel_j(1)
        assert v>0 or v<0
        if v>0:
            lo=t
        else:
            hi=t
    return cell(lo,hi)


a=j1zero(3,4)
b=j1zero(7,8)
assert a>arb('3.8') and a<arb('3.86') and b>7 and b<arb('7.1')
print('roots',a,b)
N=14


def hankel(x,n):
    return acb(x.bessel_j(n),x.bessel_y(n))


T=[hankel(b,2*n)/hankel(a,2*n) for n in range(N+2)]
B=T[0].imag
assert B<0 and all(y.imag>0 for y in T[1:])


def evaluate(s,with_derivative=False):
    den=1+s*s
    al=(1-s*s)/den
    ga=2*s/den
    da=-4*s/den**2
    dg=2*(1-s*s)/den**2
    assert 0<al and ga<1
    y=acb(arb(0,1),arb(0,1))
    if with_derivative:
        radius=arb(2)**(-56)
        z=acb(s+arb(0,radius),arb(0,radius))
        c=(1+z*z)/(1-z*z)
        d=2*z/(1-z*z)
        assert c.real>abs(d),(s,c,d)
        dy=acb(arb(0,1/radius),arb(0,1/radius))
    for k in range(N,0,-1):
        bp=T[k+1].imag
        bm=T[k].imag
        diff=T[k+1].real-T[k].real
        pole=acb(bp+bm,-al*diff)-ga*bp*y
        assert abs(pole)>0
        if with_derivative:
            dp=acb(0,-da*diff)-bp*(dg*y+ga*dy)
            dy=(dg*bm-ga*bm*dp/pole)/pole
        y=ga*bm/pole
    d0=T[1].real-T[0].real
    w=B+T[1].imag*(1-ga*y)-acb(0,al*d0)
    det=w.real**2+w.imag**2-(ga*B)**2
    if with_derivative:
        dw=-T[1].imag*(dg*y+ga*dy)-acb(0,da*d0)
        return det,2*((dw*w.conjugate()).real-ga*dg*B**2)
    return det


lo=arb(0)
assert evaluate(lo)>0
for j in range(1,23):
    hi=1-arb(2)**(-j)
    det=evaluate(hi)
    print('trial',hi,det)
    if det<0:
        break
    assert det>0
    lo=hi
else:
    raise ArithmeticError('No isolated crossing')
for j in range(62):
    mid=(lo+hi)/2
    det=evaluate(mid)
    assert det>0 or det<0
    if det>0:
        lo=mid
    else:
        hi=mid
    if j in [15,31,47,61]:
        print('bracket',j,lo,hi)
root=cell(lo,hi)
det,df=evaluate(root,True)
print('s',root,'derivative',df,'tail level',N)
assert evaluate(lo)>0 and evaluate(hi)<0 and df<0
print('simple crossing proved')
