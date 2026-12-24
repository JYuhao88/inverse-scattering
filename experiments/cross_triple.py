"""Three-mode solve and rank-one splitting. Remote, exploratory, geometry certificate only."""
from cross_impedance import (np,linalg,frame,coordinates,grids,json,modes,
                             scale,pair,evaluate,report,sqrt,incident,normalized_layer)
from cross_tangent import direction
from cross_finish import certify
from cross_star import star
from pathlib import Path


def vech(J):
    return np.stack([J[0,0],J[1,1],J[2,2],np.sqrt(2)*J[0,1],
                     np.sqrt(2)*J[0,2],np.sqrt(2)*J[1,2]])


def scaling(z):
    m=modes(z)
    s=scale(z)
    s[3:]*=np.repeat(np.exp(-np.maximum(m-2,0)*z[1]),2)
    s[3:][np.repeat(abs(m)>7,2)]*=6.
    return s


def solve(z,p,sigma=0.,axis=None):
    for it in range(12):
        if min(star(z))<.02:
            raise ArithmeticError('star')
        e,T,X,G,dG,gap=chamber(z,p)
        f=np.diag(e)
        if axis is not None:
            a=X.T@axis
            a/=linalg.norm(a)
            f-=sigma*np.outer(a,a)
        if linalg.norm(f)<1.e-10:
            return z
        s=scaling(z)
        z=z-s*linalg.lstsq(T*s,vech(f))[0]
    raise ArithmeticError('correction')

def chamber(z,p):
    s,w,Y,d1,M,D = frame(p.n,p.m,p.l)
    x,L,dx,dL = coordinates(z,s,p.n)
    rho = x.real
    B = abs(L)**2*(1+.25/rho**2)
    Bp = (2*(dL*L.conj()[:,:,None]).real*(1+.25/rho**2)[:,:,None]
          -(.5*abs(L)**2/rho**3)[:,:,None]*dx.real)
    A = M/z[1]**2+np.diag(D)-Y.T@((w*B.ravel())[:,None]*Y)
    lam,U = linalg.eigh(A,driver="evd")
    j=p.first
    if not hasattr(p,"base"):
        p.base=j-int(abs(lam[j-1])<abs(lam[j+2]))
    j=p.base
    gap = min(lam[j]-lam[j-1],lam[j+3]-lam[j+2])
    if gap < 1.e-8:
        raise ArithmeticError("gap")
    X = U[:,j:j+3]
    E = -np.einsum("ij,ia,ik->jak",Y,(Y@X)*w[:,None],Bp.reshape(len(w),-1),optimize=True)
    E[:,:,1] -= 2*M@X/z[1]**3
    J = np.einsum('ia,ibk->abk',X,E,optimize=True)
    T=vech(J)
    e=lam[j:j+3]
    g = lam[None,j:j+3]-lam[:,None]
    g[j:j+3,:] = 1.
    y = np.einsum('ij,iak->jak',U,E,optimize=True)/g[:,:,None]
    y[j:j+3,:,:] = 0.
    # G c has normalized chamber Gram Re/Im(c)' Re/Im(c), modulo 2*pi.
    G = d1@X/z[1]**1.5
    dG = np.einsum('ij,jak->iak',d1@U,y,optimize=True)/z[1]**1.5
    dG[:,:,1] -= 1.5*G/z[1]
    return e,T,X,G,dG,gap


def pressure(z,p):
    e,T,X,G,H,gap=chamber(z,p)
    x,L,A,B=[v[0] for v in coordinates(z,[1],p.n)]
    S,J,q,dq,cS,cJ,tr=pair(x,L,A,B,p.steps)
    I=linalg.pinv(G)
    c=I@q
    r=G@c-q
    D=np.einsum('ijk,j->ik',H,c)-dq
    D-=G@(I@D)+I.conj().T@np.einsum('ijk,i->jk',H.conj(),r)
    den=linalg.norm(q)
    D=(D-r[:,None]*(q.conj()@dq).real/den**2)/den
    s=scale(z)
    N=s[:,None]*linalg.null_space(T*s)
    v=np.r_[r.real,r.imag]/den
    M=np.vstack((D.real,D.imag))@N
    v0=linalg.svdvals(np.column_stack((c.real,c.imag)))
    axis=np.cross(c.real,c.imag)
    axis/=linalg.norm(axis)
    sv=linalg.svdvals(T*scaling(z))
    phase=np.sqrt(.5*(1-abs(q@q)/den**2))
    vals=[linalg.norm(v),v0[-1]/v0[0],phase,gap,sv[-1],sv[0],
          linalg.norm(e),linalg.norm(M.T@v),cS,cJ,tr,*star(z)[[2,5]]]
    return (v,M,N,vals),X@axis


def split(tag,z,p):
    y,axis=pressure(z,p)
    for eps in [-.002,-.0001,.0001,.002]:
        try:
            w=solve(z,p,eps,axis)
            p.first=p.base+int(eps<0)
            print('split',tag,eps,linalg.norm(w-z),min(star(w)))
            report('double',tag,evaluate(w,p))
            if abs(eps)==.002:
                s=json.dumps(w.tolist())
                print('doublepoint',tag,eps,p.first,s,flush=True)
                certify(tag+str(eps),s)
        except (ArithmeticError,ValueError) as exc:
            print('splitfail',tag,eps,exc,flush=True)


def run(tag,z):
    p,q=grids(9)
    e,T,*_=chamber(z,p)
    print('seed',tag,p.base,*e,*linalg.svdvals(T*scaling(z)),flush=True)
    a=solve(z,p)
    y,axis=pressure(a,p)
    print('movement',tag,linalg.norm(a-z))
    report('triple',tag,y)
    print('triplepoint',tag,json.dumps(a.tolist()),flush=True)
    q.base=p.base
    w=solve(a,q)
    report('seedfine',tag,pressure(w,q)[0])
    split(tag+'-seed',w,q)
    if tag=='50b1':
        return
    for i in range(24):
        step=direction(y,a,1.35,True)
        if step is None:
            print('qpfail',tag,i,flush=True)
            break
        u,pred,grad,size,active=step
        for h in 2.**(-np.arange(9)):
            try:
                b=solve(a+h*u,p)
                yy,_=pressure(b,p)
            except (ArithmeticError,ValueError):
                continue
            if yy[3][1]>.02 and (y[3][0]**2-yy[3][0]**2)/(2*pred*h)>.05:
                y,a=yy,b
                print('move',tag,i+1,h,pred,grad,size,active,flush=True)
                report('follow',tag,y)
                break
        else:
            print('stopped',tag,i,pred,grad,flush=True)
            break
    print('endpoint',tag,json.dumps(a.tolist()),flush=True)
    report('frozen',tag,pressure(a,q)[0])
    b=solve(a,q)
    report('refine',tag,pressure(b,q)[0])
    print('endpointfine',tag,json.dumps(b.tolist()),flush=True)
    certify(tag,json.dumps(b.tolist()))
    split(tag+'-end',b,q)


if __name__=='__main__':
    data=Path('experiments/devcloud/tangent-1450/20261222T205756Z-6c210576.txt').read_text().splitlines()
    print('triplet tag err ratio phase gap smin smax projection grad condS condJ defect starI starA')
    seeds={x.split()[1]:json.loads(x.split(' ',2)[2]) for x in data if x.startswith('point ')}
    for tag in ['50b0','50b1']:
        try:
            run(tag,np.array(seeds[tag]))
        except (ArithmeticError,ValueError) as ex:
            print('stop',tag,ex,flush=True)
    print('done')
