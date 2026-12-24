"""Remote three-mode pressure optimization with a shrinking beam budget.
Exploratory only, except the endpoint geometry check in release_cluster.
"""
from release_walk import (np, coordinates, frame, pair, beams, marg, guards,
    linalg, optimize, SimpleNamespace, Path, json, chamber, polish, certify, move, report)

def source():
    f=Path("experiments/devcloud/release-1458/20261223T002029Z-aaa0fc59.txt")
    return {r.split()[1]:np.array(json.loads(r.split(" ",2)[2]))
            for r in f.read_text().splitlines() if r.startswith("finepoint ")}

def read(z,p,cap):
    e,T,X,G,H,gap=chamber(z,p)
    x,L,dx,dL=[v[0] for v in coordinates(z,[1],p.n)]
    S,J,q0,dq0,cS,cJ,tr=pair(x,L,dx,dL,p.steps)
    fw=abs(L)**(-.5)
    df=-.5*(dL/L[:,None]).real
    G=G*fw[:,None]
    H=H*fw[:,None,None]+G[:,:,None]*df[:,None,:]
    I=linalg.pinv(G)
    den=linalg.norm(q0*fw)
    dden=((fw*q0).conj()@(fw[:,None]*(dq0+q0[:,None]*df))).real/den**2
    r0=(q0*fw-G@(I@(q0*fw)))/den
    a,w=np.polynomial.legendre.leggauss(p.nb)
    w=np.sqrt(w/2)
    b,br,bz=beams(x,.5+.35*a)
    Q=linalg.solve(J,L.real[:,None]*br+L.imag[:,None]*bz-1j*abs(L)[:,None]*b)*w
    B=Q*(fw/den)[:,None]
    B-=G@(I@B)
    U,s,V=linalg.svd(B,full_matrices=False)
    rhs=-s*(U.conj().T@r0)
    if cap>0:
        def f(v): return linalg.norm(rhs/(s*s+np.exp(v)))-cap
        mu=np.exp(optimize.brentq(f,-48.,8.))
        beta=V.conj().T@(rhs/(s*s+mu))
    else:
        mu=0.
        beta=np.zeros_like(w)
    q=q0+Q@beta
    h=dx/L[:,None]
    D=J-np.eye(p.n)+1j*abs(L)[:,None]*S
    dq=D@linalg.solve(S,-h.real*q[:,None])
    dq+=np.fft.ifft((1j*np.fft.fftfreq(p.n)*p.n)[:,None]*
                   np.fft.fft(h.imag*q[:,None],axis=0),axis=0)
    trace=linalg.norm(S@q-np.sqrt(x.real)*np.exp(1j*x.imag)-b@(w*beta))/den
    dq=fw[:,None]*(dq+q[:,None]*df)
    q=fw*q
    c=I@q
    r=G@c-q
    D=np.einsum('ijk,j->ik',H,c)-dq
    D-=G@(I@D)+I.conj().T@np.einsum('ijk,i->jk',H.conj(),r)
    D=(D-r[:,None]*dden)/den
    A=frame(z)
    N=A@linalg.null_space(T@A)
    v=np.r_[r.real,r.imag]/den
    M=np.vstack((D.real,D.imag))@N
    sig=linalg.svdvals(np.column_stack((c.real,c.imag)))
    vals=[linalg.norm(v),linalg.norm(r0),sig[-1]/sig[0],gap,linalg.norm(e),
          trace,cS,cJ,marg(z),linalg.svdvals(T@A)[-1],linalg.svdvals(M)[-1],
          linalg.norm(M.T@v),cap,linalg.norm(beta),sum(abs(w*beta)),mu,
          linalg.norm(B.conj().T@(r0+B@beta)+mu*beta),*z[:3]]
    return v,M,N,vals

def run(tag,z):
    def grid(n,m,l,r,nb):
        j={'61a':11,'50b':9}[tag]
        return SimpleNamespace(n=n,m=m,l=l,first=j,base=j,steps=r,nb=nb)
    p=grid(156,22,17,260,64)
    z=polish(z,p)
    for cap in (36.,12.,4.,0.):
        name=tag+'-'+str(int(cap))
        y=read(z,p,cap)
        report('start-'+name,y)
        for j in range(8):
            a,pred=move(z,y)
            for h in 2.**(-np.arange(9)):
                try:
                    w=polish(z+h*a,p)
                    yy=read(w,p,cap)
                except (ValueError,ArithmeticError):
                    continue
                if min(yy[-1][2]-.03,yy[-1][3]-.0001)>0 and (
                    y[-1][0]**2-yy[-1][0]**2>.08*h*pred>0):
                    try:
                        if marg(polish(w,grid(208,27,20,334,80)))<.004:
                            print("guard",name,j,h,flush=True)
                            continue
                    except (ValueError,ArithmeticError):
                        print("rim",name,j,h,flush=True)
                        continue
                    z,y=w,yy
                    report('step-%s-%d'%(name,j+1),y)
                    print('prediction',h,pred,flush=True)
                    break
            else:
                print('stopped',name,j,pred,flush=True)
                break
        u=np.random.default_rng(1459).normal(size=y[1].shape[1])
        u=u/linalg.norm(u)
        a=y[2]@u
        h=2.e-5
        f=(read(z+h*a,p,cap)[-1][0]**2-read(z-h*a,p,cap)[-1][0]**2)/(4*h)
        print('diff',name,f,y[0]@y[1]@u,flush=True)
        print('point',name,json.dumps(z.tolist()),flush=True)
        for pp in (grid(208,27,20,334,80),grid(240,31,22,380,100)):
            w=polish(z,pp)
            print('shift',name,linalg.norm(np.linalg.solve(frame(z),w-z)),flush=True)
            report('fine-'+name,read(w,pp,cap))
            if pp.n==240:
                print('finepoint',name,json.dumps(w.tolist()),flush=True)
                try:
                    certify(name,json.dumps(w.tolist()))
                except AssertionError:
                    print("unverified",name,flush=True)
if __name__=='__main__':
    print('key mixed pure ratio gap projection trace condS condJ star spectral_jac fixed_jac gradient cap norm tv mu dual R ell a')
    seeds=source()
    assert set(seeds)=={'50b','61a'}
    for tag,z in seeds.items():
        try:
            run(tag,z)
        except (ValueError,ArithmeticError) as exc:
            print("problem",tag,exc,flush=True)
    print('complete')
