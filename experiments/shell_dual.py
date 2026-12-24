"""Floating primal and dual residual experiments, no interval certification."""
from pathlib import Path
import json
import numpy as np
from scipy import linalg as la, special
import whole_shell as ws
from torus_pair import normalized_layer
from joint_torus import beams


def previous():
    p,= (Path(__file__).parent/'devcloud'/'whole-1410').glob('*17a2f34f.txt')
    for s in p.read_text().splitlines():
        if s.startswith('point '):
            d=json.loads(s[6:])
        elif s.startswith('cross2 '):
            yield np.array(d['z']),d['w']


def guard(z):
    if not (0.25<z[1]<1.35 and 1.5<z[2]<7 and 5<z[0]<25):
        raise ArithmeticError('range')
    j=ws.modes(z)
    c=z[3::2]+1j*z[4::2]
    # Test actual tangent speed and polar angle with derivative bounds.
    n=2048
    x,y,_,_=ws.hp.coordinates(z,[0.,1.],n)
    a=abs(c)*np.exp(z[1]*(np.array([[0.],[1.]])*j-np.maximum(j,0)))
    b=(z[2]+a@abs(1+j))*np.exp([0.,z[1]])
    db=(z[2]+a@(1+j)**2)*np.exp([0.,z[1]])
    r=np.min(x.real-np.pi/n*b[:,None])
    X=x-z[0]
    low=abs(X).min(axis=1)-np.pi/n*b
    cmin=z[2]-a.sum(axis=1)
    dot=(X.conj()*y).real.min(axis=1)-np.pi/n*abs(X).max(axis=1)*db
    # Use the triangle radius bound also between grid points.
    dot-=np.pi**2/n**2*b*db
    speed=(dot/(abs(X).max(axis=1)+np.pi/n*b)).min()
    if min(cmin)<.06 or low.min()<.2 or speed<.12 or r<1.1:
        raise ArithmeticError('geometry')
    return speed,r


def dual(z,w,n,p,k):
    steps=n+48
    s,u=special.roots_legendre(p)
    x,_,_,_=ws.hp.coordinates(z,np.r_[0.,1.,(s+1)*.5],n)
    q,ind=ws.true(z,n,steps)
    amps=la.norm(q,axis=1)/np.sqrt(n)
    target=np.zeros(x.shape,complex)
    target[:2]=q/(np.sqrt(2*n)*amps[:,None])*np.array([[-1.],[1.]])
    y=target.ravel()
    Y=x.ravel()
    H=beams(Y,np.cos(np.pi*(np.arange(28)+.5)/28))[0]
    out=z[0]+1.16*(x[1,np.arange(k)*n//k]-z[0])
    inn=z[0]+.74*(x[0,np.arange(k)*n//k]-z[0])
    B=normalized_layer(Y,np.r_[out,inn],steps)[0]
    C=np.column_stack((H,B))
    C*=np.repeat(np.r_[np.sqrt(2.)*amps,z[1]*np.sqrt(u/2)/w],n)[:,None]/np.sqrt(n)
    C/=la.norm(C,axis=0)
    # Bilinear Green formula, outgoing interior ring columns carry zero data.
    d=C.T@y
    result=[]
    for h in [28,28+k,28+2*k]:
        U,sing,V=la.svd(C[:,:h],full_matrices=False)
        m=sing>1.e-8*sing[0]
        result.extend([la.norm(U[:,m].T@y),int(m.sum()),sing[m][-1]])
    print('dual',n,p,k,*result,'inner_error',la.norm(d[-k:]),'trace',*ind)
    return result[-3]


def main():
    for i,(z,w) in enumerate(previous()):
        print('test',i)
        dual(z,w,80,22,24)
        dual(z,w,120,32,36)
        ws.check=guard
        print('safety',*guard(z))
        # Equal PDE penalty, remove the coarse polar-speed bound.
        z=ws.resume(z,(9,11,64,104),w,18,False)
        v=ws.problem(z,(15,19,120,168),w,True)[2]
        print('primal',*v)
        dual(z,w,96,28,32)
        dual(z,w,136,36,48)


if __name__=='__main__':
    main()
