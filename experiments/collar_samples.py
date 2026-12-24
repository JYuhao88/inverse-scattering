"""Conditioning of inward point control. Floating experiment on two grids."""
from cover_path import solve, one, np, la, gs, weights, json, SimpleNamespace
from band_front import modes
from spectral_torus import coordinates

def jet(points,p):
    assert np.all(points.real>0)
    B,Br,Bz=modes(points,p)
    a=points.real[:,None]
    return np.stack([B,Br-B/(2*a),Bz],axis=1)/np.sqrt(a)[:,None,:]

def run(z,p):
    z=solve(z,p)
    print("z",json.dumps(z.tolist()),flush=True)
    e,T,_,G,_,gap = gs.spectrum(z,p,True)
    coeff=np.abs(z[3::2]+1j*z[4::2])
    assert not np.any(coeff[:3]) and not np.any(coeff[5:])
    assert z[2]>2*coeff[3]+coeff[4] and z[0]>z[2]*np.exp(2*z[1])+np.sum(coeff)
    D,Q,cond=one(z,p,1.)
    C=la.pinv(G)@Q
    r=Q[:,1:]
    print("e gap jac cond",la.norm(e),gap,la.svdvals(T[:,[2,11,12]])[-1],cond,flush=True)
    X=coordinates(z,[1.6,2],p.n*3)[0]
    U,V=[jet(x,p)[:,:,1:].reshape(-1,p.degree+1) for x in X]
    for side in [0,p.n//2]:
        for n in [3,8,20,60]:
            y=coordinates(z,[2-1/n],p.n)[0][0,side]
            B=jet(np.array([y]),p)[0]
            rhs=B[:,0]
            for low in [0,4,10]:
                L=la.null_space(C[:,1+low:])
                H=np.pad(L,((low,0),(0,0)))
                for alpha in [1.e-3,1.e-8,1.e-13,1.e-18]:
                    M=np.vstack([r/np.sqrt(p.n),alpha*np.eye(p.degree+1)])@H
                    _,R=la.qr(M,mode='economic')
                    W=la.solve_triangular(R.T,H.T,lower=True).T
                    F=B[:,1:]@W
                    sv=la.svdvals(F)
                    h=W@la.lstsq(F,rhs,cond=1.e-14)[0]
                    checks = [sv[0], sv[-1],la.norm(B[:,1:]@h-rhs),la.norm(C[:,1:]@h),
                        la.norm(r@h)/np.sqrt(p.n),la.norm(D[:,1:]@h),
                        np.max(abs(U@h)),np.max(abs(V@h)),la.norm(h),la.norm(h/weights(p))]
                    print("cost",p.n,2*side//p.n,n,low,alpha,*("%.8g"%a for a in checks))
    print("end",p.n,flush=True)
    return z

if __name__=="__main__":
    p=SimpleNamespace(n=96,m=16,l=12,steps=184,degree=74,sigma=.075,obs=118)
    q=SimpleNamespace(n=156,m=22,l=16,steps=340,degree=94,sigma=.075,obs=182)
    z=np.zeros(25)
    z[:3]=[18.45,.72,3.]
    z[9:11]=[.26,.12]
    print("cost grid side n low alpha smax smin err drift press far inner A norm den")
    z=run(z,p)
    run(z,q)
