"""Simultaneous Cauchy moments on a single latitude table. See phases-1420.md."""
from flint import arb as A,ctx
from math import comb,prod
ctx.prec=440
R=131072
K=(1+A(1)/(4*R**2)).sqrt()
def arcsine(l):return A(0) if l%2 else A(comb(l,l//2))/(2**l)
def rhs(l,h):
    if h:return K**(l+1)*(arcsine(l)-arcsine(l+2))-A(1)/(2*R)
    return K**l*arcsine(l+1)-1


def times(P,t):return [y-t*x for y,x in zip([A(0)]+P,P+[A(0)])]
def omit(P,t):
    c=[P[-1]]
    for u in reversed(P[1:-1]):c.append(u+t*c[-1])
    return c[::-1]
def bracket(z):
    a=z.bessel_j(0)
    q=z.bessel_j(1)/a
    return a,(A(1)/2-z*q)/R,-z*(1+q*q)/R
def solve(n):
    pi=A.pi()
    target=[A(1)/2+A(449)/1000*(pi*i/n).cos() for i in range(n+1)]
    u=[(round(float(R*(1-t*t).sqrt()/pi-A(1)/4))+A(1)/4)*pi for t in target]
    C,S=[[rhs(l,h) for l in range(n+1)] for h in (0,1)]
    def moments(P):
        return [sum(a*b for a,b in zip(P,B)) for B in (C,S)]
    def read(u,proof=False):
        x=[(1-(z/R)**2).sqrt() for z in u]
        if proof:
            assert A(1)/20<x[-1] and x[0]<A(19)/20
            assert all(x[i]-x[i+1]>A('0.0001') for i in range(n))
        w=[A(1)]
        for t in x:w=times(w,t)
        f=[];d=[];mass=A(0);cross=[]
        for i,z in enumerate(u):
            p=omit(w,x[i])
            c,s=moments(p)
            assert c<0
            a,b,db=bracket(z)
            assert abs(a)>A('1e-6') and db<0
            f.append(b-s/c)
            d.append(db)
            if not proof:continue
            mass+=abs(c/(a*prod(x[i]-t for j,t in enumerate(x) if i!=j)))
            h=A(0)
            for j,t in enumerate(x):
                if i==j:continue
                dc,ds=moments(omit(p,t))
                h+=abs((ds*c-s*dc)/(c*c)*u[j]/(R**2*t))
            cross.append(h)
        return f,d,cross,mass
    for step in range(28):
        f,d,_,_=read(u)
        u=[(z-(y/v).atan()).mid() if step<4 else (z-y/v).mid() for z,y,v in zip(u,f,d)]
    f,d,_,_=read(u)
    r=A('1e-34')
    _,diag,cross,m=read([z+A(0,r) for z in u],True)
    norm=[abs(1-di/d0)+h/abs(d0) for di,d0,h in zip(diag,d,cross)]
    assert all(h<A('0.02') for h in norm)
    assert all(abs(y/v)<r/4 for y,v in zip(f,d))
    print('N',n,'TV',m.str(13),'rate',((m/A(R).sqrt()).log()/n).str(10),
          'qUpper',max(float(h.upper()) for h in norm),
          'box radius 1e-34 residual below 1/4 radius',flush=True)
for n in [8,16,24,32,40,48]:
    solve(n)
