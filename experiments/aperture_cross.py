"""Crossing the signed auxiliary axis with two real walls with a discrepancy constraint. Exploratory only."""
import os
for name in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[name] = "1"
import numpy as np
from scipy import optimize, special, linalg as la
from types import SimpleNamespace
from joint_torus import response, guard, evaluate
from spectral_torus import radial
from functools import lru_cache

def row(tag, *v):
    print(tag, *["%.10g" % x for x in v], flush=True)

def solve(V, w, eps):
    b = V[:, 0]
    scale = la.norm(b)
    b = b/scale
    A = V[:, 1:]*np.sqrt(w)/scale
    U, s, R = la.svd(A, full_matrices=False)
    rhs = U.conj().T @ b
    def correction(a):
        return -R.conj().T @ (rhs*s/(s*s + np.exp(a)))
    def defect(a):
        return la.norm(b + A @ correction(a)) - eps
    if defect(-64.) >= 0.:
        raise RuntimeError('tiny residual not resolved')
    a = optimize.brentq(defect, -64., 2.)
    y = correction(a)
    r = b + A @ y
    cert = (np.vdot(r, b).real-eps*la.norm(r))/la.norm(A.conj().T @ r)
    return np.r_[1.,np.sqrt(w)*y], (la.norm(y), la.norm(r), cert, np.exp(.5*a))

@lru_cache(None)
def sample(R, d, l, n, shift=0.):
    p = SimpleNamespace(l=l, m=l, n=n, steps=n+24)
    z = np.zeros(13)
    z[:3] = R,.725,3.
    z[[3,7,9,11]] = d*np.array([1., .6, .3, .2])
    z[7] += shift
    def roots(v):
        z[[1,5]] = v
        H = radial(z,p)[0]
        odd = np.arange(len(H)) % (2*l+1) > l
        def eig(j,i):
            return la.eigvalsh(H[np.ix_(j,j)], subset_by_index=[i,i])[0]
        return np.array([eig(~odd,1),eig(odd,0)])
    a = optimize.root(roots, [.725, .005], tol=1.e-10).x
    err = la.norm(roots(a))
    sig = la.svdvals(np.array([(roots(a+v)-roots(a-v))/2.e-5
                              for v in 1.e-5*np.eye(2)]))[-1]
    roots(a)
    ell = z[1]
    z[1] = 0.
    inj = guard(z,ell)[0]
    j = np.array([-3,-2,1,2,3])
    m = j+1
    def gap(s):
        c = z[3::2]*np.exp(s*j-2*ell*np.maximum(j,0))
        if 3.-(m*m)@abs(c) <= 0.:
            raise RuntimeError("minimum not isolated")
        return R+np.exp(s)*(-3.+np.dot(c,(-1.)**m))
    # weighted absolute bound convex in s
    i,o,a = map(gap,[0.,ell,2*ell])
    if min(inj,o) <= .001 or err > 1.e-7:
        raise RuntimeError((R,err,inj,o))
    delta = 0. if a >= 0. else 2*ell-optimize.brentq(gap,ell,2*ell)
    row('geometry',R,d,l,ell,z[5],err,sig,inj,i,o,a,a+i,delta)
    t,w = special.roots_legendre(n+12)
    # enlarge shape to degree 7, keeping same physical graph
    zz = np.zeros(29)
    zz[:3] = z[:3]
    zz[11:21] = z[3:]
    out = response(zz,ell,np.r_[1.,t],n,p.steps)
    V = out["V"]
    for eps in (.05,.002,.00005):
        u,fit = solve(V,w/2.,eps)
        v,q,Q,J = evaluate(out,u)
        # ell fixed. Shape column normalization = Fourier graph coefficients,
        # real and imag coordinates in joint_torus. Control columns complex L2.
        A = V[:,1:]*np.sqrt(w/2.)
        def profile(C):
            F = np.fft.fft(C,axis=0)/n
            return np.vstack((F[:9],F[-8:])) / (la.norm(V[:,0])/np.sqrt(n))
        A = profile(A)
        X = profile(J)
        aj = np.block([[A.real,-A.imag],[A.imag,A.real]])
        ax = np.hstack([aj,np.vstack((X.real,X.imag))])
        q0 = la.svdvals(aj)
        q1 = la.svdvals(ax)
        row("cost",R,d,l,eps,*fit,np.linalg.cond(out["S"]),
            q0[-1],q1[-1],la.norm(X),la.norm(np.fft.fft(v)[9:-8])/np.sqrt(n)/la.norm(V[:,0]))
    return i,o,a

print("geometry R d l ell b shell_resid sigma inj I O A I+A Delta",flush=True)
print("cost R d l epsilon norm error dual cutoff condS last_incident last_joint shape_norm residual_tail",flush=True)
for d in (-.008542853186,.0570470807):
    for l,n in ((7,72),(11,112)):
        for R in (16.,13.,12.5,12.,11.,10.,9.,8.2,7.8,7.5,7.,6.6,6.4):
            sample(R,d,l,n)
