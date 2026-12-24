"""Exploration only. Rank-one exterior limit in pole-1490. DevCloud only."""
import os
for k in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[k]="1"
import numpy as np
from scipy.special import spherical_jn as jn, spherical_yn as yn
from scipy.optimize import minimize, linprog
from numpy.polynomial.legendre import legval, legder
from functools import lru_cache
from multiprocessing import get_context
a=np.pi
l=np.arange(40)
m=2*l+1
L=l*(l+1)
def h(r,der=False):
    return jn(l,r,der)+1j*yn(l,r,der)
ha=h(a)
A=m*1j**l
qc=-1j*A/(a*a*ha)
Bc=m/abs(a*ha)**2
ac=-A*jn(l,a)/ha

# Sensor coordinates use w normal to sphere, e towards d.
# Source (t=cos(angle to w), y=dot with e), reflect in meridian.
@lru_cache(None)
def grid(n):
    t=[];y=[]
    for j in range(n+1):
        angle=np.pi*j/n
        b=max(2,int(n*np.sin(angle))+1) if j not in (0,n) else 1
        t.extend([np.cos(angle)]*b)
        y.extend(np.cos(np.linspace(0,np.pi,b))*np.sin(angle))
    t,y=np.array(t),np.array(y)
    z=np.sqrt(np.clip(1-t*t-y*y,0,1))
    te=np.outer(t,t)+np.outer(y,y)
    gp=np.outer(z,z)
    mat=(legval(te+gp,Bc)+legval(te-gp,Bc))*.5
    return t,y,mat

def system(mode,r,theta,n):
    t,y,B=grid(n)
    ang=np.pi*theta
    z,s=np.cos(ang),np.sin(ang)
    if theta==1: s=0.
    q=legval(z*t+s*y,qc)
    H=h(r); dH=h(r,True)
    ep=np.exp(1j*r*z)
    def jets(t,y,coeff,inc):
        f=coeff*H
        v=legval(t,f)+inc
        dr=legval(t,coeff*dH)+1j*z*inc
        dt=legval(t,legder(f))*y/r+1j*s*inc
        if mode=='ball':
            lap=legval(t,L*f)/r**2+(s*s+2j*z/r)*inc
            return np.array([v,dt,lap,dr])
        mix=y/r*legval(t,legder(coeff*dH-f/r))
        ee=(y*y*legval(t,legder(f,2))-t*legval(t,legder(f)))/r**2+legval(t,coeff*dH)/r
        rr=legval(t,(L/r**2-1)*f-2*coeff*dH/r)
        dd=z*z*rr+2*s*z*mix+s*s*ee-inc
        d=z*dr+s*dt
        rho=s*dr-z*dt
        if mode=='side': return np.array([v,d,-dd,rho])
        return np.array([v,rho,dd,np.sign(z)*d])
    U=jets(z,s,ac,ep)
    P=jets(t,y,m/ha,0)
    return U,P,q,B

def test(mode,r,theta,curv=None,n=12,verbose=False):
    U,P,q,B=system(mode,r,theta,n)
    v=P[0]/U[0]
    T=[P[1]-U[1]*v]
    if curv is not None:
        k=curv
        T.append((1-k)*(P[2]-U[2]*v)+k*(P[3]-U[3]*v))
    # optical necessity I=Im(Q P_0/U_0); seek violation of a strict lower bound
    K=B-np.imag(np.outer(q,v)+np.outer(v,q))/2
    E=np.array([w for c in T for w in [c.real,c.imag] if np.linalg.norm(w)>1e-7])
    E=np.vstack([np.ones(len(v)),*E])
    g=np.zeros(len(E));g[0]=1
    lp=linprog(np.zeros(len(v)), A_eq=E,b_eq=g,method='highs')
    if not lp.success: return np.inf
    best=100
    for x0 in (lp.x, np.full(len(v),1/len(v))):
        res=minimize(lambda x:x@K@x,x0,jac=lambda x:2*K@x,method='SLSQP',
             bounds=[(0,1)]*len(v),constraints=[dict(type='eq',fun=lambda x:E@x-g,jac=lambda x:E)],
             options=dict(maxiter=125,ftol=1e-7))
        if np.max(abs(E@res.x-g))<1e-6 and res.fun<best:
            best=res.fun
            if verbose: print('score',best,'I',res.x@B@res.x,'opt',np.imag((q@res.x)*(v@res.x)), 'beta',-1/(v@res.x))
    return best

def run(arg):
    mode,r,theta=arg
    score=test(*arg)
    if score>0: return mode,r,theta,score,0,0.
    ce=[test(*arg,k) for k in [0,.15,.45,.8,1]]
    return mode,r,theta,score,min(ce),np.argmin(ce)

if __name__=='__main__':
    args=[(mo,r,t/24) for mo in ['ball','side','end'] for r in [6.43,7.,8.,9.,11.,13.] for t in range(25)]
    with get_context('fork').Pool(8) as pool:
        acc=list(pool.imap(run,args))
    for mo in ['ball','side','end']:
        for r in sorted(set(a[1] for a in args)):
            items=[(round(t*24),round(c,3),round(d,3),int(b)) for m,R,t,c,d,b in acc if m==mo and r==R]
            print(mo,r,'min',min(items,key=lambda z:z[1]),'nonpos',[x for x in items if x[1]<=0],flush=True)
