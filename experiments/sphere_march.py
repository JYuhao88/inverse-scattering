"""Exploratory nonlinear two-wall continuation in physical radial variables.
Exact plane/latitude incidence and outgoing spherical columns. Only the
finite projected equations are solved. Raw defects on another grid matter.
"""
import os
for name in ('OPENBLAS_NUM_THREADS','MKL_NUM_THREADS','OMP_NUM_THREADS'):
    os.environ[name]='1'
import numpy as np
from numpy.polynomial.legendre import leggauss,legvander
from scipy.special import spherical_jn as j,spherical_yn as y,j0,j1
import json
a,b=.70480470525923024,6.987990012438817
def h(l,r,d=False):
    return j(l,r,d)+1j*y(l,r,d)
d0=1j*a*a*h(0,a)
d3=-a*a*h(3,a)
tt,ww=leggauss(512)
bottom=ww@abs(d0+7j*d3*(5*tt**3-3*tt)/2)/2
print("continuous auxiliary TV",bottom,flush=True)
def poly(x,n):
    return legvander(x,n-1)*np.sqrt(2*np.arange(n)+1)
def make(rows,L,lo,K=41,ng=104,N=37,p=7):
    t,w=leggauss(ng)
    T=poly(t,N)
    pr=T.T*w/2
    P=legvander(t,3)[:,3]
    u=np.r_[1.,(lo+.95)/2+(.95-lo)/2*np.cos(np.arange(K)*np.pi/(K-1))]
    u[1],u[-1]=.95,lo
    c=t[:,None]*u
    s=np.sqrt((1-t[:,None]**2)*(1-u**2))
    m=np.arange(N)
    ha=h(m,a)
    def evalfield(r):
        r=r[:,None]
        e=np.exp(1j*c*r)
        i=e*j0(s*r)
        di=1j*c*i-s*e*j1(s*r)
        inc=d0*j(0,r[:,0])+d3*j(3,r[:,0])*P
        der=d0*j(0,r[:,0],True)+d3*j(3,r[:,0],True)*P
        return inc,der,i,di,T*(h(m,r)/ha),T*(h(m,r,True)/ha)
    # Physical unknowns: p inner modes, L outer modes, complex latitude weights.
    S=np.r_[.25/(1+np.arange(p))**1.3,1/(1+np.arange(L))**.8,np.full(2*K,.2)]
    S[p+L+K-1]=S[-1]=1
    n=1+p+L+2*K
    C=np.zeros((K+1,n),complex)
    C[0,0]=1
    C[1:,1+p+L:]=np.c_[np.eye(K),1j*np.eye(K)]
    fa,fb=np.zeros((ng,n)),np.zeros((ng,n))
    fa[:,1:1+p]=T[:,:p]
    fb[:,1+p:1+p+L]=T[:,:L]
    def solve(x,full=False):
        z=C@x
        ra,rb=a+fa@x,b+fb@x
        ia,da,A,Ad,H,Hd=evalfield(ra)
        ib,db,B,Bd,G,Gd=evalfield(rb)
        M=pr@H
        q=np.linalg.solve(M,-pr@(ia+A@z))
        va=ia+A@z+H@q
        vb=ib+B@z+G@q
        na=da+Ad@z+Hd@q
        nb=db+Bd@z+Gd@q
        dq=np.linalg.solve(M,-pr@(A@C+na[:,None]*fa))
        V=pr[:rows]@vb
        E=pr[:rows]@(B@C+G@dq+nb[:,None]*fb)
        r=np.r_[V.real,V.imag[1:]]
        J=np.vstack((E.real,E.imag[1:]))
        if full:
            return [abs(va).max(),abs(vb).max(),abs(V.imag[0]),min(ra),min(rb-ra),
                    min(nb.real),np.linalg.cond(M),abs(r).max()]
        return r,J
    return n,S,u,solve
def march(rows,lo,p=7):
    n,S,u,solve=make(rows,rows,lo,p=p)
    _,_,_,test=make(rows,rows,lo,ng=173,N=53,p=p)
    x=np.zeros(n)
    hstep=1.e-4
    def invert(J):
        A=J[:,1:]*S
        d=np.sqrt((A*A).sum(axis=1))
        B=A/d[:,None]
        U,s,V=np.linalg.svd(B,full_matrices=False)
        return ((S[:,None]*V.T/s)@U.T)/d,s[-1]
    def state(step):
        r,J=solve(x)
        P,sv=invert(J)
        v=-P@J[:,0]
        B=x[-82:-41]+1j*x[-41:]
        DB=v[-82:-41]+1j*v[-41:]
        total=bottom+abs(B).sum()
        cost=total/x[0] if x[0] else 0.
        price=(np.vdot(B/np.maximum(abs(B),1e-100),DB).real*x[0]-total)
        data=[x[0],cost,abs(B).sum(),price,sv,abs(v).max(),*solve(x,True),*test(x,True)]
        print("march",rows,lo,p,step,*("%.7g"%v for v in data),flush=True)
        if step%4==0:print("point",json.dumps([rows,lo,p,step,u.tolist(),x.tolist()]),flush=True)
        return v
    state(0)
    for step in range(1,101):
        r,J=solve(x)
        P,sv=invert(J)
        v=-P@J[:,0]
        dz=min(hstep,.07/max(1,np.linalg.norm(v/S)))
        if dz<1.e-10:break
        good=False
        while dz>=1.e-10:
            Y=x+dz*np.r_[1.,v]
            for it in range(9):
                r,J=solve(Y)
                if max(abs(r))<2e-13:
                    good=True
                    break
                P,sv=invert(J)
                dy=-P@r
                if np.linalg.norm(dy/S)>.15:break
                Y[1:]+=dy
            if good:break
            dz/=2
        if not good:break
        hstep=min(.015,1.6*dz)
        x=Y
        v=state(step)
        a1,b1,c1,r,g,w,cond,err=solve(x,True)
        if min(r,g)<.4 or w<.003 or cond>1e10 or a1>.002:break
    print("last",json.dumps([rows,lo,p,step,u.tolist(),x.tolist()]),flush=True)
for n,l in ((11,-1.),(15,-1.),(19,-1.),(23,-1.),(19,-.95)):
    march(n,l)
