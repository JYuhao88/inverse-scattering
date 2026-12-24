"""Two radial graph walls, Dirichlet eigenspace and matched physical pressure.
Exploration only. DevCloud via experiments/run_remote.py.
"""
import os
for env in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","MKL_NUM_THREADS"):
    os.environ[env] = "1"
import argparse
import json
import numpy as np
from scipy import linalg as la, special as sp, optimize
from numpy.polynomial.legendre import legvander
from functools import lru_cache


def hankel(n,x,d=False):
    return sp.spherical_jn(n,x,d)+1j*sp.spherical_yn(n,x,d)


def crossing(i,j):
    # second root for i and first for j. Track consecutive sign changes.
    def shell(a,n,m):
        v = np.linspace(a+.01,a+21.,180)
        def f(b):
            return np.imag(hankel(n,b)/hankel(n,a))
        y = f(v)
        l = np.flatnonzero(y[:-1]*y[1:]<0)[m-1]
        return optimize.brentq(f,v[l],v[l+1])
    a = optimize.brentq(lambda r:shell(r,i,2)-shell(r,j,1),.25,16.)
    return a,shell(a,i,2)


def leg(t,l):
    V = legvander(t,l)
    n = np.arange(l+1)
    D = (np.roll(V,1,axis=1)-t[:,None]*V)*n/(1-t[:,None]**2)
    return V*np.sqrt(2*n+1),D*np.sqrt(2*n+1)


def coeff(z):
    m = len(z)//2
    return z[:m+1],np.r_[z[m+1],0.,z[m+2:]]


def var(t,m):
    V,D = leg(t,m)
    E = np.zeros((len(t),2*m+1,2))
    L = E.copy()
    for out,x in ((E,V),(L,D)):
        out[:,:m+1,0] = x
        out[:,m+1:,1] = np.delete(x,1,axis=1)
    return E,L

def guard(z,p):
    m = len(z)//2
    a,b = coeff(z)
    v = np.arange(m+1)
    V = legvander(np.cos(np.arange(513)*np.pi/512),m)*np.sqrt(2*v+1)
    err = v**2*np.sqrt(2*v+1)*.5*(np.pi/1024)**2
    def low(c):
        return min(V@c)-err@np.abs(c)
    return np.array([low(a)-.32, low(b-a)-.7, p.B+low(-b)-.7])


@lru_cache(None)
def grid(l,m,zsize):
    t,wt = sp.roots_legendre(max(2*m+7,3*zsize))
    s,ws = sp.roots_legendre(2*l+7)
    V,D = leg(t,m)
    P = legvander(s,l+1)
    j = np.arange(1,l+1)
    bubble = (P[:,j+1]-P[:,j-1])/(2*np.sqrt(2*j+1))
    grad = P[:,j]*np.sqrt(2*j+1)
    s = .5*(s+1)
    U = np.column_stack((1-s,bubble,s))
    E = np.column_stack((-np.ones_like(s),grad,np.ones_like(s)))
    def tensor(u,v):
        return np.einsum("ai,bj->abij",u,v).reshape(len(s)*len(t),-1)
    deriv = var(t,zsize)
    return (np.repeat(s,len(t)),np.tile(t,len(s)),np.kron(ws,wt)/4,
            tensor(U,V),tensor(E,V),tensor(U,D),
            *(np.tile(h,(len(s),1,1)) for h in deriv))


def stiffness(z,p,outer):
    s,t,w,F,S,T,V,E = grid(p.l,p.m,len(z)//2)
    u = s[:,None]
    if outer:
        r0,y0 = V[:,:,1],E[:,:,1]
        dr,dy,dL = (1-u)*r0,(1-u)*y0,-r0
        r,L = dr@z+s*p.B,p.B+dL@z
    else:
        dr = (1-u)*V[:,:,0]+u*V[:,:,1]
        dy = (1-u)*E[:,:,0]+u*E[:,:,1]
        dL = V[:,:,1]-V[:,:,0]
        r,L = dr@z,dL@z

    y = dy@z
    H = (1-t*t)/r**2
    dH = (-2*H/r)[:,None]*dr
    a,b,c = (1+H*y*y)/L,-H*y,H*L
    db = -dH*y[:,None]-H[:,None]*dy
    da = (-db*y[:,None]-dy*b[:,None]-dL*a[:,None])/L[:,None]
    dc = dH*L[:,None]+dL*H[:,None]
    K = S.T@((a*w)[:,None]*S+(b*w)[:,None]*T)
    K += T.T@((b*w)[:,None]*S+(c*w)[:,None]*T)
    K -= F.T@((w*L)[:,None]*F)
    def derivative(X):
        # dK applied to columns, with full endpoint rows retained
        def add(Y,J):
            return (Y.T@J.reshape(len(t),-1)).reshape(Y.shape[1],X.shape[1],-1)
        def mul(A):
            return (w[:,None]*(A@X))[:,:,None]
        f,k = mul(S),mul(T)
        return (add(S,f*da[:,None]+k*db[:,None])
              + add(T,f*db[:,None]+k*dc[:,None])-add(F,mul(F)*dL[:,None]))
    return K,derivative, (w*L,F)


def chamber(z,p,full=True):
    K,derivative,metric = stiffness(z,p,False)
    m = p.m+1
    ix = slice(m,-m)
    lam,U = la.eigh(K[ix,ix],driver="evd")
    j = p.i+p.j
    P = slice(j,j+2)
    gap = min(lam[j]-lam[j-1],lam[j+2]-lam[j+1])
    if gap < .0002:
        raise ArithmeticError("gap")
    X = U[:,P]
    Y = np.pad(X,((m,m),(0,0)))
    d = derivative(Y)
    E = np.einsum('ia,ibk->abk',X,d[ix],optimize=True)
    jac = np.stack((E[0,0],E[1,1],np.sqrt(2)*E[0,1]))
    if la.svdvals(jac*scales(z))[-1]<1.e-6:
        raise ArithmeticError("rank")

    data = np.r_[lam[P],0.],jac,gap
    if not full:
        return data
    div = lam[P][None,:]-lam[:,None]
    div[P] = 1.
    v = (U.T@d[ix].reshape(X.shape[0],-1)).reshape(d[ix].shape)/div[:,:,None]
    v[P] = 0.
    G = K[-m:,ix]@X
    dG = d[-m:]+(K[-m:,ix]@U@v.reshape(len(U),-1)).reshape(m,2,-1)
    weight,basis = metric
    f = basis@Y
    gram = f.T@(weight[:,None]*f)
    return (*data,G,dG,gram)


def exterior(z,p):
    K,derivative,_ = stiffness(z,p,True)
    m = p.m+1
    j = np.arange(m)
    B = p.B
    H = hankel(j,B)
    T = 1./B+hankel(j,B,True)/H
    K = K.astype(complex)
    K[-m:,-m:] -= np.diag(T)
    indices = slice(m,None)
    LU = la.lu_factor(K[indices,indices])
    load = np.zeros(len(K)-m,complex)
    load[-m:] = -1j*(1j)**(j%4)*np.sqrt(2*j+1)/(B*H)
    v = la.lu_solve(LU,load)
    X = np.r_[np.zeros(m),v][:,None]
    q = -K[:m,m:]@v
    d = derivative(X)[:,0]
    dq = -d[:m]+K[:m,m:]@la.lu_solve(LU,d[m:])
    return q,dq


def scales(z):
    m = len(z)//2
    f = .5/(np.arange(m+1)+1)**1.2
    return np.r_[f,np.delete(f,1)]


def project(z,p):
    for _ in range(9):
        if min(guard(z,p))<0:
            raise ArithmeticError('geometry')
        e,T,gap = chamber(z,p,False)
        if la.norm(e)<2.e-10:
            return z
        f = scales(z)
        z = z-f*la.lstsq(T*f,e)[0]
    raise ArithmeticError("retraction")

def vec(a):
    return np.r_[a.real,a.imag]


def evaluate(z,p):
    e,T,gap,G,D,gram = chamber(z,p)
    q,dq = exterior(z,p)
    h = la.pinv(G)
    c = h@q
    r = G@c-q
    L = np.einsum('iak,a->ik',D,c)-dq
    J = L-G@(h@L)-h.T@np.einsum('iak,i->ak',D,r)
    J -= np.outer(r,(q.conj()@dq).real)/la.norm(q)**2
    J,r = vec(J)/la.norm(q),vec(r)/la.norm(q)
    sc = scales(z)
    N = sc[:,None]*la.null_space(T*sc)
    M = J@N
    cols = la.cholesky(gram)@np.column_stack((c.real,c.imag))
    a,b = la.svdvals(cols)
    qa,qb = la.svdvals(np.column_stack((q.real,q.imag)))
    summary = [la.norm(r),la.norm(e),gap,*guard(z,p),la.norm(q),qb/qa,
               la.norm(cols),b/a,la.svdvals(T*sc)[-1],la.svdvals(M)[-1],
               la.norm(M.T@r),la.norm(q[-4:])/la.norm(q),la.norm(G[-4:])/la.norm(G)]
    return summary,r,M,N,q,G,c


def show(prefix,a):
    print(prefix,*("%.8g"%v for v in a[0]),flush=True)


def report(z,p,a):
    print('center',json.dumps(z.tolist()),flush=True)
    u = argparse.Namespace(**vars(p))
    u.m += 10
    u.l += 5

    u.B += .35
    try:
        fixed = evaluate(z,u)
        show("fixed",fixed)
        q = fixed[4]
        print("held pressure",la.norm(q-np.pad(a[4],(0,10)))/la.norm(q))
        y = project(z,u)
        print("move",la.norm(y-z))
        show("fine",evaluate(y,u))
    except ArithmeticError as exc:
        print("fine rejected",str(exc),flush=True)


def solve(p):
    a,b = crossing(p.i,p.j)
    assert b-a<3*np.pi
    z = np.zeros(2*p.order+1)
    z[0],z[p.order+1] = a,b
    p.B = b+4.4
    print("start",vars(p),json.dumps([a,b]),flush=True)
    print("pressure eig gap inner shell outer qnorm qphase camp phase sigT sigJ grad qtail Gtail")
    raw = evaluate(z,p)
    j = np.arange(p.m+1)
    exact = -1j*(1j)**(j%4)*np.sqrt(2*j+1)/(b*hankel(j,b))
    print("sphere",la.norm(raw[4]-exact)/la.norm(exact),la.norm(raw[0][1]))
    show("raw",raw)
    z = project(z,p)
    x = evaluate(z,p)
    show("projected",x)
    rng = np.random.default_rng(1443)
    radius = .48
    for l in range(p.count):
        _,r,M,N = x[:4]
        if l in [0,10,30]:
            v = rng.normal(size=M.shape[1])
            v /= la.norm(v)
            h = 2.e-5
            est = (evaluate(z+h*(N@v),p)[1]-evaluate(z-h*(N@v),p)[1])/(2*h)
            print("diff",l,la.norm(est-M@v)/la.norm(est),flush=True)
        U,S,V = la.svd(M,full_matrices=False)
        while radius>1.e-5:
            reg = 1.e-9
            while True:
                y = -V.T@((U.T@r)*S/(S*S+reg))
                if la.norm(y)<radius:
                    break
                reg *= 1.55

            try:
                trial = project(z+N@y,p)
                u = evaluate(trial,p)
                if u[0][0]<x[0][0]-1.e-10 and u[0][9]>p.floor:
                    z,x = trial,u
                    show(l+1,x)
                    radius = min(1.5*radius,1.)
                    break
            except ArithmeticError as ex:
                print("reject",l,str(ex),radius,flush=True)
            radius *= .48
        else:
            print("stop",l,flush=True)
            break
        if (l+1)%15==0 and l+1<p.count:
            report(z,p,x)
    report(z,p,x)


if __name__=="__main__":
    parser = argparse.ArgumentParser()
    for name,value in dict(i=0,j=4,m=18,l=10,order=8,count=40,floor=.04).items():
        parser.add_argument("--"+name,type=type(value),default=value)
    solve(parser.parse_args())
