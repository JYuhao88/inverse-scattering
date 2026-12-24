"""Round 1494. Branch-split spherical energy and cylinder contacts. Use python-flint on orbenchtest.
The geometric and tail estimates are in fold-1494.md and angled-1489.md.
"""
from collections import Counter
from functools import lru_cache
from flint import arb, acb, ctx, fmpq as Q
from sys import argv
ctx.prec=900
I=acb(0,1)
N=66
a=Q(argv[1]) if len(argv)>1 else Q(12,5)
R=Q(4)
UP,DOWN=Q(51,10),Q(56,10)
err=Q(1,10**10)
eps=arb(0,err)
ec=acb(eps,eps)
def need(x,label):
    if not x: raise ValueError(label)

def coeff(al):
    A=arb(a)
    j=[A.sin()/A,(A.sin()/A-A.cos())/A]
    y=[-A.cos()/A,(-A.cos()/A-A.sin())/A]
    for l in range(1,N-1):
        j.append((2*l+1)*j[-1]/A-j[-2])
        y.append((2*l+1)*y[-1]/A-y[-2])
    need(a*a<10 and a<arb.pi() and a<R and al>0,"regular signs")
    need(y[-1]<y[-2]<0 and 2*N+1>2*a,"Neumann recurrence")
    need(all(j[l]>0 and al*j[l]-y[l]>0 for l in range(N)),"weights")
    u=Q(1)
    for l in range(N): u*=a*a/((2*l+1)*(2*l+3))
    need(a*u<Q(1,2) and a*a<(2*N+1)**2 and arb(8).exp()<3000,"tail hypothesis")
    # For l>=N, 0 < j_l/(-y_l) < 1/2.  D_l>D0; y'_l/y_l<D0.
    # Thus 0 <= delta*j_l*(-y_l) <= 1/2 by Wronskian.
    need(3*a*u<1 and (a<3) and (1-(N+1)/A < A.cos()/A.sin()-1/A), "tail comparison")
    E0=20*a*3000*(a/R)**(2*N)*(N*(N+1))**2
    ratio=(a/R)**2*Q((N+2)**2,N**2)
    need(ratio<1 and E0/(1-ratio)<err,"tail")
    print("alpha",al,"tail",arb(E0/(1-ratio)).str(8),flush=True)
    delta=[arb(0)]
    for l in range(1,N):
        delta.append(A*A/2*(j[l-1]/j[l]-l/A-A.cos()/A.sin()))
    weights=[]; factors=[]
    for l,(v,w,beta) in enumerate(zip(j,y,delta)):
        wt=al-w/v-beta*(v*v+w*w)
        f=acb(-1,arb(al))/2-I*beta*v*acb(v,-w)
        need(wt>0 and beta>=0 and 0<al<=5,"folded coefficient")
        weights.append((2*l+1)/wt)
        factors.append(f)
    return weights,factors

def box(x):
    return arb(sum(x)/2,(x[1]-x[0])/2)

def sq(z):
    return z.real**2+z.imag**2

def inner(z,w):
    return z*w.conjugate()

def split(x):
    return ((x[0],sum(x)/2),(sum(x)/2,x[1]))

@lru_cache(maxsize=2048)
def radial(rb):
    r=box(rb)
    t=1/r
    T=[acb(1),1+I*t]
    W=[acb(0),-I*t*t]
    for l in range(1,N-1):
        T.append(T[-2]+I*(2*l+1)*t*T[-1])
        W.append(W[-2]+I*(2*l+1)*t*(W[-1]-t*T[-2]))
    S,LG,LL,WW,LWW,WV,LWV=eps,eps,eps,eps,eps,ec,ec
    vals=[]
    for l,(c,g,w) in enumerate(zip(C,T,W)):
        h=l*(l+1)
        A,B,D=c*sq(g),c*sq(w),c*inner(w,g)
        S+=A; LG+=h*A; LL+=h*h*A
        WW+=B; LWW+=h*B
        WV+=D; LWV+=h*D
        vals.append((factors[l]*c*g,factors[l]*c*w))
    if not S>0: return None
    b=WV/S
    c=LG*t*t/S
    H=(WW-sq(WV)/S,t*t*(LWV-b*LG),t**4*(LL-LG**2/S),
       t*t*LG/2,t*t*LWV/2,t*t*LWW/2,t**4*(LL-2*LG)/8)
    return r,t,S,b,c,H,vals

@lru_cache(maxsize=4096)
def angular(tb):
    # angle from the incidence direction, in units of pi
    u=arb.pi()*box(tb)
    z,s=u.cos(),u.sin()
    centre=arb.pi()*(sum(tb)/2)
    mid=centre.cos()
    dz=arb.pi()*arb(0,(tb[1]-tb[0])/2)
    P=[arb(1),mid]; D=[arb(0),arb(1)]
    for l in range(1,N-1):
        D.append(((2*l+1)*(P[-1]+mid*D[-1])-l*D[-2])/(l+1))
        P.append(((2*l+1)*mid*P[-1]-l*P[-2])/(l+1))
    for l in range(N):
        h=l*(l+1)//2
        P[l]+=h*dz
        D[l]+=h*(h-1)//2*dz
    return z,s,P,D

def gram(x,y,H):
    aa,ab,bb,cc,dc,dd,ee=H
    return (x[0]*(aa*y[0].conjugate()+ab*y[1].conjugate())+
            x[1]*(ab.conjugate()*y[0].conjugate()+bb*y[1].conjugate())+
            x[2]*(cc*y[2].conjugate()+dc.conjugate()*y[3].conjugate())+
            x[3]*(dc*y[2].conjugate()+dd*y[3].conjugate())+
            x[4]*ee*y[4].conjugate())

def trial(rb,tb,mode):
    z,s,P,D=angular(tb)
    side=mode=='side'
    if side:
        if box(rb)*s<R: return "region"
    elif mode=='up':
        if -box(rb)*z<UP: return "region"
    else:
        if box(rb)*z<DOWN: return "region"
    data=radial(rb)
    if data is None: return None
    r,t,S,b,c,H,vals=data
    if r**2>4*E*S: return "far"
    v0,w0,l0,v1,w1=ec,ec,ec,ec,ec
    for l,((g,w),j,d) in enumerate(zip(vals,P,D)):
        gj=g*j
        v0+=gj
        w0+=w*j
        l0+=l*(l+1)*gj
        v1+=g*d
        w1+=w*d
    ep=r*(I*r*(z-1)).exp()
    val=ep+f*v0
    cost=E-sq(val)/S
    if cost<0: return "value"
    h0=f*w0-b*val-(I-t)*ep
    h1=t*s*f*v1
    hd=I*ep+z*h0+s*h1
    hp=s*h0-z*h1
    zero=acb(0)
    axial=(acb(z),zero,acb(s),zero,zero)
    trans=(acb(s),zero,acb(-z),zero,zero)
    if side:
        T,Y=hd,hp
        u,y=axial,trans
    else:
        sig=1 if mode=='down' else -1
        T,Y=hp,sig*hd
        u,y=trans,tuple(sig*j for j in axial)
    S2=gram(u,u,H).real
    if not S2>0: return None
    cost-=sq(T)/S2
    if cost<0: return "tangent"
    # -dd on the cylinder, +dd on its ends
    sign=-1 if side else 1
    x=tuple(sign*acb(j) for j in ((1-3*z*z)*t,(3*z*z-1)/2,2*z*s*(I-2*t),2*z*s,s*s))
    X=-sign*s*s*ep+x[0]*h0+x[1]*(f*t*t*l0-c*val)+x[2]*h1+x[3]*(t*s*f*w1)+x[4]*(t*t*f*(z*v1-l0/2))
    xu,yu=gram(x,u,H),gram(y,u,H)
    X-=xu*T/S2
    Y-=yu*T/S2
    XX=gram(x,x,H).real-sq(xu)/S2
    YY=gram(y,y,H).real-sq(yu)/S2
    XY=(gram(x,y,H)-inner(xu,yu)/S2).real
    l0,l2=sq(X)-cost*XX,sq(Y)-cost*YY
    l1=inner(X,Y).real-cost*XY
    if l0>0 and l2>0:
        if l1>=0: return "linear"
        if l0*l2>l1*l1: return "quadratic"
    return None

def certify(mode,alpha):
    global E,C,f,factors
    ctx.prec=900
    C,factors=coeff(alpha)
    ctx.prec=90
    radial.cache_clear()
    angular.cache_clear()
    f=arb(1)
    E=(sum(C)+eps)*(1+alpha**2)/4
    cap=Q(24)
    S=radial((R,R))[2]
    print("a",a,"mode",mode,"E",E.str(8),"4ES",(4*E*S).str(8),flush=True)
    need(4*E*S<cap**2,"all larger radii")
    regions=[((R,cap),(Q(0),Q(1)),0)]
    counts=Counter()
    while regions:
        rb,tb,n=regions.pop()
        result=trial(rb,tb,mode)
        if result:
            counts[result]+=1
            if sum(counts.values())%50000==0: print(counts,flush=True)
        elif n>42:
            print("INCONCLUSIVE",mode,rb,tb,counts,flush=True)
            return False
        elif rb[1]-rb[0]>15*(tb[1]-tb[0]):
            regions.extend((x,tb,n+1) for x in split(rb))
        else:
            regions.extend((rb,y,n+1) for y in split(tb))
    print("certified",mode,counts,flush=True)
    return True

if __name__=="__main__":
    print("radius",R,"up",UP,"down",DOWN,"N",N,"tail errors",err,flush=True)
    cases=[("side",Q(8,5)),("down",Q(13,5)),("up",Q(13,5))]
    ok=[certify(key,al) for key,al in cases]
    need(all(ok),"unresolved rectangles")
    print("ALL CONTACT REGIONS EXCLUDED")


