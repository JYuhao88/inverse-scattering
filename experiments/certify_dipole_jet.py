"""Outward-rounded constants for the two regions in notes/reassessment-149/jet-1413.md.
The only parameter scan is a subdivision of the compact Bessel interval.
"""
import flint
from flint import arb, ctx
from math import comb

if not __debug__:
    raise RuntimeError("assertions required")
ctx.prec=192
pi=arb.pi()
half=arb(1)/2
print("flint",flint.__version__,"bits",ctx.prec)


def rising(j):
    out=arb(1)
    for n in range(j):
        out*=half+n
    return out


def C(d):
    return (pi/(2*d)).sqrt()


def radial(r,H,e):
    # Return integrated bounds for derivatives of the product of the two factors and exp(ir).
    b=[sum(comb(j,l)*rising(l)/r**l for l in range(j+1)) for j in range(4)]
    return [C(r)*(b[j]*e+3*sum(comb(j,l)*b[j-l]*rising(l)**2*(2/H)**l
                            for l in range(1,j+1))) for j in range(4)]


def check(label,R,a0,a1,L,ell,B):
    d=a0-arb('.01')
    z=a1+arb('.01')
    D=2*R-z
    H=4*R*(R-z)
    beta=(ell/3).sqrt()
    tr=beta*(1+B/L)
    tr3=(1+B/(L+9))/arb(6).sqrt()
    g=(2*(a0*a0-arb('1.04'))/ell).sqrt()
    # Integrate |wF'| <= sqrt(1.001)*a*exp(u)+.02/a
    # from u=0, using a*exp(ell)<=sqrt(B).
    radius=arb('.01')+(arb('1.001')*B).sqrt()+arb('.02')*ell/a0
    assert R>radius
    shift=(B+arb('.04'))/(2*(R-radius)**2)
    eps=arb('.04')+shift
    den=1-eps*(1/L+tr/g)
    assert den>0 and 0<shift<arb('.96')
    loss=eps*(1/(arb('.96')-shift)+tr/g)/den
    loss3=eps*(1/arb('7.96')+tr3/g)/den
    assert loss<1
    h0=C(d)
    h1=h0*(1+half/d)
    h2=h0+h1/d
    u0=abs(8/d**2-1).upper()
    u1=abs(8/z**2-1).upper()
    assert (u0>u1 or u1>u0)
    U=u0 if u0>u1 else u1
    h3=(4*h0/d+U*h1)/4
    h3p=(4*(h1/d+h0/d**2)+16*h1/d**3+U*h2)/4
    drift=arb('.01')*(h2+h1)
    third=arb('.01')*(h3p**2+(3*h3/d)**2).sqrt()
    N=radial(d,H,3*(arb('.75')+z)/(2*H))
    # for F, error in b factor <=1.5|w|, integrated <=1.5/(D-z)
    F=radial(D,H,1+3*half/(D-z))
    tau=z/D
    WN=N[3]+(2/arb(3).sqrt())*N[2]/d+arb('.75')*N[1]
    WF=tau**3*F[3]+3*tau*F[2]/D+arb('.75')*tau*F[1]
    W=WN+WF+third+loss3*h3/arb(2).sqrt()
    DN=3*h0*((2+half/d)*(arb('.75')+z)/(2*H)+half/H+
           (arb('.75')+z)/(2*H*R))
    DF=C(D)*(((2*(1-(1-tau*tau).sqrt())).sqrt()+half/D)*(1+3*half/(D-z))+
              3*half/H+3*half/((D-z)*R))
    lo=C(a1)/arb(2).sqrt()*(1-loss**2).sqrt()-h0*loss-drift-DN-DF
    gap=lo-4*(2+9/(4*R**2)).sqrt()*W
    print(label,"radius",radius,"shift",shift,"loss",loss,"loss3",loss3,"W",W,
          "WN",WN,"WF",WF,"drift",lo,"gap",gap)
    return gap

ga=check('A',*map(arb,'21 2.95 3.1 30 .75 40'.split()))
gb=check('B',*map(arb,'23 3.8 3.86 40 .64 54'.split()))
assert ga>0 and gb>0
print("both dipole gaps proved")

