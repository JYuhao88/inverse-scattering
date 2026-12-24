"""Three real parameters for an exact double Dirichlet chamber.
Run via experiments/run_remote.py on DevCloud.  Proof in double-1440.md.
"""
from certify_collar import A, C, data, potential, acb_mat, np, argparse, root
from flint import arb_mat


def dagger(X):
    return acb_mat([[X[i, j].conjugate() for i in range(X.nrows())]
                    for j in range(X.ncols())])


def dotnorm(X):
    return sum(abs(x)**2 for x in X.entries()).sqrt().upper()


def normh(X):
    return max(sum(abs(X[i, j]) for j in range(X.ncols())).upper()
               for i in range(X.nrows()))


def pack(H):
    return [H[0, 0].real, H[1, 1].real, A(2).sqrt()*H[0, 1].real]


def realframe(H, modes, M, N):
    # The float eigensolver supplies proposals only. Enforce the real symmetry
    # by copying conjugate pairs into the ball-arithmetic version.
    n = len(modes)
    T = np.zeros((n,n), complex)
    for i, (k, m) in enumerate(modes):
        if m == 0:
            T[i, i] = 1.
        if m > 0:
            j = i-2*m
            T[i, i] = T[j, i] = 1./np.sqrt(2.)
            T[j, j], T[i, j] = 1j/np.sqrt(2.), -1j/np.sqrt(2.)
    P = np.array([[complex(H[i, j]) for j in range(n)] for i in range(n)])
    val, U = np.linalg.eigh((T.conj().T@P@T).real)
    print("proposed", val[:4], flush=True)
    U = T@U
    mat = [[C(0)]*n for _ in range(n)]
    for i,(k,m) in enumerate(modes):
        if m >= 0:
            for j in range(n):
                z = U[i, j]
                x = C(A(z.real.item()), A(z.imag.item()) if m else 0)
                mat[i][j] = x
                mat[i-2*m][j] = x.conjugate()
    seq = [1, 2, 0]+list(range(3, n))
    V = acb_mat([[row[j] for j in seq] for row in mat])
    W = [1., 1.]+[float(1/np.sqrt(abs(val[j]))) for j in seq[2:]]
    return V, [A(x) for x in W]


def part(X,i,j,r,c):
    return acb_mat([[X[a,b] for b in range(j,j+c)] for a in range(i,i+r)])


def derivative(f, m, a, ell, modes, N):
    # Compression of -2 Re(conj(L) m a w^m).
    T = {}
    for j,b in f.items():
        t = (j+m)*ell
        z = -m*a*j*b.conjugate()
        for k in range(2*N+1):
            val = (t*((-1)**k*t.exp()-1)/(t*t+(k*A.pi())**2)
                   if j+m else A(int(k == 0)))
            for u,p in ((m-j,z),(j-m,z.conjugate())):
                T[u,k] = T.get((u,k),C(0))+val*p
    zero = C(0)
    return acb_mat([[T.get((i-j,abs(n-k)),zero)-T.get((i-j,n+k),zero)
                     for k,j in modes] for n,i in modes])


def prep(name, d, M, N, T):
    R, ell, f, q, grad = data(name,d,-1)
    modes = [(n, m) for n in range(1,N+1) for m in range(-M,M+1)]
    n = len(modes)
    pi2 = (A.pi()/ell)**2
    high = min(((N+1)**2*pi2).lower(), (pi2+(M+1)**2).lower())
    rho = (R*(1-q)).lower()
    tau = (high-grad**2*(1+1/(4*rho**2))).lower()
    print("dimension",n,"tau",tau,flush=True)
    assert tau > 0
    B = potential(R,ell,f,q,grad,d,M,N,T,modes,1)
    E = potential(R,ell,f,q,grad,d,M,N,T,modes,2)
    L = -B
    for i,(k,j) in enumerate(modes):
        L[i,i] += k*k*pi2+j*j
    V,W = realframe(L,modes,M,N)
    herm = dagger(V)
    VV = herm*V
    for i in range(n):
        VV[i,i] -= 1
    eps = normh(VV)
    assert eps < A("1e-7")
    x = (1+eps).sqrt().upper()
    y = max(x*max(W[2:]),1/tau.sqrt()).upper()
    A0 = herm*(L*V)
    QB = herm*((E-B*B)*V)
    for i in range(n):
        for j in range(n):
            A0[i,j] *= W[i]*W[j]
            QB[i,j] *= W[i]*W[j]/tau
    H = part(A0,0,0,2,2)
    res = dotnorm(H)
    off = (dotnorm(part(A0,2,0,n-2,2))**2+
           abs(QB[0,0])+abs(QB[1,1])).sqrt().upper()
    for i in range(2,n):
        A0[i,i] -= -1 if i == 2 else 1
    dy = normh(part(A0,2,2,n-2,n-2))
    mix = normh(part(QB,2,2,n-2,n-2)).sqrt().upper()
    print("frame",eps,"x y",x,y,"res",res,"off",off,"dy mix",dy,mix,flush=True)
    X = part(V,0,0,n,2)
    rows = []
    for m,a in [(1,C((-ell).exp())),(-1,C(1)),(-1,C(0,1))]:
        D = derivative(f,m,a,ell,modes,N)
        rows.append(pack(dagger(X)*(D*X)))
    JT = arb_mat(rows)
    Jinv = JT.inv()
    K = dotnorm(Jinv)
    print("J inverse F",K,flush=True)
    return x,y,res,off,dy,mix,K,grad,rho,ell,R,f


def attempt(p,r):
    x,y,res,off,dy,mix,K,grad,rho,ell,R,f = p
    # sup |dF| and |dL|, from Euclidean parameter norm
    a = A(2).sqrt()
    h = rho-a*r
    G = grad+a*r
    assert h > 0
    err = 2*a*a*r+2*a*G/(4*h*h)+a*G**2/(2*h**3)
    noise = 2*a*grad+err
    delta = r*noise
    den = 1-dy-mix-y*y*delta
    if not den > 0:
        return False
    beta = 1/den
    b = off+a*y*x*delta  # two columns in Hilbert-Schmidt norm
    Z = K*(a*x*x*err+2*b*beta*y*x*noise+b*b*beta**2*y*y*noise)
    Y = K*(res+off**2/(1-dy-mix))
    print("radius",r,"Y",Y.upper(),"Z",Z.upper(),"sum", (Y/r+Z).upper(), flush=True)
    if not Y/r+Z < 1:
        return False
    for s in (A(0),2*ell):
        size = sum(abs(v)*(m*s).exp() for m,v in f.items())
        slope = sum(abs(v*m)*(m*s).exp() for m,v in f.items())
        change = ((s-ell).exp()+(-s).exp())*r
        assert size+change < R and change < 1
        assert change*(size+slope+change) < A("0.30")
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    for name, default in dict(d=6,M=13,N=12,T=40).items():
        parser.add_argument("--"+name,type=int,default=default)
    parser.add_argument("name",choices=["c3e85593","bfbff160","1083614f"])
    a = parser.parse_args()
    assert a.d == (12 if a.name=="1083614f" else 6)
    p = prep(a.name,a.d,a.M,a.N,a.T)
    ok = any(attempt(p,A(r)) for r in ("1e-5","2e-5","5e-5","1e-4","2e-4","4e-4","8e-4","1e-3"))
    print(a.name,"exact double",ok,flush=True)
    assert ok
