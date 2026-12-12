"""Two-margin interval interpolation. Uses projections of round 15."""
from certify_measure_screen import *
from math import pi
import sys
from flint import acb_mat
from time import perf_counter

def disk(d):
    return acb(arb(0,1)*d,arb(0,1)*d)


A,D=angular(N,J)
Z,_=angular(L,JQ,True)
nq=len(Z[0])
n=J+nq
base=angular_energy(A)+angular_energy(D)
zero=[arb(0)]*nq
def whole(U):
    return [u+zero for u in U]
X=whole(A)
Y=whole(D)
Z=[[arb(0)]*J+z for z in Z]
J0=Z[0]
mass=np.array([-1.]*J+[1.]*nq)
Qrow=[sum(q[i]*u[i] for i in range(L))+disk(eq) for u in zip(*Z)]
def qbounds():
    # Rotate the incidence with y fixed.  z=d·y obeys z''=-z,
    # 0<=z'^2<=1-z^2. The second derivative is affine in z'^2.
    leg=[acb_poly([1]),acb_poly([0,1])]
    for i in range(1,L-1):
        leg.append((leg[1]*(2*i+1)*leg[-1]-i*leg[-2])*arb(Q(1,i+1)))
    f=sum((v*u for v,u in zip(leg,q)),acb_poly([]))
    g=f.derivative()
    h=g.derivative()
    assert 2*L**2*eq<arb(".0001")
    out=[arb(0)]*3
    for i in range(1024):
        z=arb(Q(2*i-1023,1024),Q(1,1024))
        e=(1-z*z).nonnegative_part()
        x,y,w=f(z),g(z),h(z)
        bounds=[abs(x),abs(y)*e.sqrt(),max(abs(-z*y).upper(),abs(e*w-z*y).upper())]
        out=[max(a,b.upper()) for a,b in zip(out,bounds)]
    return [a+arb(".0001") for a in out]


Qmax=qbounds()
T0=arb_mat([list(row)+zero for row in base.tolist()]+[[arb(0)]*n for _ in zero])
degree=24


def trig(theta):
    t,e=theta.cos(),theta.sin()
    a,d,h=[arb(1),t],[arb(0),-e],[arb(0),-t]
    for i in range(1,degree-1):
        a.append(((2*i+1)*t*a[i]-i*a[i-1])/(i+1))
        d.append(((2*i+1)*(t*d[i]-e*a[i])-i*d[i-1])/(i+1))
        h.append(((2*i+1)*(t*h[i]-2*e*d[i]-t*a[i])-i*h[i-1])/(i+1))
    return t,e,a,d,h


def trues(theta):
    t,e,a,d,h=trig(theta)
    R=[[z-t0*u+d0*v/arb(l*(l+1)//2).sqrt() for z,u,v in zip(Z[l],X[l],Y[l])]
       for l,(t0,d0) in enumerate(zip(a[:L],d[:L])) if l]
    w=[b[l]/max(arb(Q(1,8)),(1-a[l]**2-d[l]**2/(l*(l+1)//2)).upper())
       for l in range(2,L)]
    T=T0+arb_mat(R[1:]).transpose()*arb_mat([[u*wi for u in row] for row,wi in zip(R[1:],w)])
    E=np.stack([mass,np.array([float(x) for x in R[0]])],axis=1)
    return T,R[0],E,np.linalg.qr(E)


def sdot(x,y):
    return sum(a*b for a,b in zip(x,y))


def radial(r):
    x=1/r
    u=[f(x) for f in g]
    v=[-x*x*f.derivative()(x) for f in g]
    w=[2*x**3*f.derivative()(x)+x**4*f.derivative().derivative()(x) for f in g]
    P=[a(x)+disk(ep) for a in px]+[disk(ep)]*nq
    Pt=[a(x)+disk(ep*(N+1)) for a in tx]+[disk(ep*(N+1))]*nq
    return u,v,w,P,Pt


def channels(r,th):
    u,v,w,_,_=radial(r)
    t,e,a,d,h=trig(th)
    theta=I*K*(t-1)
    phase=-(r*theta).exp()
    f=phase-sdot(u,a)+disk(ef)
    fr=theta*phase-sdot(v,a)+disk(ef)
    fa=-I*K*r*e*phase-sdot(u,d)+disk(ef)
    frr=theta**2*phase-sdot(w,a)+disk(ef)
    faa=(-I*K*r*t-(K*r*e)**2)*phase-sdot(u,h)+disk(ef)
    fra=-I*K*e*(1+r*theta)*phase-sdot(v,d)+disk(ef)
    return f,fr,fa,frr,faa,fra


def realouter(a,b):
    return arb_mat([[z.real for z in a]]).transpose()*arb_mat([[z.real for z in b]])+arb_mat(
        [[z.imag for z in a]]).transpose()*arb_mat([[z.imag for z in b]])


def gramcheck(M,R,E,ortho):
    # M: real symmetric incl. already subtracted target margin.
    def project(A):
        A=A-U@(U.T@A)
        return A-(A@U)@U.T
    U,r=ortho
    lo=M
    assert n<128 and int(lo.max())<1<<36 and int(lo.min())>-(1<<36)
    lower=lo/B
    G0=lower-.0003
    H=G0.copy()
    for _ in range(26):
        e,v=np.linalg.eigh(project(H))
        Z=(v*np.maximum(-e,0))@v.T
        C=H+Z
        if (G0-C).min()>-.00015:
            P=C@U
            D0=(P-U@(U.T@P)*.5)@np.linalg.inv(r.T)
            L0=v[:,e>0]*np.sqrt(e[e>0])
            R0=np.rint(L0*B).astype(np.int64)
            B0=np.rint(D0*B).astype(np.int64)
            E0=np.rint(E*B).astype(np.int64)
            if any(int(a.max(initial=0))>=1<<27 or int(a.min(initial=0))<=-(1<<27)
                   for a in (R0,B0,E0)):
                return False
            if int((lo*B-R0@R0.T-E0@B0.T-B0@E0.T).min())>80*B:
                assert all(abs(u-arb(Q(int(v),B)))<arb(Q(1,B)) for u,v in zip(R,E0[:,1]))
                return True
        H+=np.minimum(2*C-H,G0)-C
    return False



def quant(z):
    a=np.rint(np.array([complex(u) for u in z]).view(float)*B).astype(np.int64).reshape(-1,2)
    assert np.max(np.abs(a))<1<<27
    assert all(abs(u-acb(arb(Q(int(a0),B)),arb(Q(int(a1),B))))<arb(Q(1,1<<19))
               for u,(a0,a1) in zip(z,a))
    return a


qint=quant([a.conjugate() for a in Qrow])
counts=Counter()


@lru_cache(640)
def angular_node(i):
    t=K*arb(i)
    mat,R,E,ortho=trues(t)
    return t,intlower(mat),R,E,ortho


@lru_cache(180)
def radial_node(j):
    r=arb(j)
    return r,radial(r)


@lru_cache(30000)
def checked(j,i,tol,lam):
    r,(u,_,_,P,Pt)=radial_node(j)
    th,ti,R,E,ortho=angular_node(i)
    t,e,a,d,h=trig(th)
    phase=-(I*K*(t-1)*r).exp()
    f=phase-sdot(u,a)+disk(ef)
    z=quant([-I*p0/f for p0 in P])
    # Each linear form has complex error <2^-19 per entry, and
    # |rounded component| <32. The outer error is <0.0002.
    cross=z@qint.T
    lo=ti+(-(cross+cross.T)//(2*B))-(tol+2)*B//10000-1
    if lam:
        d0=(I*K*r*e*phase+sdot(u,d)+disk(ef))/f
        h=quant([arb(lam).sqrt()*(d0*pj-tj) for pj,tj in zip(P,Pt)])
        lo+=h@h.T//B-2*B//10000-1
    counts['nodes']+=1
    return gramcheck(lo,R,E,ortho)


ep2=arb(1500*(N+1)**3*Q(1,2)**N)/(4*K)


@lru_cache(480)
def scores(u,v):
    r=arb((u+v)/2,(v-u)/2)
    x=1/r
    return [max([abs(z).upper() for z in row])+ep2 for row in
          ([a(x) for a in px],[-x*x*a.derivative()(x) for a in px],
           [2*x**3*a.derivative()(x)+x**4*a.derivative().derivative()(x) for a in px],
           [-x*x*a.derivative()(x) for a in tx])]


def deriv(u,v,a,d):
    r=arb((u+v)/2,(v-u)/2)
    th=K*arb((a+d)/2,(d-a)/2)
    f,fr,fa,frr,faa,fra=channels(r,th)
    p0,p1,p2,pt=scores(u,v)
    q0,q1,q2=Qmax
    f0=abs(f).lower()
    if not f0>0:
        return None
    ir=abs(fr)/f0
    ia=abs(fa)/f0
    rr=q0*(p2+2*p1*ir+p0*(2*ir**2+abs(frr)/f0))/f0
    aa=p0*(q2+2*q1*ia+q0*(2*ia**2+abs(faa)/f0))/f0
    ur=p0*abs(fra/f-fr*fa/(f*f))+ia*p1+pt
    ua=p0*abs(faa/f-fa*fa/(f*f))
    return rr.upper(),aa.upper(),ur.upper(),ua.upper()


def certify(u,v,a,d,depth):
    assert depth<27,(u,v,a,d)
    # One-dimensional second derivative bounds, applied successively.
    m=deriv(u,v,a,d)
    if m:
        dr=(m[0]*(v-u)**2/8).upper()
        da=(m[1]*K**2*(d-a)**2/8).upper()
        e=dr+da
        lam=Q(0)
        for lam in ([Q(0),Q(1,4),Q(1)] if depth>7 else [Q(0)]):
            er=dr+lam*m[2]**2*(v-u)**2/2
            ea=da+lam*m[3]**2*K**2*(d-a)**2/2
            if er+ea<arb("0.10"):
                tol=next(t for t in [5,10,20,40,80,160,320,550,1000]
                            if er+ea<arb(Q(t,10000)))
                if all(checked(j,i,tol,lam) for j in (u,v) for i in (a,d)):
                    counts['leaves']+=1
                    counts['depth']=max(counts['depth'],depth)
                    counts['gradient']+=int(lam!=0)
                    return 1
        by_r=dr>da
    else:
        by_r=(v-u)>6*(d-a)
    if by_r:
        mid=(u+v)/2
        return certify(u,mid,a,d,depth+1)+certify(mid,v,a,d,depth+1)
    mid=(a+d)/2
    return certify(u,v,a,mid,depth+1)+certify(u,v,mid,d,depth+1)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    start=perf_counter()
    print("q bounds",Qmax,flush=True)
    for sign in (1,-1):
        a,d=(Q(0),Q(203,2000)) if sign==1 else (Q(1797,2000),Q(1))
        assert (K*Q(203,2000)).cos()<arb(Q(19,20))
        points=[Q(6),Q(5),Q(4),Q(15,4),Q(7,2),Q(10,3)] if sign==1 else [Q(5),Q(4),Q(15,4),Q(7,2),Q(10,3)]
        for u,v in zip(points[1:],points):
            counts.clear()
            certify(u,v,a,d,0)
            print("pass",sign,u,v,dict(counts),"s",round(perf_counter()-start,2),flush=True)
    print("PASS all requested residual caps")
