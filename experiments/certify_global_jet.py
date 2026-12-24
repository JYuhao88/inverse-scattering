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


def bessel(n,x):
    # Taylor at the exact midpoint, with derivative bounded by 1 everywhere.
    # n=0,1. For x<=12 terms decrease after the sixth.
    center=x.mid()
    assert n in (0,1) and 0<center<=12
    term=(center/2)**n
    total=arb(0)
    for j in range(56):
        total+=term
        term=-term*(center/2)**2/((j+1)*(j+n+1))
    assert abs(term)<arb('1e-50')
    return total+arb(0,abs(term)+x.rad())


def incidence():
    # X and 4 Z considered jointly
    goal=arb('2.05')
    assert ((half**2/21+16*arb(1)/21**3).sqrt()*64/15)<goal
    j,h=bessel(0,arb(12)),bessel(1,arb(12))
    en=(12*((j/24-h)**2+(1+arb(1)/576)*j**2)).sqrt()
    m=256*(arb(2)/5)**2*(arb(3)/5)**3
    assert m<9
    tail=(arb(3).sqrt()*(1+arb(1)/24)*en)/(1-en/arb(12).sqrt())
    assert en<1 and tail<goal
    bound=arb(0)
    for n in range(11*128):
        x=1+arb(2*n+1,1)/256
        j,h=bessel(0,x),bessel(1,x)
        assert abs(j)<1
        # Use the upper endpoint of a nonnegative square.
        p=(x*((x/21)*h*h+16*(x/21)**3*j*j)).upper().sqrt()/(1-abs(j)).lower()
        assert p<goal,(n,p,j,h)
        if p>bound:
            bound=p
    print("Bessel u<=1, 1..12, >=12 proved",goal,"midrange max",bound,"tail",tail)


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
    return [C(r)*(b[j]*e+sum(comb(j,l)*b[j-l]*rising(l)**2*(2/H)**l
                            for l in range(1,j+1))) for j in range(4)]


def check(label,R,a0,a1,L,ell,B,g,loss,lower,ecap,wcap):
    d=a0-arb('.01')
    z=a1+arb('.01')
    D=2*R-z
    H=4*R*(R-z)
    beta=(ell/3).sqrt()
    top=1+B/L
    tr=beta*top
    assert beta*B<=26 and tr<arb('1.167') and (a0*a0-arb('1.04'))/ell>=g*g
    den=1-arb('.04')*(1/L+tr/g)
    assert den>0
    qs=arb('.04')*(1/arb('.96')+tr/g)/den
    ms=(arb(26)/arb('.96')+tr)*(26+arb('.08')/g)/den+2
    assert qs<loss and ms<780 and (1-loss**2).sqrt()>arb('.998')
    assert (1+loss)/(1-loss**2).sqrt()*780<850
    # uniform perturbation of plane cylinder value, gradient
    h0=C(d)
    h1=h0*(1+half/d)
    h2=h0+h1/d
    hess=h2
    # C3 in exact planar W, and its radial derivative (theta is physical angle)
    u0=abs(8/d**2-1).upper()
    u1=abs(8/z**2-1).upper()
    assert (u0>u1 or u1>u0)
    U=u0 if u0>u1 else u1
    h3=(4*h0/d+U*h1)/4
    h3p=(4*(h1/d+h0/d**2)+16*h1/d**3+U*h2)/4
    drift=arb('.01')*(hess+h1)
    third=arb('.01')*(h3p**2+(3*h3/d)**2).sqrt()
    N=radial(d,H,(arb('.75')+z)/(2*H))
    F=radial(D,H,arb(1))
    tau=z/D
    WN=N[3]+(2/arb(3).sqrt())*N[2]/d+arb('.75')*N[1]
    WF=tau**3*F[3]+3*tau*F[2]/D+arb('.75')*tau*F[1]
    W=WN+WF+third+loss*h3/arb(2).sqrt()
    # plane drift lower bound
    DN=h0*((2+half/d)*(arb('.75')+z)/(2*H)+half/H+
           (arb('.75')+z)/(2*H*R))
    DF=C(D)*((2*(1-(1-tau*tau).sqrt())).sqrt()+half/D+half/H+half/((D-z)*R))
    lo=C(a1)/arb(2).sqrt()*arb('.998')-h0*loss-drift-DN-DF
    # first angular projection of the far end
    v=z/(2*R)
    J=arb('.37') if label=='A' else arb('.035')
    for i in range(80):
        a=a0+(a1-a0)*arb(2*i+1,1)/160
        assert abs(bessel(1,a))<J
    far=C(2*R)*arb(2).sqrt()*J+C(D)*(half/(D-z)+1/(8*D)+
              v/(1+(1-v).sqrt())+arb('.01')+z*z/(2*D))
    e=loss*h0+arb('.01')*h1+N[0]+far+loss*C(D)
    frame=((1+1/(4*R**2))*ecap**2+16*wcap**2).sqrt()
    gain=R.sqrt()*(lower-frame)/arb('2.05')-ecap
    print(label,"q-loss",qs,"leak",ms,"value",e,"W",W,"components",
          WN,WF,third,loss*h3/arb(2).sqrt(),"drift",lo,"frame",frame,"gain",gain)
    assert e<ecap and W<wcap and lo>lower and gain>arb('.01')
    assert 780*(h0+C(D))<750 and 780*h3/arb(2).sqrt()<180
    assert C(a0)/arb(2).sqrt()*850+h0*780<1050
    assert (arb('1.001')*750+4*180+1050)/arb('2.05')<1250


incidence()
for label,params in [('A','21 2.95 3.1 30 .75 40 3.19 .06 .40 .21 .044'),
                     ('B','23 3.80 3.86 40 .64 54 4.56 .053 .375 .15 .044')]:
    check(label,*map(arb,params.split()))
print("all bounds proved")

