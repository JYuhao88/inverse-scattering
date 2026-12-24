"""Multi-latitude control with fixed unit north pole, real amplitude, k=1.
Floating LP on the actual 160-row solution map. Not a certificate.
"""
import os
for k in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS"):
    os.environ[k]="1"
import json
import numpy as np
from scipy.optimize import linprog
from certify_sphere_steer import A,arb_mat,N,beam,B,div,ii,Q,c,v

def get_matrix():
    g=beam(A(1)/2)
    H=arb_mat([[g[n-1].imag,g[n-1].real]+[B[n].get(j,A(0))/div[n]
                for j in range(N-2)] for n in range(1,N+1)])
    T=arb_mat(N,N+4)
    for n in range(1,N+1):
        T[n-1,n]=v[n].imag/div[n]
        for m,y in Q[n].items():
            T[n-1,m]=-c*y*v[m].real/div[n]
    Z=H.inv()*T
    return np.array([[float(Z[i,j]) for j in range(N+4)] for i in range(N)])

def solve(C,lo,hi,b,gsize=420):
    t=(lo+hi)/2+(hi-lo)/2*np.cos(np.pi*np.arange(gsize+1)/gsize)
    t[0],t[-1]=hi,lo
    A=C@np.polynomial.legendre.legvander(np.r_[1.,t],C.shape[1]-1).T
    d=np.maximum(abs(A).max(axis=1),min(1.,b*.001))
    P=A/d[:,None]
    D=np.column_stack((P[:,1:],-P[:,1:]))
    h=P[:,0]
    cap=np.r_[0.,0.,np.full(N-2,b)]/d
    out=linprog(np.ones(D.shape[1]),A_ub=np.vstack((D[2:],-D[2:])),
        b_ub=np.r_[cap[2:]-h[2:],cap[2:]+h[2:]],A_eq=D[:2],b_eq=-h[:2],
        method="highs-ds",options={"primal_feasibility_tolerance":2e-9,
                "dual_feasibility_tolerance":1e-9,"simplex_iteration_limit":30000})
    if not out.success:
        print("failed",lo,hi,b,out.message,flush=True)
        return
    weights=out.x[:len(t)]-out.x[len(t):]
    sel=abs(weights)>0
    ans=A[:,0]+A[:,1:]@weights
    print("sol",lo,hi,b,"tv",abs(weights).sum(),"terms",sel.sum(),"corr",ans[:2],
          "fmax",abs(ans[2:]).max(),"f2",np.linalg.norm(ans[2:]),"mass",1+weights.sum(),flush=True)
    print("trial",json.dumps([lo,hi,b,t[sel].tolist(),weights[sel].tolist()]),flush=True)
if __name__=="__main__":
    C=get_matrix()
    for lo,hi in ((-1.,.95),(-.99,.99),(-.95,.95)):
        for b in (1.e11,1.e9,1.e7,1.e5,1.e3):
            solve(C,lo,hi,b)
