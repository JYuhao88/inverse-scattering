"""Two-wall high-frequency pressure symbol. Remote exploratory computations."""
from cover_path import solve, np, la, gs, json, SimpleNamespace
from spectral_torus import coordinates

def checks(z,p,full=False):
    ell=z[1]
    a=z[2]
    D,C=abs(z[11]+1j*z[12]),abs(z[9]+1j*z[10])
    margin=(a-D-2*C,z[0]-a*np.exp(2*ell)-D-C)
    if min(margin)<=0:
        print('stop geom',margin,flush=True)
        return None
    e,T,X,G,dG,gap=gs.spectrum(z,p,True)
    # The radial Cholesky transform mixes degrees of the same parity only.
    side=(-1.)**(np.arange(p.l)+1)
    Q=gs.frame(p.n,p.m,p.l)[3]@(X*np.repeat(side,2*p.m+1)[:,None])/ell**1.5
    n=4096
    def shifted(A,t):
        k=np.arange(-p.m,p.m+1)
        H=np.zeros((n,2),complex)
        H[k]=(np.fft.fft(A,axis=0)[k]/p.n)*np.exp(k*t)[:,None]
        return np.fft.ifft(H,axis=0)*n
    v=np.array([1.,1j])
    q=shifted(Q,0)@v
    q1=shifted(G,ell)@v
    q2=shifted(G,-ell)@v
    qR=shifted(G,0)@v
    if np.imag(np.sum(np.conj(q)*np.roll(q,-1)))<0:
        q,q1,q2,qR=q.conj(),q2.conj(),q1.conj(),qR.conj()
    X,L,_,_=coordinates(z,[0,2],n)
    assert np.all(X.real>0)
    S=np.stack((q,-q1,q.conj(),-q2.conj()),axis=1).reshape(n,2,2)
    H=np.zeros_like(S)
    H[:,0,1]=H[:,1,1]=1/L[0].conj()
    H[:,1,0]=1/L[1]
    M=S@H*.5
    det=np.linalg.det(S)
    def wind(h):
        a=np.angle(np.roll(h,-1)*np.conj(h))
        return np.sum(a)/(2*np.pi),max(abs(a))
    ss=np.linalg.svd(S,compute_uv=False)
    sm=np.linalg.svd(M,compute_uv=False)
    im=np.argmin(sm[:,1])
    print('row',p.n,*('%.9g'%x for x in [C,a,z[11],z[12],*margin,la.norm(e),gap,
        la.svdvals(T[:,[2,11,12]])[-1],min(abs(q)),min(abs(qR)),min(abs(det)),
        *wind(det),min(ss[:,1]),sm[im,1],max(sm[:,0]),im*2*np.pi/n]),flush=True)
    if full:
        print('geom',json.dumps(z.tolist()),flush=True)
        f=np.fft.fft(M,axis=0)/n
        for width in [16,48,96]:
            for guard in [0,24]:
                Z=f[np.arange(-guard,width+guard)[:,None]-np.arange(width)[None,:]]
                Z=Z.transpose(0,2,1,3).reshape(2*(width+2*guard),2*width)
                b=la.svdvals(Z)
                print('block',width,guard,*('%.9g'%x for x in [b[-1],b[-2],b[0]]))
    return sm[im,1]
if __name__=='__main__':
    p=SimpleNamespace(n=88,m=14,l=11)
    r=SimpleNamespace(n=128,m=19,l=14)
    q=SimpleNamespace(n=176,m=23,l=16)
    print("row n c2 a dr di deriv rho eig gap jac qi qo det winding phstep ss sm max arg")
    z=np.zeros(25)
    z[:3]=[18.45,.72,3.]
    for i in range(25):
        z[9:11]=np.array([.26,.12])*(.20*i)
        try:
            z=solve(z,p)
            s=checks(z,p)
            if s is None:break
            if i%4==0 or s<.01:
                y=solve(z,r)
                checks(y,r)
                checks(solve(y,q),q,True)
        except (ValueError,ArithmeticError) as ex:
            print("stop projection",i,ex,flush=True)
            break
    print("done",flush=True)
