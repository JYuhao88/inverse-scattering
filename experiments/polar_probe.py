"""Dual beampatterns on the full real direction interval. Floating only."""
import gram_shell as gs
from cover_path import np,la,solve,SimpleNamespace,json,sp
from spectral_torus import coordinates
from torus_pair import normalized_layer
from pathlib import Path

def test(z,p,h,tag):
    e,T,_,G,_,gap=gs.spectrum(z,p,True)
    outer,vel,dx,dv=[t[0] for t in coordinates(z,[1],p.n)]
    rhs=np.zeros(p.degree+1)
    pressure=gs.layer(outer,vel,dx[:,:1],dv[:,:1],p.steps,p,np.eye(len(rhs)),rhs)[0]
    fit=la.lstsq(G,pressure)[0]
    err=la.norm(pressure-G@fit)/la.norm(pressure)
    X=z[0]+h*np.exp(2j*np.pi*np.arange(16)/16)
    K=(normalized_layer(X,outer,p.steps)[0]@G)/np.sqrt(X.real[:,None])*np.sqrt(z[1])
    q=np.exp(1j*X.imag)
    A=np.stack([q,q.conj()],axis=1)
    norm=lambda x:la.norm(x)/4
    P=A-la.orth(K)@(la.orth(K).conj().T@A)
    v=P[:,0]/norm(P[:,0])**2
    B=np.column_stack([A,K])
    w=16*la.pinv(B)[0].conj()
    sK=la.svdvals(K-la.orth(A)@(la.orth(A).conj().T@K))/4
    t=np.cos(np.arange(10001)*np.pi/10000)
    R=np.exp(1j*t[:,None]*X.imag)*sp.j0(X.real*np.sqrt(1-t*t)[:,None])
    def report(y):
        phi=abs(R@y.conj())/16
        c=(1-phi[1:])/(1-t[1:])
        return [norm(y),phi[-1],min(c),t[1:][np.argmin(c)]]
    print('probe',tag,p.n,h,*('%.8g'%a for a in [la.norm(e),gap,err,
          *la.svdvals(K/4),*sK,*la.svdvals(P/4),*report(v),*report(w)]),flush=True)
    if tag=='ref':
        print('K',h,json.dumps(np.stack([K.real,K.imag]).tolist()))
if __name__=='__main__':
    print('probe tag n h residual gap pressure K PperpK KperpP vnorm vSouth vgap lat wnorm wSouth wgap lat')
    p=SimpleNamespace(n=88,m=14,l=11,steps=196,degree=0,sigma=.075)
    f=SimpleNamespace(n=168,m=22,l=15,steps=340,degree=0,sigma=.075)
    z=np.zeros(25)
    z[:3]=[18.45,.72,3.]
    for j in range(23):
        z[9:11]=np.array([.26,.12])*(.20*j)
        z=solve(z,p)
        test(z,p,1.8,j)
        if j in [0,4,16,20,22]:
            test(solve(z,f),f,1.8,j)
    src,=(Path(__file__).parent/'devcloud/collar-1439').glob('*c3e85593.txt')
    a=[u for u in src.read_text().splitlines() if u.startswith('point ')][-1]
    z=np.array([float(x) for x in a[7:-1].split(',')][:25])
    for h in [1.15,1.5,1.8,1.94]:
        test(z,f,h,'ref')
    print('done')
