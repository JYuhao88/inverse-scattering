"""Floating search for a pure axial double zero at k=1. DevCloud only."""
import os
for key in ('OPENBLAS_NUM_THREADS','MKL_NUM_THREADS','OMP_NUM_THREADS'):
    os.environ[key]='1'
import numpy as np
from scipy import linalg as la, optimize, special
from torus_pair import normalized_layer, incident, rule
from high_jump import operators
from joint_torus import beams


def ring(v,n):
    g,a,b,y=v[:4]
    t=2*np.pi*np.arange(n)/n
    c,s=np.cos(t),np.sin(t)
    h=v[4] if len(v)>4 else 0.
    x=g+a+a*c+1j*(b*s+h*(1+c))
    w=b*c-h*s+1j*a*s
    z=a*c+1j*(b*s+h*c)
    return x,w,z


def response(v,n=36,m=24,check=False,lat=(1.,)):
    x,w,z=ring(v,n)
    p,pr,py=beams(x,np.asarray(lat))
    if check:
        S,K=operators(x,w,z,m)
        q=la.solve(K-1j*S,pr*w.real[:,None]+py*w.imag[:,None]-1j*p)
        err=la.norm(p-S@q)/la.norm(p)
    else:
        S=normalized_layer(x,x,m,abs(w))
        q=la.solve(S,p)
        err=0.
    return x,q,err


def pole(x,q,y,lat=(1.,)):
    h=np.array(y).reshape(-1,1)-x.imag
    r=np.hypot(x.real,h)
    s=np.exp(1j*r)/r*np.pi*np.sqrt(x.real)/len(x)
    c=(1j*r-1)/r**2
    d=(3-3j*r-r*r)/r**4
    e=(15j*r-15+6*r*r-1j*r**3)/r**6
    t=1j*np.array(lat)
    p=np.exp(np.array(y).reshape(-1,1)*t)
    return np.stack([p-s@q, t*p-(s*c*h)@q,
                     t*t*p-(s*(c+d*h*h))@q,t**3*p-(s*h*(3*d+e*h*h))@q],axis=1)


def axial(v,n=36,m=24,check=False):
    x,q,_=response(v,n,m,check)
    return pole(x,q,v[3])[0,:,0]


def obj(v,n=36,m=24,check=False):
    return axial(v,n,m,check)[:2].copy().view(float)


def search():
    rng=np.random.default_rng(1415)
    seeds=[]
    for j in range(270):
        v=np.r_[rng.uniform(1.3,10),rng.uniform(.9,5.7),rng.uniform(.9,5.7),0.]
        x,q,_=response(v)
        y=np.arange(-10.,10.,.16)
        score=la.norm(pole(x,q,y)[:,:2,0],axis=1)
        i=score.argmin()
        v[3]=y[i]
        seeds.append((score[i],j,v))
    for s,j,v in sorted(seeds)[:32]:
        w=optimize.least_squares(obj,v,bounds=([.72,.6,.6,-13],[13.,7.,7.,13.]),
                                  max_nfev=50,gtol=1e-10)
        a=axial(w.x,88,60,True)
        print('root',j,'seed',round(s,5),'error',la.norm(w.fun),la.norm(a[:2]),'v',w.x.tolist(),
              'smin',la.svdvals(w.jac)[-1],'phase',np.imag(a[3]*a[2].conjugate()),flush=True)


if __name__=='__main__':
    search()
