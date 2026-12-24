"""Pseudo-arclength on a non-reflection family, incident and Cauchy diagnostics.
Exploratory computations, not rigorous bounds. Run via run_remote.py.
"""
import os
for variable in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","MKL_NUM_THREADS"):
    os.environ[variable]="1"
from types import SimpleNamespace
import numpy as np
from scipy import linalg as la
from spectral_torus import eblock
from joint_torus import guard, response

def row(name,*args):
    print(name,*("%.10g"%x for x in args),flush=True)

def coordinates(x,R):
    z=np.zeros(13)
    z[[0,2]]=R,3.
    z[[3,7,9,11]]=.025*np.array([1.,.6,.3,.2])
    axes=np.eye(13)[[1,5,6,8]]
    axes[0,1]=.10
    axes[3,4],axes[3,10]=.23,-.13
    return z+x@axes,axes.T

def margins(z):
    j=np.array([-3,-2,1,2,3])
    def radius(t):
        w=abs(z[3::2]+1j*z[4::2])*np.exp(z[1]*(t*j-2*np.maximum(j,0)))
        return z[0]-np.exp(t*z[1])*(z[2]+w.sum())
    return np.array([guard(z,z[1])[0],radius(1),radius(0)+radius(2)])

def correct(pred,normal,R,par):
    x=pred.copy()
    for num in range(10):
        z,A=coordinates(x,R)
        if min(margins(z))<.015 or not .3<z[1]<1.1:
            return None
        f,T=eblock(z,par)
        B=T@A
        if la.norm(f)<2.e-10:
            _,s,V=la.svd(B,full_matrices=True)
            t=V[-1]
            if t@normal<0:
                t=-t
            return x,t,s[-1],la.svdvals(B[:,:3])[-1],num
        x-=la.solve(np.vstack([B,normal]),np.r_[f,normal@(x-pred)])
    return None

def check(z,par,i,s,t,sv,minor,num):
    err,_,O,_,I,val,_=eblock(z,par,True)
    n=par.n
    y=z.copy()
    y[1]=0.
    bands=np.array([[.05,.47],[.53,.95]])
    nodes=np.concatenate([(a+b)/2+(b-a)*np.cos(np.pi*np.arange(10)/9)/2 for a,b in bands])
    out=response(y,z[1],np.r_[1.,nodes],n,n+36)
    V=out["V"]
    C=np.vstack([out["q"],out["gr"]*out["b"].real[:,None]+out["gz"]*out["b"].imag[:,None]])
    T=np.vstack([I,O])
    P=C-T@la.lstsq(T,C)[0]
    wt=(1+np.fft.fftfreq(n,d=1./n)**2)**.25
    X=wt[:,None]*np.fft.fft(V,axis=0)/n
    base=la.norm(X[:,0])
    scale=la.norm(C[:,0])
    Z=np.vstack([X/base,P/scale])
    row("point",par.l,z[0],i,s,z[8],z[1],z[5],z[6],t[-1],sv,minor,num,
        *margins(z),la.norm(err),val[0],val[3],base,la.norm(P[:,0])/scale,np.linalg.cond(out["S"]))
    for j in range(2):
        ids=np.r_[0,1+10*j+np.arange(10)]
        A=Z[:,ids[1:]]
        U,sigma,W=la.svd(A,full_matrices=False)
        for penalty in [3e-2,3e-3,3e-4,3e-6]:
            aux=-(W.conj().T@((U.conj().T@Z[:,0])*sigma/(sigma**2+penalty**2)))
            u=np.r_[1.,aux]
            q=C[:,ids]@u
            sig=la.svdvals(np.column_stack([q.real,q.imag]))
            amp=la.norm(q)/scale
            row("match",par.l,z[0],i,j,penalty,la.norm(aux,1),amp,
                la.norm(X[:,ids]@u)/base/amp,la.norm(P[:,ids]@u)/scale/amp,
                sig[1]/sig[0],la.norm(Z[:,ids]@u)/amp,sigma[-1])

def branch(l,n,R):
    par=SimpleNamespace(l=l,m=l,n=n)
    init=np.array([7.25,.005,0.,0.])
    x,t,sv,minor,num=correct(init,np.array([0.,0.,0.,-1.]),R,par)
    h=.04
    s=0.
    for i in range(110):
        z,_=coordinates(x,R)
        check(z,par,i,s,t,sv,minor,num)
        while h>1.e-4:
            try:
                new=correct(x+h*t,t,R,par)
            except (ArithmeticError,ValueError,la.LinAlgError):
                new=None
            if new is not None and new[1]@t>.88 and la.norm(new[0]-x)<1.2*h:
                break
            h*=.5
        else:
            row("stop",l,R,i,*x,*margins(z),sv,minor)
            break
        s+=la.norm(new[0]-x)
        x,t,sv,minor,num=new
        h=min(.04,h*1.2)

if __name__ == "__main__":
    print("point l R i arc skew ell Re Im skew_tangent full_sigma partial_sigma iterations inj outer sum eigen_err first fourth trace pureP cond",flush=True)
    print("match l R i band damp TV amp trace_over_amp pressure_dist rankratio joint_over_amp last_sv",flush=True)
    for l,n in [(7,80),(11,128)]:
        for R in (11.,14.):
            branch(l,n,R)
