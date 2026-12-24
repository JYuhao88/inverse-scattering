"""Exploratory k=1 meridional tori with two long faces, fixed tip curvature.
No enclosures. Run on DevCloud with run_remote.py.
"""
import os
for key in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'):
    os.environ[key]='1'
import argparse
import numpy as np
from scipy import linalg as la
from joint_torus import beams
from torus_pair import normalized_layer

def output(name,*v):
    print(name,*('%.10g'%a for a in v),flush=True)

def proj(x,budget):
    p=abs(x)
    if p.sum()<=budget:
        return x
    a=np.sort(p)[::-1]
    lam=np.max((np.cumsum(a)-budget)/np.arange(1,len(x)+1))
    return x*np.maximum(0.,1-lam/np.maximum(p,1e-100))

def optimise(V,L):
    B=V/np.sqrt(V.shape[0])
    b,A=B[:,0],B[:,1:]
    A,s,W=la.svd(A,full_matrices=False)
    g=A.conj().T@b
    F=s[:,None]*W
    H=F.conj().T
    x=y=np.zeros(H.shape[0],complex)
    for j in range(5000):
        h=proj(y-H@(F@y+g)/s[0]**2,L)
        y=h+(h-x)*(j/(j+3.))
        x=h
    z=np.r_[1.,x]
    r=B@z
    norm=la.norm(r)
    c=B.conj().T@(r/norm)
    return z,(c[0].real-L*max(abs(c[1:])),norm,abs(x).sum(),
              np.max(abs(V@z)),s[0],s[min(15,len(s)-1)])

class Plate:
    def __init__(self,L,n,steps,rad=1.4):
        self.L,self.n,self.rad,self.steps=L,n,rad,steps
        self.R=2.6*L+5.
        x,_,_=self.point(2*np.pi*np.arange(n)/n)
        self.x=x
        self.S=normalized_layer(x,x,steps,np.full(n,L))
        self.lu=la.lu_factor(self.S)
        self.cond=np.linalg.cond(self.S)

    def point(self,s):
        a=self.rad/self.L
        v=np.sqrt(1-a*a)
        C,T=np.cos(s),np.sin(s)
        x=self.R+self.L/v*(np.arcsin(v*C)+1j*a*np.arcsinh(v*T/a))
        unit=(a*C+1j*T)/np.sqrt(T*T+(a*C)**2)
        speed=a/(T*T+(a*C)**2)
        return x,unit,speed

    def density(self,t):
        return la.lu_solve(self.lu,beams(self.x,t)[0])

    def traces(self,y,t,Q):
        H,Hr,Hz=beams(y,t)
        K,R,Z=normalized_layer(y,self.x,self.steps)
        w=np.sqrt(y.real[:,None])
        val=(H-K@Q)/w
        return val,(Hr-R@Q)/w-val/(2*w*w),(Hz-Z@Q)/w

    def run(self,m):
        n=self.n
        L=self.L
        s=2*np.pi*np.arange(n)/n
        t=np.r_[1.,-.025+.975*np.cos(np.pi*np.arange(m+1)/m)]
        x,N,dN=self.point(s)
        Q=self.density(t)
        output("case",L,self.R,self.rad,n,self.steps,m,min(x.real),max(abs(x.imag)),self.cond)
        def read(b,alltv=False):
            y=x+b*N
            V,A,B=self.traces(y,t,Q)
            dr=A*N.real[:,None]+B*N.imag[:,None]
            wt=(L+b*dN)*y.real
            wt=wt/wt.mean()
            off=np.minimum(s%(np.pi),np.pi-s%(np.pi))*L
            tip=off<2
            def metrics(V):
                return [la.norm(np.sqrt(wt)*V)/np.sqrt(n),max(abs(V)),
                        max(abs(V[tip])),la.norm(V[~tip])/np.sqrt(max(1,(~tip).sum()))]
            g=V[:,0]
            dg=dr[:,0]
            dot=np.vdot(g*wt,dg).real
            denom=la.norm(dg*np.sqrt(wt))**2
            output("wall",L,n,b,min(y.real),*metrics(g),dot,denom)
            if alltv:
                for tv in [.5,1.,3.]:
                    u,e=optimise(np.sqrt(wt[:,None])*V,tv)
                    output("fit",L,n,b,tv,*e,*metrics(V@u))
            return -dot/denom
        b=np.pi
        for i in range(3):
            v=read(b,i==0)
            b+=np.clip(v,-.4,.4)
        read(b,True)
        t=np.cos(np.pi*np.arange(16*m+1)/(16*m))
        Q=self.density(t)
        r=np.linspace(1.6,5.,2*m+1)
        for j in (0,1):
            for h in (0.,-.55):
                x,N,_=self.point(j*np.pi+(-1)**j*h/L)
                V,A,B=self.traces(x+N*r,t,Q)
                envelope=abs(V).max(axis=1)
                pole=abs(V[:,0])
                other=abs(V[:,-1])
                match=pole/envelope
                # Ratios per point in actual field units, not multiplied by sqrt(rho).
                q=abs(V[:,1:-1])/pole[:,None]
                loss=(1-q)/(1-abs(t[None,1:-1]))
                output("ray",L,n,j,h,pole.min(),pole.max(),match.min(),
                       r[np.argmin(match)],(pole-other).min(),loss.min(),
                       max(abs((A*N.real+B*N.imag)[:,0])))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--density',type=int,default=12)
    p.add_argument('--scales',type=int,nargs='+',default=[3,6,12])
    p.add_argument('--lat',type=int,default=48)
    args=p.parse_args()
    for L in args.scales:
        n=((args.density*L+31)//4)*4
        Plate(L,n,8*L+6*args.density+32).run(args.lat)
