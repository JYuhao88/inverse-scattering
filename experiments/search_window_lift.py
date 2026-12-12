"""Exploratory two-angle moment lift."""
import os
os.environ["OPENBLAS_NUM_THREADS"] = "1"
os.environ["OMP_NUM_THREADS"] = "1"
import argparse
from pathlib import Path
from time import perf_counter

import numpy as np
from scipy.special import spherical_jn as jn, spherical_yn as yn
k = np.pi
l = np.arange(54)
h = jn(l,k)+1j*yn(l,k)
q = (2*l+1)*(1j)**l*(-1j)/(k*h)
b = (2*l+1)/(4*k*k*abs(h)**2)


def moments(t):
    a,d = np.empty(len(l)),np.empty(len(l))
    a[:2],d[:2] = [1,t],[0,1]
    for n in range(1,len(l)-1):
        a[n+1] = ((2*n+1)*t*a[n]-n*a[n-1])/(n+1)
        d[n+1] = ((2*n+1)*(a[n]+t*d[n])-n*d[n-1])/(n+1)
    return a,d

from scipy.special import lpmv
from math import factorial


def lam(n,m):
    c=np.r_[np.arange(1,m+1),np.arange(m+1,0,-1)]
    v=np.correlate(c,c,mode='full')[2*m:]/(c@c)
    return v[:n]


def lift(N=20,mx=8,nt=44,na=20):
    th=np.arange(nt)*2*k/nt
    u=np.cos(th)
    v=np.arange(na//2+1)*2*k/na
    kt=lam(N,(nt-N)//2)
    ka=lam(mx+1,(na-mx-1)//2)
    assert len(kt)==N and len(ka)==mx+1
    t,m=np.array([(a,j) for a in range(N) for j in range(min(a,mx)+1)]).T
    norm=np.array([np.sqrt(2*factorial(a-j)/factorial(a+j)) if j else 1.
                   for a,j in zip(t,m)])
    rows=(norm[:,None]*lpmv(m[:,None],t[:,None],u)*
          np.where(th>k,-1,1)**m[:,None])
    co=np.fft.rfft(rows,axis=1)
    co[:,N:]=0
    co[:,:N]/=kt
    out=np.fft.irfft(co,axis=1)[:,:nt//2+1]
    az=np.cos(m[:,None]*v)/ka[m,None]
    L=(out[:,:,None]*az[:,None,:]).reshape(len(t),-1)
    T=(L.T*b[t])@L
    return L,T,t,m,norm


def matrix(r,t,prep):
    L,T,n,m,norm=prep
    a=(2*l+1)/h
    j=jn(l,k*r)+1j*yn(l,k*r)
    dj=k*(jn(l,k*r,True)+1j*yn(l,k*r,True))
    basis=a*(1j)**l*jn(l,k)
    p=a/(4*k)
    e=np.sqrt(1-t*t)
    X,Y=moments(t)
    inc=np.exp(1j*k*r*t)
    F=inc-(j*basis)@X
    Fr=1j*k*t*inc-(dj*basis)@X
    Fl=(-2j*k*r*t-(k*r*e)**2)*inc+(j*l*(l+1)*basis)@X
    Fd=e*(1j*k*r*inc-(j*basis)@Y)
    P=((j*p)[n]*(m==0))@L
    Pr=((dj*p)[n]*(m==0))@L
    Pl=(-(j*p)[n]*(m==0)*n*(n+1))@L
    Pd=(-(j*p)[n]*(m==1)*np.sqrt(n*(n+1)/2))@L
    Q=(q[n]*norm*lpmv(m,n,t))@L
    V,W,U=Fr*P-F*Pr,Fl*P-F*Pl,Fd*P-F*Pd
    H=-np.imag(np.conj(F)*np.outer(P,Q))
    G=T*abs(F)**2+(H+H.T)/2
    H=np.outer(W,V.conj())
    return G,(H+H.T)/2,U



def constrained(G,H,U,penalty=.0):
    # Project onto matrices positive semidefinite on the gradient kernel,
    # allowing the two arbitrary gradient multipliers and second-order terms.
    C=np.stack([U.real,U.imag],axis=1)
    E,R=np.linalg.qr(C)
    def project(X):
        Y=X-E@(E.T@X)
        return Y-(Y@E)@E.T
    Y1=project(H.real)
    Y2=project(H.imag)
    # Keep the equality Im(W*bar V)=0 but allow Re(W*bar V)>=0.
    M=np.stack([Y1.ravel(),Y2.ravel()])
    J=np.linalg.pinv(M@M.T)
    D=G-.005-penalty*H.imag
    X=D.copy()
    for step in range(18):
        e,v=np.linalg.eigh(project(X))
        V=v[:,e<0]
        Z=(V*(-e[e<0]))@V.T
        # Z corrects the projection onto PSD. A second order constraint can
        # absorb the component in the opposite signed direction.
        a,b=J@(-M@Z.ravel())
        if a<0:
            a=0
            b=-(Y2*Z).sum()/(Y2*Y2).sum()
        Y=X+Z+a*Y1+b*Y2
        if (D-Y).min()>-0.001:
            # Recover an explicit certificate candidate: a>=0, beta free,
            # G-a*ReH-beta*ImH-C@B.T-B@C.T = L@L.T + positive entries.
            Q=Y-a*H.real-b*H.imag
            L=v[:,e>0]*np.sqrt(e[e>0])
            P=Q@E
            B=(P-E@(E.T@P)*.5)@np.linalg.inv(R.T)
            beta=penalty+b
            margin=np.min(G-a*H.real-beta*H.imag-C@B.T-B@C.T-L@L.T)
            if margin>.004:
                return dict(iteration=step+1,alpha=a,beta=beta,
                            gradient=B,gram=L,margin=margin)
        X+=np.minimum(2*Y-X,D)-Y
    return None


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--save",type=Path,help="optional directory for floating candidates")
    parser.add_argument("--full",action="store_true",help="also check the 377-column lift")
    parser.add_argument("--broad",action="store_true",help="include 14 by 41 coarse test grid")
    args=parser.parse_args()
    if args.save:
        args.save.mkdir(exist_ok=True,parents=True)
    grid=[(15,5,32,12),(15,5,38,16)]
    if args.full:
        grid.append((22,9,56,24))
    angles=(.6,.7,.8,.875,.925,.95,.975,.99,.995,.999,1)
    print("angles",angles,flush=True)
    for opts in grid:
        start=perf_counter()
        prep=lift(*opts)
        size=len(prep[1])
        print("dimensions",opts,size,flush=True)
        mins=[]
        for r in (2,2.05,2.125,2.25):
            codes=[]
            for t in angles:
                G,H,U=matrix(r,t,prep)
                w=None
                for a in (.2,.5,1.,.05,2.):
                    w=constrained(G,H,U,a)
                    if w is not None:
                        break
                codes.append(w["iteration"] if w else 0)
                if w:
                    mins.append(w["margin"])
                    if args.save:
                        np.savez_compressed(args.save/f"witness-{size}-{r}-{t}.npz",
                                            opts=opts,r=r,t=t,**w)
            print("r",r,"iterations or zero",codes,flush=True)
        print("seconds",perf_counter()-start,"passed",len(mins),
              "min observed gap",min(mins,default=None),flush=True)


    if args.broad:
        opts=(15,5,32,12)
        prep=lift(*opts)
        start=perf_counter()
        mins=[]
        for r in (2,2.125,2.25,2.375,2.5,2.75,3,3.125,3.25,3.5,4,4.5,5,6):
            codes=[]
            for i,t in enumerate(np.linspace(-1,1,41)):
                G,H,U=matrix(r,t,prep)
                penalties=(0.,.2,-.2,.5,-.5) if t<.6 else (.2,.5,1.,.05,2.)
                w=None
                for a in penalties:
                    w=constrained(G,H,U,a)
                    if w is not None:
                        break
                codes.append("+" if w else "x")
                if w:
                    mins.append(w["margin"])
                    if args.save:
                        np.savez_compressed(args.save/f"broad-{r}-{i}.npz",
                                            opts=opts,r=r,t=t,**w)
            print("broad",r,"".join(codes),flush=True)
        print("broad seconds",perf_counter()-start,"passed",len(mins),
              "min observed gap",min(mins,default=None),flush=True)


if __name__=="__main__":
    main()
