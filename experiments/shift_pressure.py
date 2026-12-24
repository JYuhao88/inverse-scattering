"""Solve shifted critical angular slice directly. All checks exploratory."""
from cover_path import solve,np,la,gs,json,SimpleNamespace
from spectral_torus import coordinates

def trial(z,p):
    z=solve(z,p)
    ell=z[1]
    c=abs(z[9]+1j*z[10])
    b=abs(z[11]+1j*z[12])
    r0=z[0]-z[2]*np.exp(ell*2)-b-c
    r1=z[0]-z[2]*np.exp(ell)-b*np.exp(ell)-c*np.exp(2*ell)
    assert min(r0,r1)>0 and z[2]>b+2*c
    e,T,X,G,dG,gap=gs.spectrum(z,p,True)
    s,w,Y,d1,M,D=gs.frame(p.n,p.m,p.l)
    side=(-1.)**(np.arange(p.l)+1)
    Q=d1@(X*np.repeat(side,2*p.m+1)[:,None])/ell**1.5
    u,du=coordinates(z,s+1,p.n)[:2]
    v,dv=coordinates(z,s-1,p.n)[:2]
    B=du*dv.conj()*(1+1/(u+v.conj())**2)
    A=M/ell**2+np.diag(D)-Y.T@((w*B.ravel())[:,None]*Y)
    # Fix projections onto the first radial cos and sin columns.
    idx=[1,p.m+1]
    C=np.eye(len(D))[idx]
    Z=la.lu_factor(np.block([[A,C.T],[C,np.zeros((2,2))]]))
    h=np.cosh(ell)
    k=1j*np.sinh(ell)
    RHS=np.vstack((np.zeros((len(D),2)),np.array([[h,-k],[k,h]])@X[idx,:]))
    sol=la.lu_solve(Z,RHS)
    H=d1@sol[:-2]/ell**1.5
    n=8192
    def shifted(B,t):
        k=np.arange(-p.m,p.m+1)
        U=np.zeros((n,2),complex)
        U[k]=(np.fft.fft(B,axis=0)[k]/p.n)*np.exp(k*t)[:,None]
        return np.fft.ifft(U,axis=0)*n
    Z=shifted(H,0)
    J=shifted(G,ell)
    vec=np.array([1.,1j])
    q=shifted(Q,0)@vec
    _,L=coordinates(z,[0,2],n)[:2]
    def output(U):
        S=np.stack((q,-U@vec,q.conj(),-U@vec.conj()),axis=1).reshape(n,2,2)
        H=np.zeros_like(S)
        H[:,0,1]=H[:,1,1]=1/L[0].conj()
        H[:,1,0]=1/L[1]
        det=np.linalg.det(S)
        delta=np.angle(np.roll(det,-1)*np.conj(det))
        sm=np.linalg.svd(S@H*.5,compute_uv=False)
        j=np.argmin(sm[:,1])
        return [min(abs(det)),np.sum(delta)/(2*np.pi),max(abs(delta)),sm[j,1],j*2*np.pi/n]
    co=np.fft.fft(H,axis=0)/p.n
    print('row',p.n,p.m,p.l,*('%.10g'%x for x in [c,z[2]-b-2*c,min(r0,r1),la.norm(e),gap,
        la.norm(sol[-2:]),np.max(abs(co[[p.m,-p.m]])),np.max(abs(J-Z)),*output(Z),*output(J)]),flush=True)
    print('geom',json.dumps(z.tolist()),flush=True)
    return z

if __name__=='__main__':
    z=np.zeros(25)
    z[:3]=[18.45,.72,3.]
    print("row n m l |c| margin rho eig gap defect tail err det wind phase smin theta olddet oldwind oldphase oldmin oldtheta")
    p=SimpleNamespace(n=88,m=14,l=11)
    for i in range(23):
        z[9:11]=np.array([.26,.12])*(.20*i)
        z=solve(z,p)
        if i in [4,16,20,22]:
            for n,m,l in [(88,14,11),(152,21,16),(224,30,18)]:
                y=trial(z,SimpleNamespace(n=n,m=m,l=l))
            if i in [20,22]:
                trial(y,SimpleNamespace(n=240,m=36,l=21))
    print("done",flush=True)
