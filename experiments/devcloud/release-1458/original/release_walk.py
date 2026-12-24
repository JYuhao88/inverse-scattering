"""Three-mode area pressure continuation. Remote floating trials."""
from physical_release import (np, coordinates, frame, pair, beams, marg, guards,
    linalg, optimize, SimpleNamespace, Path, json)
from release_cluster import chamber, polish, certify

def source():
    f=Path("experiments/devcloud/release-1458/20261223T001456Z-ef7bcf18.txt")
    return {r.split()[1]:np.array(json.loads(r.split(' ',2)[2]))
            for r in f.read_text().splitlines() if r.startswith('three ')}

def read(z,p):
    e,T,X,G,H,gap=chamber(z,p)
    x,L,dx,dL=[v[0] for v in coordinates(z,[1],p.n)]
    S,J,q,dq,cS,cJ,tr=pair(x,L,dx,dL,p.steps)
    fw=abs(L)**(-.5)
    df=-.5*(dL/L[:,None]).real
    q=q*fw
    G=G*fw[:,None]
    H=H*fw[:,None,None]+G[:,:,None]*df[:,None,:]
    dq=dq*fw[:,None]+q[:,None]*df
    I=linalg.pinv(G)
    c=I@q
    r=G@c-q
    D=np.einsum('ijk,j->ik',H,c)-dq
    D-=G@(I@D)+I.conj().T@np.einsum('ijk,i->jk',H.conj(),r)
    den=linalg.norm(q)
    D=(D-r[:,None]*(q.conj()@dq).real/den**2)/den
    A=frame(z)
    N=A@linalg.null_space(T@A)
    v=np.r_[r.real,r.imag]/den
    M=np.vstack((D.real,D.imag))@N
    sig=linalg.svdvals(np.column_stack((c.real,c.imag)))
    t=np.linspace(.15,.85,701)
    b,br,bz=beams(x,t)
    Q=fw[:,None]*linalg.solve(J,L.real[:,None]*br+L.imag[:,None]*bz-1j*abs(L)[:,None]*b)
    cost=linalg.norm(r)**2/np.max(abs(r.conj()@Q))
    Ls=linalg.svdvals(M)
    vals=[linalg.norm(v),cost,sig[-1]/sig[0],gap,linalg.norm(e),tr,cS,cJ,
        marg(z),linalg.svdvals(T@A)[-1],Ls[-1],linalg.norm(M.T@v),*z[:3]]
    return v,M,N,vals

def report(tag,y):
    print(tag,*('%.9g'%v for v in y[-1]),flush=True)

def move(z,y):
    v,M,N=y[:3]
    h,dh=guards(z,512)
    B=dh@N
    sel=h<.55
    A=B[sel]; b=h[sel]
    C=optimize.LinearConstraint(A,.009-b,np.inf)
    H=M.T@M+.00042*np.eye(len(z)-6)
    g=M.T@v
    op=optimize.minimize(lambda u:.5*u@H@u+g@u,np.zeros(len(g)),
        method='SLSQP',jac=lambda u:H@u+g,
        bounds=[(-.8,.8)]*len(g),constraints=[C] if len(b) else [],
        options={'ftol':1.e-10,'maxiter':160})
    if not op.success: print('qp',op.message,flush=True)
    u=op.x
    return N@u,-u@g

def run(tag,z):
    def grid(n,m,l,r):
        return SimpleNamespace(n=n,m=m,l=l,first=2*int(tag[0])-1+int(tag[1]),steps=r)
    p=grid(112,18,13,196)
    z=polish(z,p)
    y=read(z,p)
    report('start-'+tag,y)
    for j in range(14):
        a,pred=move(z,y)
        for h in 2.**(-np.arange(10)):
            try:
                w=polish(z+h*a,p)
                yy=read(w,p)
            except (ValueError,ArithmeticError):
                continue
            if min(yy[-1][2]-.03,yy[-1][3]-.0001)>0 and (
                y[-1][0]**2-yy[-1][0]**2>.08*h*pred>0):
                z,y=w,yy
                report('step-%s-%d'%(tag,j+1),y)
                print('prediction',h,pred,flush=True)
                break
        else:
            print('stopped',tag,j,pred,flush=True)
            break
    print('point',tag,json.dumps(z.tolist()),flush=True)

    u=np.random.default_rng(1458).normal(size=len(z)-3)
    u=u/linalg.norm(u)
    a=y[2]@u
    h=1.e-5
    f=(read(z+h*a,p)[0]-read(z-h*a,p)[0])/(2*h)
    print('diff',tag,linalg.norm(f-y[1]@u)/linalg.norm(f),flush=True)
    for q in (grid(156,22,17,260),grid(208,27,20,334)):
        report('frozen-'+tag,read(z,q))
        w=polish(z,q)
        print('shift',tag,linalg.norm(np.linalg.solve(frame(z),w-z)),flush=True)
        report('fine-'+tag,read(w,q))
        certify(tag+str(q.n),json.dumps(w.tolist()))
        print('finepoint',tag,json.dumps(w.tolist()),flush=True)

if __name__=="__main__":
    print('key error sampled_cost ratio gap projection defect condS condJ star spectral_jac pressure_jac gradient R ell a')
    for tag,z in source().items():
        try: run(tag,z)
        except (ValueError,ArithmeticError) as ex: print('stopped',tag,ex,flush=True)
    print('complete')
