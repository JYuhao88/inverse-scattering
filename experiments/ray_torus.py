"""Exploration at finite major radius, k=1. Floating point, no enclosures."""
import os
for key in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[key] = "1"
import numpy as np
from scipy import linalg as la, optimize, special
from types import SimpleNamespace
from spectral_torus import radial, evaluate
from joint_torus import response, guard

def shell(z, p):
    # The two reflection parities decouple for real coefficients.
    A = radial(z,p)[0]
    odd = np.arange(len(A)) % (2*p.m+1) > p.m
    def eig(j,i):
        return la.eigvalsh(A[np.ix_(j,j)],subset_by_index=[i,i])[0]
    return np.array([eig(~odd,1),eig(odd,0)])

def project(x,L):
    b = np.sort(abs(x))[::-1]
    if b.sum() <= L:
        return x
    a = np.max((np.cumsum(b)-L)/np.arange(1,len(b)+1))
    return x*np.maximum(0.,1.-a/np.maximum(abs(x),1.e-60))

def budget(V,L):
    # upper and dual lower bound on grid-specific normalized trace distance
    V = V/la.norm(V[:,0])
    P,s,Q = la.svd(V,full_matrices=False)
    M = s[:,None]*Q
    b,A = M[:,0],M[:,1:]
    H = A.conj().T
    x = y = np.zeros(A.shape[1],complex)
    for j in range(3200):
        h = project(y-H@(A@y+b)/s[0]**2,L)
        y = h+j/(j+3.)*(h-x)
        x = h
    r = b+A@x
    d = la.norm(r)
    lo = (np.vdot(r,b).real-L*max(abs(H@r)))/d
    i = np.argsort(-abs(x))[:3]
    return lo,d,s[9],i,abs(x[i])

a = 3.
b = optimize.brentq(lambda r: special.j1(r)*special.y1(a)-special.y1(r)*special.j1(a),a+2.8,a+3.8)
print("R shape l m n ell c[-1] eig err_pressure inj radius sigma_shape Scond dual primal s10 latitudes magnitudes",flush=True)
for R in (10.,16.,7.3):
    z = np.zeros(13)
    z[:3] = R,np.log(b/a),a
    for d in (0.,.03,.08,.14,.20,-.09,-.17):
        z[[3,7,9,11]] = d*np.array([1.,.6,.3,.2])
        for l,m,n in [(6,7,64),(12,12,112)]:
            p = SimpleNamespace(l=l,m=m,n=n,steps=n+24)
            def solve(v):
                z[[1,5]] = v
                return shell(z,p)
            root = optimize.root(solve,z[[1,5]],tol=1.e-10)
            err = la.norm(solve(root.x))
            inj, _ = guard(z,z[1])
            radius = R-np.exp(z[1])*(a+abs(z[3:]).sum())
            if err>1.e-7 or min(inj,radius)<.001:
                print('skip',R,d,l,z[1],z[5],err,inj,radius,flush=True)
                break
            b0,T,r,J,vals = evaluate(z,p)
            sigma = la.svdvals(T[:,[1,5]])[-1]
            t = np.linspace(-1,.95,2*n+1)
            x = z.copy()
            x[1] = 0
            out = response(x,z[1],np.r_[1.,t],n,p.steps)
            lo,hi,s10,i,mag = budget(out["V"],1.)
            print("trial",*["%.9g"%v for v in (R,d,l,m,n,z[1],z[5],err,la.norm(r),inj,radius,sigma,np.linalg.cond(out["S"]),lo,hi,s10,*t[i],*mag)],flush=True)
            if d in (.14,-.09) and l==12:
                for L in (.25,2.,4.,8.,16.,32.):
                    print("TV",R,d,L,*budget(out["V"],L)[:2],flush=True)
