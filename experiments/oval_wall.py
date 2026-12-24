"""Fixed modulus, physical double level continuation and single-wall separators.
Run via run_remote.py. All data here are floating trials only.
"""
import os
for key in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'):
    os.environ[key]='1'
import numpy as np
from scipy import linalg as la
from scipy.spatial import ConvexHull
from scipy.special import roots_legendre
from torus_pair import normalized_layer,incident
from functools import lru_cache
from math import comb
S=1.75
R=17
ell=np.log(S)

@lru_cache(None)
def basis(l,m,n):
    u,w=roots_legendre(2*l+10)
    f=np.arange(1,l+1)
    s=np.sqrt(2)*np.sin((1+u[:,None])/2*np.pi*f)
    t=2*np.pi*np.arange(n)/n
    W=np.exp((1+u[:,None])*ell/2+1j*t)
    def block(odd):
        p=np.arange(odd,m+1)
        J=np.sqrt(2)*(np.sin if odd else np.cos)(t[:,None]*p)
        if not odd: J[:,0]=1
        Y=np.einsum('ij,kl->ikjl',s,J).reshape(len(u)*n,-1)
        v=((f*np.pi/ell)**2)[:,None]+p**2
        Q=np.hstack([J*np.sqrt(2)*(-1)**j*j*np.pi/ell for j in f])
        return Y,v.ravel(),Q
    return W,np.repeat(w/2/n,n),[block(0),block(1)]

def spectrum(a,b,c,l=9,m=9,n=54):
    W,w,blocks=basis(l,m,n)
    G=R+a*W+b/W+c/W**2
    L=a*W-b/W-2*c/W**2
    V=abs(L)**2*(1+.25/G.real**2)
    D=np.array([(2*(L.conj()*y).real*(1+.25/G.real**2)
                 -.5*abs(L)**2*x.real/G.real**3).ravel() for x,y in
                 ((W,W),(1/W,-1/W),(1/W**2,-2/W**2))])
    res,Jac,gap,pressure=[],[],[],[]
    for i,(Y,d,Q) in enumerate(blocks):
        H=np.diag(d)-Y.T@((w*V.ravel())[:,None]*Y)
        lam,X=la.eigh(H,subset_by_index=(0,2))
        j=1-i
        res.append(lam[j])
        gap.append(min(abs(np.delete(lam,j))))
        x=X[:,j]
        pressure.append(Q@x)
        Jac.append(-D@(w*(Y@x)**2))
    return np.array(res),np.array(Jac),min(gap),np.array(pressure).T

def newton(ab,c,l=9,m=9,n=54):
    for j in range(12):
        v,H,g,P=spectrum(*ab,c,l,m,n)
        if la.norm(v)<1.e-10: return ab,H,g,P
        ab=ab-la.solve(H[:,:2],v)
    raise RuntimeError((c,v,ab))

def trial(R,a,b,c,r,m,k,N,steps=150):
    t=np.exp(2j*np.pi*np.arange(m)/m)
    s=np.exp(2j*np.pi*np.arange(N)/N)
    X=R+r*t
    Y=R+a*s+b/s+c/s**2
    A=np.fft.fft(normalized_layer(X,Y,steps)[0]).T
    D=np.eye(N)[:,np.arange(-k,k+1)%N]
    w=np.maximum(1,(np.fft.fftfreq(N)*N)**2)[:,None]
    C=la.lstsq(w*A,w*D,cond=1.e-14)[0]
    p=incident(X)@C/np.sqrt(R)
    res=6*np.sum(w*abs(A@C-D),axis=0)
    return C,p,max(res),max(np.sum(abs(C),axis=0))

def cone(p,k):
    j=np.arange(1-k,k)
    w=np.array([comb(2*k-2,int(k-1+n))/comb(2*k-2,k-1) for n in j])
    T=np.exp(-2j*np.pi*np.arange(120)[:,None]*j/120)*w
    best=-np.inf
    for z in range(48):
        y=np.exp(1j*np.pi*z/48)*p
        h=(y+np.conj(y[::-1]))/2
        U=(T@np.column_stack((h[k+j],(h[k+j+1]+h[k+j-1])/2,
                              (h[k+j+1]-h[k+j-1])/(2j)))).real
        rad=min(-ConvexHull(U).equations[:,-1])
        if rad>best: best=rad; phase=z; Q=U
    return best,phase,Q

def row(tag,*x):
    print(tag,*['%.13g'%y for y in x],flush=True)

if __name__=='__main__':
    ab=np.array([4.2,0.])
    print('c a b sigma gap rho_min lower_lip pressure_relative min_perimeter_speed')
    for t in range(16):
        c=t*.05
        ab,H,g,P=newton(ab,c)
        a,b=ab
        w=S*np.exp(2j*np.pi*np.arange(len(P))/len(P))
        y=R+a*w+b/w+c/w**2
        L=a*w-b/w-2*c/w**2
        q=la.solve(normalized_layer(y,y,120,abs(L)),incident(y))
        err=la.norm(q-P@la.lstsq(P,q)[0])/la.norm(q)
        row('continue',c,a,b,la.svdvals(H[:,:2])[-1],g,R-a*S**2-abs(b)-2*c,
            a-abs(b)-2*c,err,min(abs(L)))
        if t in (3,6,9,12,15):
            for l,m in ((14,14),(22,17)):
                z,K,G,_=newton(ab,c,l,m,80)
                row('refine',c,l,m,*z,la.svdvals(K[:,:2])[-1],G,*K.ravel())
            for M in (56,80,108):
                k=5
                C,p,e,cost=trial(R,*z,c,1.95,M,k,300)
                rad,phase,_=cone(p,k)
                row('cone',c,M,k,rad,phase,e,cost,max(abs(p[k-1:k+2])))
