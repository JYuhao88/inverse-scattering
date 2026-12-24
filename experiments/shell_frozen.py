"""Re-evaluate exactly the same dual test functions, never reuse fit pressure."""
from pathlib import Path
import json
import numpy as np
from scipy import linalg as la,special
import whole_shell as ws
from torus_pair import normalized_layer
from joint_torus import beams
from shell_dual import guard,previous


def geometries():
    for z,w in previous():yield z,w,120,32,36
    p,= (Path(__file__).parent/'devcloud'/'whole-1410').glob('*44ddb4e4.txt')
    for line in p.read_text().splitlines():
        if line.startswith('point '):
            d=json.loads(line[6:])
            yield np.array(d['z']),d['w'],136,36,48


def samples(z,w,n,p,poles):
    s,u=special.roots_legendre(p)
    x=ws.hp.coordinates(z,np.r_[0.,1.,(s+1)*.5],n)[0]
    q,checks=ws.true(z,n,n+48)
    amp=la.norm(q,axis=1)/np.sqrt(n)
    t=np.cos(np.pi*(np.arange(28)+.5)/28)
    H=beams(x.ravel(),t)[0]
    B=np.vstack([normalized_layer(row,poles,n+48)[0] for row in x])
    C=np.column_stack((H,B))
    C*=np.repeat(np.r_[np.sqrt(2.)*amp,z[1]*np.sqrt(u/2)/w],n)[:,None]/np.sqrt(n)
    y=np.zeros(x.shape,complex)
    y[:2]=q/(np.sqrt(2*n)*amp[:,None])*np.array([[-1.],[1.]])
    print('grid',n,p,*checks)
    return C,y.ravel()


for i,(z,w,n,p,k) in enumerate(geometries()):
    x=ws.hp.coordinates(z,[0.,1.],n)[0]
    poles=z[0]+(np.r_[x[1,np.arange(k)*n//k],x[0,np.arange(k)*n//k]]-z[0])*np.repeat([1.16,.74],k)
    print('case',i,*guard(z),poles.real.min())
    assert poles.real.min()>0
    C,y=samples(z,w,n,p,poles)
    col=la.norm(C,axis=0)
    U,s,V=la.svd(C/col,full_matrices=False)
    ok=s>s[0]*1.e-8
    d=C.T@y
    F=[]
    for exact in [False,True]:
        if exact:d[-k:]=0
        # d^T v with v=diag(col)^-1 V* diag(s)^-1 alpha, norm(alpha)=1
        J=(V[ok].conj().T/s[ok])/col[:,None]
        alpha=(d@J).conj()
        F.append(J@(alpha/la.norm(alpha)))
    for count in range(3):
        if count:
            C,y=samples(z,w,160 if count==1 else 208,44 if count==1 else 56,poles)
        d=C.T@y
        for mode,f in enumerate(F):
            size=la.norm(C@f)
            print('frozen',mode,size,abs(d@f)/size,abs(d[:-k]@f[:-k])/size,
                  abs(d[-k:]@f[-k:])/size,la.norm(f))
