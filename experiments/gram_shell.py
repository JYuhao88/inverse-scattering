"""Gram-preserving double-cluster continuation, exploratory floating arithmetic.
Outer equal-curve rule and dS from outer_layer.py; use run_remote.py.
"""
import os
for key in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS"):
    os.environ[key] = "1"
import argparse
import json
from functools import lru_cache
from pathlib import Path
import numpy as np
from numpy import pi, sqrt, exp
from scipy import special, linalg
from spectral_torus import coordinates
from collar_joint import basis
from collar_star import starlike
from joint_torus import beams
from torus_pair import rule, rms


def layer(x, speed, dx, dspeed, steps, latitudes, W, bcoef):
    x = np.asarray(x, dtype=np.complex128)
    speed = np.asarray(speed, dtype=np.complex128)
    dx = np.asarray(dx, dtype=np.complex128)
    dspeed = np.asarray(dspeed, dtype=np.complex128)
    n = x.size
    if (x.shape != (n,) or speed.shape != (n,) or n == 0 or n % 2
            or dx.ndim != 2 or dx.shape[0] != n or dspeed.shape != dx.shape
            or steps < 2 or steps % 2):
        raise ValueError("need even n and steps, and compatible curve/column shapes")
    rho = x.real
    if np.any(rho <= 0) or np.any(abs(speed) == 0):
        raise ValueError("curve must be off axis and regular")

    # Every off-diagonal entry depends only on h and L, apart from a fixed
    # angular log correction.  Accumulate the two partials once per matrix.
    i = np.arange(n)
    ii = (i, i)
    dr = rho[:, None] - rho[None, :]
    dy = x.imag[:, None] - x.imag[None, :]
    h = dr*dr + dy*dy
    if np.count_nonzero(h == 0) != n:
        raise ValueError("coincident distinct grid points")
    L = 2*np.sqrt(rho[:, None]*rho[None, :])
    L2 = L*L
    den = np.sqrt(h + L2)
    m = h/(h + L2)
    m[ii] = 1.
    static = L/den * special.ellipkm1(m)
    static[ii] = np.log(4*L[ii]/abs(speed))
    # d[sqrt(1-m) K(1-m)]/dm = -E(1-m)/(2*m*sqrt(1-m)).
    # On the diagonal dL/L remains, and -Re(dspeed/speed) is added later.
    e = special.ellipe(1-m)
    sh = np.zeros_like(h)
    np.divide(-.5*e*L/den, h, out=sh, where=(h != 0))
    sl = e/den
    sl[ii] = 1./L[ii]

    dyn = np.zeros_like(h, dtype=complex)
    dh = np.zeros_like(dyn)
    dl = np.zeros_like(dyn)
    sn2, weights = rule(steps)
    for s, wt in zip(sn2, weights):
        r = np.sqrt(h + L2*s)
        z = np.expm1(1j*r)
        dyn += wt*z/r
        # d[expm1(i*r)/r]/d(r^2), using expm1 for the small-r real part.
        g = (.5*wt)*(1j*r*z + (1j*r-z))/(r*r*r)
        dh += g
        dl += s*g

    C = np.zeros_like(h)
    ch = np.zeros_like(h)
    cl = np.zeros_like(h)
    distance = np.sqrt(h)
    for j in range(steps//2):
        angle = np.pi*(j+.5)/steps
        c = np.cos(angle)
        s = np.sin(angle)**2
        t = distance*c
        root = np.sqrt(1+h*s/L2)
        val = np.cos(t)/root
        C += val
        # np.sinc(t/pi) supplies the continuous derivative at h=0.
        p = val*s/(L2+h*s)
        ch -= .5*(c*c*np.sinc(t/np.pi)/root + p)
        cl += (h/L)*p
    C *= 2/steps
    ch *= 2/steps
    cl *= 2/steps
    offset = (i[:, None]-i[None, :]) % n
    chord = abs(-np.expm1(2j*np.pi*i/n))
    chord[0] = 1.
    freq = abs(np.fft.fftfreq(n)*n)
    log_series = -.5/np.maximum(1., freq)
    log_series[0] = 0.
    corr = (np.log(chord)-np.fft.fft(log_series).real)[offset]
    S = (static + L*dyn + C*corr)/n
    Sh = (sh + L*dh + ch*corr)/n
    Sl = (sl + dyn + 2*L2*dl + cl*corr)/n
    Sh[ii] = 0.  # h_ii is identically zero under simultaneous variation.

    lu = linalg.lu_factor(S)
    B, Br, Bz = beams(x,latitudes)
    allq = linalg.lu_solve(lu, B)
    table = allq[:,1:]@W
    q = allq[:,0]+table@bcoef
    # dh_ij=2 dr_ij (dx_i.real-dx_j.real)+2 dy_ij (dx_i.imag-dx_j.imag).
    # dL_ij/L_ij=.5 (dx_i.real/rho_i + dx_j.real/rho_j).
    # Form dS*q by three matrix products, without an n*n*p tensor.
    X = dx.real
    Y = dx.imag
    Z = X/rho[:, None]
    T = (2*Sh)*q[None, :]
    A = T*dr
    B = T*dy
    H = (.5*L*Sl)*q[None, :]
    dSq = (A.sum(axis=1)[:, None]*X - A@X
           + B.sum(axis=1)[:, None]*Y - B@Y
           + H.sum(axis=1)[:, None]*Z + H@Z
           - (q[:, None]/n)*(dspeed/speed[:, None]).real)
    mu = np.r_[1., W@bcoef]
    drhs = (Br@mu)[:,None]*X+(Bz@mu)[:,None]*Y
    dq = linalg.lu_solve(lu, drhs-dSq)
    return q,dq,table,allq[:,0],np.linalg.cond(S)


@lru_cache(None)
def frame(n,m,l):
    x,w = special.roots_legendre(2*l+8)
    s = (1+x)/2
    w = .5*w
    # Orthonormal polynomial bubbles; derivative at the two ends.
    deg = np.arange(l)
    V = special.eval_legendre(deg[None,:],x[:,None])
    Z = V*(1-x[:,None]**2)
    H = linalg.inv(linalg.cholesky(Z.T@(w[:,None]*Z)))
    Vp = np.polynomial.legendre.legvander(x,l)[:,1:]
    D = (2*(deg+1)*(x[:,None]*V-Vp)-4*x[:,None]*V)@H
    a = 2*pi*np.arange(n)[:,None]/n
    k = np.arange(1,m+1)
    T = np.column_stack((np.ones(n),sqrt(2)*np.cos(a*k),sqrt(2)*np.sin(a*k)))
    W = np.kron(Z@H,T)
    d1 = np.kron(-4*np.ones(l)@H,T)
    mass = np.kron(D.T@(w[:,None]*D),np.eye(2*m+1))
    order = np.tile(np.r_[0,k**2,k**2],l)
    return s,np.repeat(w/n,n),W,d1,mass,order


def spectrum(z,p,full):
    s,w,Y,d1,M,D = frame(p.n,p.m,p.l)
    x,L,dx,dL = coordinates(z,s,p.n)
    rho = x.real
    B = abs(L)**2*(1+.25/rho**2)
    Bp = (2*(dL*L.conj()[:,:,None]).real*(1+.25/rho**2)[:,:,None]
          -(.5*abs(L)**2/rho**3)[:,:,None]*dx.real)
    A = M/z[1]**2+np.diag(D)-Y.T@((w*B.ravel())[:,None]*Y)
    lam,U = linalg.eigh(A,driver="evd")
    gap = min(lam[1]-lam[0],lam[3]-lam[2])
    if gap < .08:
        raise ArithmeticError("gap")
    X = U[:,1:3]
    E = -np.einsum("ij,ia,ik->jak",Y,(Y@X)*w[:,None],Bp.reshape(len(w),-1),optimize=True)
    E[:,:,1] -= 2*M@X/z[1]**3
    J = np.einsum('ia,ibk->abk',X,E,optimize=True)
    T = np.stack((J[0,0],J[1,1],sqrt(2)*J[0,1]))
    e = np.r_[lam[1:3],0.]
    if not full:
        return e,T
    g = lam[None,1:3]-lam[:,None]
    g[1:3,:] = 1.
    y = np.einsum('ij,iak->jak',U,E,optimize=True)/g[:,:,None]
    y[1:3,:,:] = 0.
    # G c has normalized chamber Gram Re/Im(c)' Re/Im(c), modulo 2*pi.
    G = d1@X/z[1]**1.5
    dG = np.einsum('ij,jak->iak',d1@U,y,optimize=True)/z[1]**1.5
    dG[:,:,1] -= 1.5*G/z[1]
    return e,T,X,G,dG,gap


def sc(z):
    return np.r_[.5,.055,.22,np.full(len(z)-3,.075)]


def project(z,p,initial=False):
    for it in range(7):
        if not (.3 < z[1] < 1.1 and min(starlike(z,z[1])) > .006):
            raise ArithmeticError("wall")
        e,T = spectrum(z,p,False)
        if linalg.norm(e) < 1.e-9:
            return z
        if initial:
            z = z.copy()
            idx = [2,len(z)//2-1,len(z)//2]
            z[idx] -= linalg.solve(T[:,idx],e)
        else:
            z = z-sc(z)*linalg.lstsq(T*sc(z),e)[0]
    raise ArithmeticError("retraction")


def two(v):
    return np.column_stack((v.real,v.imag))


def vector(a):
    return np.r_[a.real,a.imag]


def read(z,c,p):
    x,y,dx,dy = [u[0] for u in coordinates(z,[1.],p.n)]
    t,_,W = basis(p.count,p.deg)
    return layer(x,y,dx,dy,p.steps,t,W,c)


def measure(z,c,p,prior=None,angle=0.):
    e,T,X,G,dG,gap = spectrum(z,p,True)
    q,dq,H,q0,cond = read(z,c,p)
    if cond > 1.e6:
        raise ArithmeticError("layer")
    if prior is None:
        coeff = linalg.lstsq(G,q)[0]
        if p.equal:
            L,s,R = linalg.svd(two(coeff))
            P = L@R*linalg.norm(coeff)/sqrt(2)
            coeff = P[:,0]+1j*P[:,1]
    else:
        old,coeff = prior
        overlap = X.T@old
        rot = linalg.polar(overlap)[0]
        C,S = np.cos(angle),np.sin(angle)
        coeff = rot@np.array([[C,-S],[S,C]])@coeff
    r = G@coeff-q
    N = sc(z)[:,None]*linalg.null_space(T*sc(z))
    gr = np.einsum('ijk,j->ik',dG,coeff)-dq
    A = np.column_stack((gr@N, .3*G@np.array([-coeff[1],coeff[0]]),-H,-1j*H))
    freq = abs(np.fft.fftfreq(p.n)*p.n)
    amp = exp(p.width*freq)/(p.n*sqrt(22))
    wt = lambda r: vector(np.fft.fft(r,axis=0)*amp[:,None])
    J = wt(A)
    res = wt(r[:,None])[:,0]
    ratio = linalg.svdvals(two(coeff))
    vals = [linalg.norm(c), rms(r)/sqrt(22),linalg.norm(res),
            rms(G@coeff-q0)/sqrt(22),linalg.norm(e),gap,
            ratio[1]/ratio[0],*starlike(z,z[1]),cond,linalg.svdvals(T*sc(z))[-1]]
    return dict(z=z,c=c,J=J,r=res,X=X,C=coeff,N=N,vals=vals)


def regdata(a,alpha):
    J,c,r = a["J"],a["c"],a["r"]
    P = np.zeros((2*len(c),J.shape[1]))
    P[:,-2*len(c):] = alpha*np.eye(2*len(c))
    return np.vstack((J,P)),np.r_[r,alpha*vector(c)]


def move(a,v,p):
    N,z,c = a["N"],a["z"],a["c"]
    j = N.shape[1]
    x = project(z+N@v[:j],p)
    delta = v[j+1:].reshape(2,-1)
    return measure(x,c+delta[0]+1j*delta[1],p,(a["X"],a["C"]),.3*v[j])


def report(tag,a):
    print(tag,*("%.9g"%x for x in a["vals"]),flush=True)


def check(a,p):
    q = argparse.Namespace(**vars(p))
    q.n *= 2
    q.steps *= 2
    q.count *= 2
    q.m += 6
    q.l += 4
    X = np.zeros((q.l,2*q.m+1,2))
    old = a['X'].reshape(p.l,-1,2)
    X[:p.l,:p.m+1,:] = old[:,:p.m+1,:]
    X[:p.l,q.m+1:q.m+p.m+1,:] = old[:,p.m+1:,:]
    prev = X.reshape(-1,2),a["C"]
    z,c = a["z"],a["c"]
    report("refined",measure(z,c,q,prev))
    zz = project(z,q)
    report("refit",measure(zz,c,q,prev))
    print("point",json.dumps([z.tolist(),vector(c).tolist(),vector(a['C']).tolist()]))


def run(p):
    print(vars(p))
    src, = (Path(__file__).parent/"devcloud/collar-1439").glob("*c3e85593.txt")
    row = [x for x in src.read_text().splitlines() if x.startswith("point ")][-1]
    v = np.array(json.loads(row[6:]))
    z = project(v[:25],p,True)
    c = v[25:74]+1j*v[74:]
    print("project",linalg.norm(z-v[:25]),"z",z.tolist())
    a = measure(z,c,p)
    print("iteration cost raw weighted pure_at_same_coeff split gap ratio angular radial condS sminT")
    report("initial",a)
    check(a,p)
    d = np.random.default_rng(1440).normal(size=a["J"].shape[1])
    for h in (1.e-5,1.e-6):
        U,V = move(a,h*d,p),move(a,-h*d,p)
        obs = (U["r"]-V["r"])/(2*h)
        print("diff",h,linalg.norm(obs-a["J"]@d)/linalg.norm(obs),flush=True)
    for alpha in (.0001,.0005,.002,.01,.05,.25):
        print("alpha",alpha)
        radius = 1.0
        for it in range(p.limit):
            J,r = regdata(a,alpha)
            u,s,v = linalg.svd(J,full_matrices=False)
            while radius>1.e-5:
                reg = 1.e-9
                while True:
                    b = -v.T@((u.T@r)*s/(s*s+reg))
                    if linalg.norm(b)<=radius:
                        break
                    reg *= 2
                try:
                    trial = move(a,b,p)
                    if linalg.norm(regdata(trial,alpha)[1]) < linalg.norm(r)-1.e-11:
                        a = trial
                        radius = min(2.,radius*1.55)
                        report(it+1,a)
                        break
                except ArithmeticError as ex:
                    print("reject",str(ex),radius)
                radius *= .45
            else:
                print("stop",s[-1],linalg.norm(J.T@r))
                break
        check(a,p)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    for name,d in dict(n=72,m=13,l=12,steps=88,count=90,deg=48,limit=9,width=.14).items():
        parser.add_argument("--"+name,type=type(d),default=d)
    parser.add_argument("--equal",action="store_true")
    run(parser.parse_args())
