"""Exploratory dual optimization on 1417 shell. DevCloud only.
Step n uses M(t) for real input (odd row) or imaginary input (even row).
Absolute row-sum multiplier prices all real three-dimensional inner shape modes.
"""
import os
for k in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS"):
    os.environ[k]="1"
import numpy as np
from scipy import optimize as so
from certify_sphere_steer import A, Q, c, v, shape, ii
import json

def dual(tmax,budget,phase,lo=None,pts=600):
    if lo is None:lo=-tmax
    n=np.arange(11-phase,103,2)
    B=np.zeros((n.size,n[-1]+4))
    err=[]
    for i,j in enumerate(n.tolist()):
        vals={m:-ii*c*vv*v[m] for m,vv in Q[j].items()}
        vals[j]=v[j]
        for m,x in vals.items():
            B[i,m]=float(x.imag if phase==0 else x.real)
        z=B[i].sum()
        price=float(sum(abs(x) for x in shape(j).values()))/abs(z)
        B[i]/=z
        err.append(price*budget)
    ix=np.array(err)<.999
    n,B,err=n[ix],B[ix],np.array(err)[ix]
    C=np.polynomial.legendre.legvander((lo+tmax)/2+(tmax-lo)/2*np.cos(np.linspace(0,np.pi,pts+1)),B.shape[1]-1)@B.T
    C=np.column_stack((C,-C))
    f=np.r_[err-1,err+1]
    sol=so.linprog(f,A_ub=np.vstack([C,-C]),b_ub=np.ones(2*C.shape[0]),method='highs',
                   options={"primal_feasibility_tolerance":1e-8,"dual_feasibility_tolerance":1e-8})
    if not sol.success:
        print("failure",lo,tmax,budget,phase,sol.message,flush=True)
        return
    x=sol.x[:len(n)]-sol.x[len(n):]
    print("dual",lo,tmax,budget,phase,-sol.fun,"weights",abs(x).sum(),"rows",n[0],n[-1],flush=True)
    print("raw",json.dumps([lo,tmax,budget,phase,n.tolist(),x.tolist()]),flush=True)

if __name__=='__main__':
    for b in (1.,1.e4,1.e8,1.e12):
        for p in (0,1):
            for q in (.95,.99):
                dual(q,b,p)
            dual(.95,b,p,-1)
