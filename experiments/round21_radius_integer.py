"""Independent, standard-library integer interval check for kR <= 5/2.

This variant computes the radial Gram entries from positive Hankel-square
polynomials, not from the complex Gram products in round21_radius.py.
The only divisions outside fixed-point arithmetic are exact fractions.
Run via experiments/run_remote.py on orbenchtest.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial as fac, prod

S = 1 << 512
a, b = F(5, 2), F(449, 100)
N, M = 48, 16


def demand(test, what):
    if not test:
        raise ArithmeticError(what)


class It:
    """Endpoints are integers in units 1/S."""
    __slots__ = ("l", "h")

    def __init__(self, l, h):
        self.l, self.h = l, h

    def __neg__(x):
        return It(-x.h, -x.l)

    def __add__(x, y):
        return It(x.l+y.l, x.h+y.h)

    def __sub__(x, y):
        return It(x.l-y.h, x.h-y.l)

    def __mul__(x, y):
        if isinstance(y, int):
            return It(x.l*y,x.h*y) if y>=0 else It(x.h*y,x.l*y)
        p,q,r,s = x.l*y.l, x.l*y.h, x.h*y.l, x.h*y.h
        return It(min(p,q,r,s)//S, -(-max(p,q,r,s)//S))

    def __truediv__(x, y):
        if isinstance(y, int) and y>0:
            return It(x.l//y,-(-x.h//y))
        demand(y.l>0, "positive divisor")
        return x * It(S*S//y.h, -(-S*S//y.l))

    def sq(x):
        l = 0 if x.l<=0<=x.h else min(x.l*x.l,x.h*x.h)
        return It(l//S,-(-max(x.l*x.l,x.h*x.h)//S))

    def mid(x):
        m = (x.l+x.h)//2
        return It(m,m)

    def gap(x):
        h = x.h-(x.l+x.h)//2
        return It(-h,h)


def en(l,h=None):
    if h is None:
        h=l
    return It(int((l*S)//1), int(-((-h*S)//1)))


zero, one = en(0), en(1)
tail = en(F(-1,10**9), F(1,10**9))


class Z:
    __slots__ = ("r","i")

    def __init__(self,r,i):
        self.r,self.i=r,i

    def __add__(x,y):
        return Z(x.r+y.r,x.i+y.i)

    def __sub__(x,y):
        return Z(x.r-y.r,x.i-y.i)

    def __mul__(x,y):
        if isinstance(y,Z):
            return Z(x.r*y.r-x.i*y.i,x.i*y.r+x.r*y.i)
        return Z(x.r*y,x.i*y)

    def dot(x,y):
        return x.r*y.r+x.i*y.i

    def sq(x):
        return x.r.sq()+x.i.sq()

    def rot(x):
        return Z(-x.i,x.r)


def trig(x):
    demand(-24*S<=x.l<=x.h<=24*S, "trig argument")
    u=x.mid()/32
    # Horner for exp(i u), with absolute remainder <= 1/30!.
    p=Z(one,zero)
    for j in range(29,0,-1):
        q=p.rot()*u
        p=Z(one+q.r/j,q.i/j)
    e=en(F(-1,fac(30)),F(1,fac(30)))
    p=p+Z(e,e)
    for _ in range(5):
        p=p*p
    return p+Z(x.gap(),x.gap())


def coeff():
    # sin,cos at a, total degree 150. Compute j,y by affine recurrences
    # at all rational corners before rounding the c_l's to dyadic intervals.
    sin=sum((-1)**(i//2)*a**i/fac(i) for i in range(1,151,2))
    cos=sum((-1)**(i//2)*a**i/fac(i) for i in range(0,151,2))
    e=a**151/fac(151)
    vals=[]
    for s in (sin-e,sin+e):
        for c in (cos-e,cos+e):
            j=[s/a,(s/a-c)/a]
            y=[-c/a,(-c/a-s)/a]
            for l in range(1,N-1):
                j.append((2*l+1)*j[-1]/a-j[-2])
                y.append((2*l+1)*y[-1]/a-y[-2])
            demand(y[0]>0>y[1]>y[2]/2 and a*a<10, "signs")
            demand(all(jj>0 and a*jj>yy for jj,yy in zip(j,y)), "positive weights")
            vals.append([(2*l+1)*jj/(a*jj-yy) for l,(jj,yy) in enumerate(zip(j,y))])
    z=trig(en(b))
    demand(z.i.l*S-b*z.r.h*S>0, "j_1(b)>0")
    return [en(min(v),max(v)) for v in zip(*vals)]


def tails():
    # e^b < 90, e^(2b)<8200, j_l/|h_l| < 1/2 beyond N.
    exp=sum(b**i/fac(i) for i in range(31))+2*b**31/fac(31)
    demand(exp<90 and 90**2<8200,"exp")
    demand(2*a**(2*N+1)<prod(range(1,2*N,2))*prod(range(1,2*N+2,2)),"small j")
    first=2*a*8200*(a/b)**(2*N)*(N*(N+1))**2
    r=(a/b)**2*F((N+2)**2,N**2)
    demand(r<1 and first/(1-r)<F(1,10**9),"Gram tail")
    first=2*a*90*(a*a/b)**M*M*(M+1)/prod(range(1,2*M,2))
    r=a*a/b*F(M+2,M*(2*M+1))
    demand(r<1 and first/(1-r)<F(1,10**9),"center tail")
    print("all tails < 1e-9")


def gram_poly(c):
    # S, U, UU, -Re M/t, -Im M, -H/t, DD as polynomials in t^2.
    p=[[zero for _ in range(N)] for i in range(7)]
    for l in range(N):
        L=l*(l+1)
        for j in range(l+1):
            f=c[l]*en(F(comb(2*j,j)*fac(l+j),fac(l-j)*4**j))
            for i,q in enumerate((1,L,L*L)):
                p[i][j]=p[i][j]+f*q
            if j:
                for i,q in enumerate((j,1,L*j),3):
                    p[i][j-1]=p[i][j-1]+f*q
                p[6][j-1]=p[6][j-1]+f*(L*j)/(j+1)
    return p


def horner(c,x):
    v=zero
    for y in reversed(c):
        v=v*x+y
    return v


tails()
C=coeff()
G=gram_poly(C)
E=(sum(C,zero)+tail)*29/16
center=Z(en(F(-1,2)),en(F(5,4)))


@lru_cache(maxsize=1024)
def radial(bounds):
    r=en(*bounds)
    t=one/r
    S0,U,V,d,e,h,P=[horner(p,t.sq()) for p in G]
    S0,U,V,P=S0+tail,U+tail,V+tail,P+tail
    m=Z(-(t*d)+tail,-e+tail)
    H=-(t*h)+tail
    rho,tau=U/S0,m*(one/S0)
    T,D=[Z(one,zero), Z(one,t)],[Z(zero,zero),Z(zero,-one)]
    for l in range(1,M-1):
        T.append(T[-2]+T[-1].rot()*t*(2*l+1))
        D.append(D[-2]+(D[-1]*t-T[-2]).rot()*(2*l+1))
    q=[z*c for z,c in zip(T,C)]
    j=[z*(l*(l+1)) for l,z in enumerate(q)]
    p=[z*c for z,c in zip(D,C)]
    return r,S0,U,rho,tau,V-U*rho,H-rho*m.r,P-m.sq()/S0,q,j,p


@lru_cache(maxsize=2048)
def angular(bounds):
    u=en(*bounds)
    m,w=u.mid(),u.gap()
    P,D=[one,m],[zero,one]
    for l in range(1,M-1):
        D.append(((P[-1]+m*D[-1])*(2*l+1)-D[-2]*l)/(l+1))
        P.append((m*P[-1]*(2*l+1)-P[-2]*l)/(l+1))
    for l in range(M):
        h=l*(l+1)//2
        P[l]=P[l]+w*h
        D[l]=D[l]+w*(h*(h-1)//2)
    return u,P,D


def pair(x,y):
    return sum((a*b for a,b in zip(x,y)),Z(tail,tail))


def test(rb,ub):
    r,S0,U,rho,tau,A,B,D,q,j,p=radial(rb)
    u,P,dP=angular(ub)
    z=trig(r*(u-one))
    v=z*r+center*pair(q,P)
    rest=E-v.sq()/S0
    if rest.h<0:
        return "value"
    w=(one-u)*(one+u)
    tangent=z.rot()*r.sq()+center*pair(q,dP)
    rest=rest-w*tangent.sq()*2/U
    if rest.h<0:
        return "tangent"
    x=z*Z(r*w,u*2)*r.sq()+center*pair(j,P)-v*rho
    y=z*Z(one,r*(u-one))*r.sq()+center*pair(p,P)-tau*v
    p0=x.sq()-rest*A
    p2=y.sq()-rest*D
    if p0.l>0 and p2.l>0:
        p1=x.dot(y)-rest*B
        if p1.l>=0:
            return "linear"
        if (p0*p2-p1.sq()).l>0:
            return "quadratic"
    return None


def split(bounds):
    l,h=bounds
    return (l,(l+h)/2),((l+h)/2,h)


def certify():
    S0=radial((b,b))[1]
    demand((E*S0*4).h<144*S, "r >= 12")
    print("scaled ceil(4 E S(b)*10^6)",-(-(E*S0*4).h*10**6//S),flush=True)
    stack=[((b,F(12)),(F(-1),F(1)),0)]
    ok=Counter()
    while stack:
        rb,ub,d=stack.pop()
        label=test(rb,ub)
        if label:
            ok[(d,label)]+=1
        else:
            demand(d<16, ("unresolved",rb,ub))
            for r in split(rb):
                for u in split(ub):
                    stack.append((r,u,d+1))
    for d in sorted({d for d,k in ok}):
        print(d,*(ok[d,k] for k in ["value","tangent","linear","quadratic"]))
    demand(sum(n*F(1,4**d) for (d,k),n in ok.items())==1,"coverage")
    print("certified",sum(ok.values()),"boxes")


if __name__=="__main__":
    certify()
