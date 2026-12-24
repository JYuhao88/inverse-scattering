"""First azimuthal harmonic and true chamber pressure diagnostic, k=1.
Floating-point exploratory experiment. Launch with run_remote.py on DevCloud.
"""
import os
for var in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","MKL_NUM_THREADS"):
    os.environ[var]="1"
from types import SimpleNamespace
from functools import lru_cache
import numpy as np
from scipy import linalg as la, special as sp, optimize as opt
from spectral_torus import eblock, coordinates
from torus_pair import normalized_layer, rule, incident
from joint_torus import guard

def row(name,*args):
    print(name,*("%.10g"%x for x in args),flush=True)

def first(x,y,steps,speed=None):
    """cos(phi) Fourier multiplier. Kress singular quadrature on equal curves."""
    n=len(y)
    h=abs(x[:,None]-y[None,:])**2
    L=2*np.sqrt(x.real[:,None]*y.real[None,:])
    s,w=rule(steps)
    z=np.zeros_like(h,dtype=complex)
    if speed is None:
        for t,v in zip(s,w):
            r=np.sqrt(h+L**2*t)
            z+=v*(1-2*t)*np.exp(1j*r)/r
        return L*z/n
    i=np.arange(n)
    m=h/(h+L**2)
    m[i,i]=1.
    D=np.sqrt(h+L**2)/L
    A=(1+2*h/L**2)/D*sp.ellipkm1(m)-2*D*sp.ellipe(1-m)
    A[i,i]=np.log(4*L[i,i]/speed)-2
    for t,v in zip(s,w):
        r=np.sqrt(h+L**2*t)
        z+=v*(1-2*t)*np.expm1(1j*r)/r
    C=np.zeros_like(h)
    for j in range(steps//2):
        a=np.pi*(j+.5)/steps
        u=h*(np.sin(a)/L)**2
        C+=(1+2*u)*np.cos(np.sqrt(h)*np.cos(a))/np.sqrt(1+u)
    C*=2/steps
    lag=(i[:,None]-i[None,:])%n
    chord=abs(-np.expm1(2j*np.pi*i/n))
    chord[0]=1.
    p=-.5/np.maximum(1.,abs(np.fft.fftfreq(n)*n))
    p[0]=0.
    return (A+L*z+C*(np.log(chord)-np.fft.fft(p).real)[lag])/n

def adjust(z,p):
    for j in range(10):
        b,T=eblock(z,p)
        H=T[:,[1,5,6]]
        if la.norm(b)<2.e-10:
            return la.svdvals(H)[-1],la.norm(b)
        z[[1,5,6]]-=la.solve(H,b)
    raise ValueError("not converged")

def seed(a,R,tilt=0.,skew=0.):
    b=opt.brentq(lambda r:sp.j1(a)*sp.y1(r)-sp.y1(a)*sp.j1(r),a+2.8,a+3.8)
    z=np.zeros(13)
    z[:3]=R,np.log(b/a),a
    z[[3,7,9,11]]=skew*np.array([1.,.6,.3,.2])
    z[[4,8,10]]=tilt*np.array([.23,1.,-.13])
    return z

def matrices(z,p):
    sig,err=adjust(z,p)
    b,T,G,_,F,val,X=eblock(z,p,True)
    n,s=p.n,p.steps
    (x,y),(a,b),_,_=coordinates(z,[0.,1.],n)
    if guard(z,z[1])[0]<=0 or min(x.real.min(),y.real.min())<.01:
        raise ValueError("bad walls")
    I=normalized_layer(x,x,s,abs(a))
    O=normalized_layer(y,y,s,abs(b))
    K=first(x,x,s,abs(a))
    Y=normalized_layer(y,x,s)[0]
    Z=first(y,x,s)
    P=la.solve(I.T,Y.T).T
    V=la.solve(K.T,Z.T).T
    source=np.array([z[0]+0j])
    def probe(q):
        W,Wr,_=normalized_layer(q,source,s)
        return Wr-W/(2*q.real[:,None])
    residual=la.norm(V@probe(x)-probe(y))/la.norm(probe(y))
    def normals(g,t,f):
        return f*((g/abs(g)**2)[:,None])
    def part(g,f):
        return g[:,None]*f/(abs(g)[:,None]**2)
    def unit(h):
        return np.sqrt(abs(b))[:,None]*h
    U=unit(V@part(a,F).real-part(b,G).real)
    W=unit(P@part(a,F).imag-part(b,G).imag)
    R=np.vstack([U,W])
    B=G/np.sqrt(abs(b))[:,None]
    A=la.cholesky(B.T@B)
    sv=la.svd(R@la.inv(A),full_matrices=False)
    c=la.solve(A,sv[2][-1].conj())
    d=la.svdvals(np.c_[c.real,c.imag])
    q=la.solve(O,incident(y))/np.sqrt(abs(b))
    t=la.lstsq(B,q)[0]
    diag=[sig,err,np.linalg.cond(I),np.linalg.cond(K),np.linalg.cond(O),residual,
          *sv[1][::-1],d[1]/d[0],la.norm(U@c),la.norm(W@c),
          la.norm(q-B@t)/la.norm(q),la.norm(R@t)/la.norm(q),
          la.norm(P@incident(x)-incident(y))/la.norm(incident(y))]
    return diag,R,B,q

if __name__=="__main__":
    print("order a R ell c_real c_imag safety axis sig err cond0 cond1 condO probe min max ratio radial axial purePressure pureProjected pureTrace")
    for a in [2.8,3.4,4.2,5.,6.5,8.,10.,12.]:
        for R in [a+4.,a+6.,2*a+9.,3*a+9.]:
            for l,n in [(8,64),(13,112)]:
                p=SimpleNamespace(n=n,l=l,m=l,steps=n+48)
                z=seed(a,R)
                try:
                    diag,_,_,_=matrices(z,p)
                    row("data",l,a,R,z[1],*z[5:7],*guard(z,z[1]),*diag)
                except (ValueError,ArithmeticError) as problem:
                    print("skip",l,a,R,str(problem),flush=True)
