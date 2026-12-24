"""Recover the pure axial wave on a double-eigenvalue slice.
Move the test to the outer boundary. Floating diagnostics, DevCloud only.
"""
from gram_shell import np, linalg, argparse, json, Path, spectrum, vector, two
from spectral_torus import coordinates
from collar_star import geometry_grid, starlike
from torus_pair import normalized_layer
from outer_layer import outer_pressure
from scipy.optimize import minimize


def scales(z):
    d = len(z)//4
    m = np.r_[np.arange(1-d,0),np.arange(2,d+2)]
    return np.r_[.55,.065,.23,np.repeat(.28/abs(m)*np.exp(np.maximum(0,m-2)*z[1]),2)]


def guard(z):
    m,E = geometry_grid(len(z)//4)
    c = np.r_[z[2],z[3::2]+1j*z[4::2]]
    delta = np.pi/len(E)
    lower = [z[2],z[1]-.28,1.35-z[1]]
    for t in (0,1):
        b = c*np.exp((t*m-2*np.maximum(m-1,0))*z[1])
        f,g = E@b,E@(b*m)
        total = np.sum(abs(b))
        lower.extend([min((f*E[:,0].conj()).real)-delta*np.sum(abs(b*(m-1))),
                      min((f.conj()*g).real)/total-delta*np.sum(abs(b*m*m)),
                      z[0]+min(f.real)-delta*np.sum(abs(b*m))])
    return np.array(lower)


def project(z,p):
    for i in range(7):
        if min(guard(z))<.02:
            raise ArithmeticError("shape")
        e,T = spectrum(z,p,False)
        if linalg.norm(e)<1.e-9:
            return z
        s = scales(z)
        z = z-s*linalg.lstsq(T*s,e)[0]
    raise ArithmeticError("spectral")


def slice_rows(x,dx,y,dy,G,dG,steps):
    # Receivers and sources have the same grid size. Reciprocity uses
    # transpose without conjugation.
    S,Sr,Sz = normalized_layer(x,y,steps)
    _,Tr,Tz = normalized_layer(y,x,steps)
    D = np.einsum('ij,jak->iak',S,dG,optimize=True)
    for h,k,A,B in [(dx.real,dy.real,Sr,Tr),(dx.imag,dy.imag,Sz,Tz)]:
        D += (A@G)[:,:,None]*h[:,None,:]
        D += np.einsum('ij,ja,jk->iak',B.T,G,k,optimize=True)
    C = S@G
    factor = np.sqrt(x.real)
    D = (D-.5*C[:,:,None]*(dx.real/x.real[:,None])[:,None,:])/factor[:,None,None]
    b = np.exp(1j*x.imag)
    return C/factor[:,None],D,b,1j*b[:,None]*dx.imag


def evaluate(z,p,level):
    e,T,X,G,dG,gap = spectrum(z,p,True)
    x,y,dx,dy = coordinates(z,[.06,.40,.72,1.],p.n)
    q,dq,cond,_ = outer_pressure(x[-1],y[-1],dx[-1],dy[-1],p.steps)
    if cond>1.e5:
        raise ArithmeticError("layer")
    data = [slice_rows(x[i],dx[i],x[-1],dx[-1],G,dG,p.steps) for i in range(3)]
    data.append((G,dG,q,dq))
    weights = np.array([[1.,1.,0.,0.],[1.,1.,2.,0.],[.4,.4,1.,1.],[.1,.1,.3,2.]])[level]
    weights = weights/linalg.norm(weights)
    blocks = []
    diagnostics = []
    for (A,H,b,db),w in zip(data,weights):
        u = linalg.lstsq(A,b)[0]
        den = linalg.norm(b)
        diagnostics.append(linalg.norm(A@u-b)/den)
        h = (b.conj()@db).real/den**2
        blocks.append([w*a/den for a in (A,H-A[:,:,None]*h,b,db-b[:,None]*h)])
    C,D,B,F = [np.concatenate(v) for v in zip(*blocks)]
    inv = linalg.pinv(C)
    c = inv@B
    r = C@c-B
    L = np.einsum("ijk,j->ik",D,c)-F
    J = L-C@(inv@L)-inv.conj().T@np.einsum('ijk,i->jk',D.conj(),r)
    s = scales(z)
    N = s[:,None]*linalg.null_space(T*s)
    M = vector(J)@N
    v = vector(r)
    a = linalg.svdvals(two(c))
    allrows = [linalg.norm(A@c-b)/linalg.norm(b) for A,_,b,_ in data]
    stats = [linalg.norm(v), *allrows, *diagnostics, a[1]/a[0],
             min(guard(z)),min(starlike(z,z[1])),gap,cond,linalg.norm(e),
             linalg.svdvals(T*s)[-1],linalg.svdvals(M)[-1],linalg.norm(M.T@v),z[0],z[1]]
    return v,M,N,stats


def report(prefix,a):
    print(prefix,*("%.8g"%v for v in a[3]),flush=True)


def direction(z,a,radius):
    r,M,N,_ = a
    U,S,V = linalg.svd(M,full_matrices=False)
    reg = 1.e-6
    while True:
        d = -V.T@((U.T@r)*S/(S*S+reg))
        if linalg.norm(d)<=radius:
            break
        reg *= 2.
    g = guard(z)
    if min(g) < .12:
        D = np.array([(guard(z+1.e-6*v)-guard(z-1.e-6*v))/2.e-6 for v in N.T]).T
        if min(g+D@d)<.042:
            h = M.T@M+reg*np.eye(len(d))
            b = M.T@r
            fun = lambda v: (.5*(h@v)+b)@v
            jac = lambda v: h@v+b
            off = np.maximum(g-.042,.35*(g-.02))
            res = minimize(fun,np.zeros_like(d),jac=jac,method='SLSQP',
                constraints=dict(type='ineq',fun=lambda v:off+D@v,jac=lambda v:D),
                options=dict(ftol=1.e-12,maxiter=100))
            if res.success:
                d = res.x
    return N@d


def refine(z,p,level):
    print("point",json.dumps(z.tolist()),flush=True)
    q = argparse.Namespace(n=2*p.n,m=p.m+6,l=p.l+4,steps=2*p.steps)
    report("finer",evaluate(z,q,level))
    zz = project(z,q)
    report("reproject",evaluate(zz,q,level))
    print("shift",linalg.norm(zz-z),flush=True)


def run(p):
    src, = (Path(__file__).parent/"devcloud/double-1440").glob("*0c68a4fc.txt")
    row = [x for x in src.read_text().splitlines() if x.startswith("point ")][p.index]
    z = np.array(json.loads(row[6:])[0])
    print(vars(p))
    print("obj sameC_06 _40 _72 _wall best_06 _40 _72 _wall columnratio trueguard doubledguard gap condS cluster sT sJ grad R ell")
    z = project(z,p)
    for level in ([3] if p.wall else range(4)):
        a = evaluate(z,p,level)
        report("begin%d"%level,a)
        if level==0 or p.wall:
            d = np.random.default_rng(1441).normal(size=a[1].shape[1])
            d /= linalg.norm(d)
            h = 1.e-5
            up,um = [evaluate(z+t*(a[2]@d),p,level)[0] for t in (h,-h)]
            print("derivative",linalg.norm((up-um)/(2*h)-a[1]@d)/linalg.norm(a[1]@d))
        radius = .32
        for j in range(p.limit):
            while radius>1.e-5:
                dz = direction(z,a,radius)
                try:
                    trial = project(z+dz,p)
                    b = evaluate(trial,p,level)
                    if b[3][0] < a[3][0]-1.e-10 and b[3][9]>.02:
                        z,a = trial,b
                        radius = min(.6,1.45*radius)
                        report(j+1,a)
                        break
                except ArithmeticError as ex:
                    print("reject",ex,radius)
                radius *= .45
            else:
                print("floor",guard(z))
                break
        refine(z,p,level)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    for name,value in dict(n=68,m=12,l=11,steps=96,limit=18,index=-1).items():
        parser.add_argument("--"+name,type=int,default=value)
    parser.add_argument("--wall",action="store_true")
    run(parser.parse_args())
