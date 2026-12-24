"""Two-band tests on deformed tori. Numerical exploration, no certificate."""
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

def project(z,par):
    z=z.copy()
    for step in range(12):
        err, jac=eblock(z,par)
        J=jac[:,[1,5,6]]
        if la.norm(err)<2e-11:
            break
        z[[1,5,6]]-=la.solve(J,err)
    err,_,O,_,I,vals,_=eblock(z,par,True)
    # Bound radii on each wall, allowing passage of the auxiliary surface through axis.
    j=np.array([-3,-2,1,2,3])
    def margin(t):
        coeff=abs(z[3::2]+1j*z[4::2])*np.exp(z[1]*(t*j-2*np.maximum(j,0)))
        return z[0]-np.exp(t*z[1])*(z[2]+coeff.sum())
    inj=guard(z,z[1])[0]
    if min(inj,margin(0),margin(1),margin(0)+margin(2))<=0 or la.norm(err)>1e-8:
        raise ValueError(z)
    row("root",par.l,z[0],z[8],z[1],z[5],z[6],la.norm(err),la.svdvals(J)[-1],
        vals[0],vals[-1],inj,margin(1),margin(0)+margin(2))
    return z,I,O

def fit(z,I,O,par):
    n=par.n
    y=z.copy()
    y[1]=0.
    sets=[]
    for b,(lo,hi) in enumerate(((.05,.47),(.53,.95))):
        for m in [4,8,12,16,20]:
            t=(lo+hi)/2+(hi-lo)/2*np.cos(np.pi*np.arange(m)/(m-1))
            sets.append((b,m,t))
    ts=np.r_[1.,np.concatenate([t for _,_,t in sets])]
    out=response(y,z[1],ts,n,n+36)
    V=out["V"]
    F=out["q"]
    G=out["gr"]*out["b"].real[:,None]+out["gz"]*out["b"].imag[:,None]
    wt=(1+np.fft.fftfreq(n,d=1./n)**2)**.25
    def trace(v):
        return wt[:,None]*np.fft.fft(v,axis=0)/n
    X=trace(V)
    T=np.vstack([I,O])
    C=np.vstack([F,G])
    P=C-T@la.lstsq(T,C)[0]
    base=la.norm(X[:,0])
    ref=la.norm(C[:,0])
    row("pure",par.l,z[0],z[8],base,ref/np.sqrt(n),la.norm(P[:,0])/ref,np.linalg.cond(out["S"]))
    start=1
    for b,m,t in sets:
        idx=np.r_[0,start:start+m]
        start+=m
        A=X[:,idx[1:]]/base
        U,s,W=la.svd(A,full_matrices=False)
        for damp in [1e-4,1e-8,1e-12]:
            a=-(W.conj().T@((U.conj().T@(X[:,0]/base))*s/(s*s+damp*damp)))
            u=np.r_[1.,a]
            qq=C[:,idx]@u
            sig=la.svdvals(np.column_stack([qq.real,qq.imag]))
            err=la.norm(X[:,idx]@u)/base
            amp=la.norm(qq)/ref
            row("band",par.l,z[0],z[8],b,m,damp,la.norm(a,1),err,amp,err/amp,
                la.norm(P[:,idx]@u)/la.norm(qq),sig[1]/sig[0],s[-1],sum(s>damp))
print("root l R skew ell real2 imag2 mismatch jacmin lam1 lam4 univalence outer sum",flush=True)
print("pure l R skew trace rmsC rel_pressure_dist condS",flush=True)
print("band l R skew band count damp TV rel_trace rel_amp trace_over_amp pressure_dist realrank last_sv active",flush=True)
for l,n in [(7,80),(11,128)]:
    par=SimpleNamespace(l=l,m=l,n=n)
    for R in [14.,11.,9.]:
        for sign in [1.,-1.]:
            z=np.zeros(13)
            z[:3]=R,.725,3.
            z[[3,7,9,11]]=.025*np.array([1.,.6,.3,.2])
            for b in [0.,.04,.08,.12,.16,.2]:
                z[8]=sign*b
                z[4]=.23*sign*b
                z[10]=-.13*sign*b
                z,I,O=project(z,par)
                if b or sign>0:
                    fit(z,I,O,par)
