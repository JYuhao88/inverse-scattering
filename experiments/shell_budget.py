"""Pure incident normalization kept for all TV budgets. Remote floating tests."""
from pathlib import Path
import json
import numpy as np
from scipy import linalg as la
from scipy.fft import dct
import whole_shell as ws
from high_jump import operators
from joint_torus import beams
from torus_pair import normalized_layer
from shell_dual import guard


def candidates():
    p,= (Path(__file__).parent/'devcloud'/'whole-1410').glob('*44ddb4e4.txt')
    for line in p.read_text().splitlines():
        if line.startswith('point '):
            d=json.loads(line[6:])
            yield np.array(d['z']),d['w']


def maps(z,w,n,l,m,order=64,k=24):
    guard(z)
    t=np.r_[1.,.55+.35*np.cos(np.pi*np.arange(order+1)/order)]
    s,weights,Y,r,f,u,v=ws.basis(l,m,n)
    x,y,_,_=ws.hp.coordinates(z,np.r_[0.,1.,s],n)
    ell=z[1]
    zz=np.fft.ifft(np.fft.fft(y[:2])*(n*np.fft.fftfreq(n)),axis=1)
    Q=[]
    for i in (0,1):
        a,b,e=beams(x[i],t)
        S,K=operators(x[i],y[i],zz[i],n+48)
        rhs=b*y[i,:,None].real+e*y[i,:,None].imag-1j*a
        Q.append(la.solve(K-1j*S,rhs))
    amp=np.array([la.norm(q[:,0]) for q in Q])*np.sqrt(2)
    b=np.vstack((Q[0]/amp[0],Q[1]/amp[1]))
    g=np.vstack((u/amp[0],v/amp[1]))/ell
    pot=abs(y[2:])**2*(1+.25/x[2:].real**2)
    A=(w*np.sqrt(weights))[:,None]*(Y*(r/ell**2+f)[None,:]-pot.ravel()[:,None]*Y)
    T=np.vstack((g,A))
    # QR projection followed by isometric compression.
    U=la.qr(T,mode='economic')[0]
    val=np.vstack((b,np.zeros((len(A),len(t)))))
    primal=la.qr(val-U@(U[:2*n].T@b),mode='r')[0][:len(t)]
    # Same cylinder dual test family on both meshes.
    h=ws.hp.coordinates(z,[0.,1.],k)[0]
    poles=z[0]+(np.r_[h[1],h[0]]-z[0])*np.repeat([1.16,.74],k)
    assert poles.real.min()>0.
    H=beams(x.ravel(),np.cos(np.pi*(np.arange(28)+.5)/28))[0]
    B=np.vstack([normalized_layer(row,poles,n+48)[0] for row in x])
    C=np.column_stack((H,B))*np.r_[np.repeat(amp/n,n),ell*np.sqrt(weights)/w][:,None]
    C/=la.norm(C,axis=0)
    U,s,V=la.svd(C,full_matrices=False)
    keep=s>1.e-6*s[0]
    d=C[:2*n].T@(b*np.repeat([-1.,1.],n)[:,None])
    zero=la.norm(d[-k:])
    d[-k:]=0
    dual=(V[keep].conj()@d)/s[keep,None]
    print('mesh',n,l,m,int(keep.sum()),s[keep][-1],zero,la.norm(primal[:,0]),la.norm(dual[:,0]))
    return t,primal,dual


def project(v,m):
    a=abs(v)
    if sum(a)<=m:return v
    b=np.sort(a)[::-1]
    z=np.max((np.cumsum(b)-m)/np.arange(1,len(v)+1))
    return v*np.maximum(0.,1.-z/np.maximum(1.e-28,a))


def solve(T,m,guess=None):
    b,A=T[:,0],T[:,1:]
    L=la.svdvals(A)[0]**2
    x=np.zeros(A.shape[1],complex) if guess is None else guess.copy()
    u=x.copy()
    for j in range(1,12001):
        r=b+A@u
        z=project(u-(A.conj().T@r)/L,m)
        u=z+(j-1)/(j+2)*(z-x)
        x=z
    r=b+A@x
    return x,r/la.norm(r)


def certify(T,x,u,m):
    p=u.conj()@T
    n=len(p)-2
    c=dct(p[1:],type=1)/n
    c[0]*=.5
    c[-1]*=.5
    v=np.zeros(4097,complex)
    v[:n+1]=c
    v[1:n+1]*=.5
    top=np.max(abs(dct(v,type=1)))
    err=(np.pi/4096)**2*sum(abs(c)*np.arange(n+1)**2)/8
    return [abs(p[0])-m*(top+err),abs(p[0]),top,err,sum(abs(c[-12:])),la.norm(T@np.r_[1.,x])]


for i,(z,w) in enumerate(candidates()):
    print('case',i)
    t,P,D=maps(z,w,96,11,15)
    checks=[]
    for m in [.1,1.,10.,100.]:
        x,_=solve(P,m)
        y,u=solve(D,m)
        print('coarse',m,sum(abs(x)),la.norm(P@np.r_[1.,x]),*certify(D,y,u,m))
        checks.append((m,x,y))
    t,P,D=maps(z,w,144,15,20)
    for m,x,y in checks:
        b=la.norm(P@np.r_[1.,x])
        x,_=solve(P,m,x)
        y,u=solve(D,m,y)
        print('fine',m,b,sum(abs(x)),la.norm(P@np.r_[1.,x]),*certify(D,y,u,m))
        print('weights',json.dumps(np.stack([x.real,x.imag],axis=1).tolist()))
