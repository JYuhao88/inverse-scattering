"""Finite R continuation with a discrepancy constraint. Exploratory only."""
import os
for name in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[name] = "1"
import numpy as np
from scipy import optimize, special, linalg as la
from types import SimpleNamespace
from joint_torus import response, guard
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
        return (np.inf, 0., 0., s[0], 0., 0., 0.)
    a = optimize.brentq(defect, -64., 2.)
    y = correction(a)
    r = b + A @ y
    cert = (np.vdot(r, b).real-eps*la.norm(r))/la.norm(A.conj().T @ r)
    return (la.norm(y), la.norm(r), cert, s[0], np.exp(.5*a),
            sum(s > np.exp(.5*a)), la.norm(np.sqrt(w)*y, 1))

@lru_cache(None)
def sample(R, d, l, n):
    p = SimpleNamespace(l=l, m=l, n=n, steps=n+24)
    z = np.zeros(13)
    z[:3] = R,.725,3.
    z[[3,7,9,11]] = d*np.array([1., .6, .3, .2])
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
    margins = guard(z,ell)
    row("geometry", R,d,l,n,ell,z[5],err,sig,*margins)
    if min(margins) < .002 or err > 1.e-7:
        return {}
    t,w = special.roots_legendre(n+12)
    out = {}
    for width in (1., .95, .8):
        V = response(z,ell,np.r_[1.,t*width],n,p.steps)["V"]
        for tol in (.2,.05,.01,.002):
            r = solve(V,w*width/2.,tol)
            out[width,tol] = r[0]
            row("fit", R,d,l,n,width,tol,*r)
    return out

print("geometry R d l n ell b shell_norm smin inject axis_margin")
print("fit R d l n halfwidth tol Hnorm residual dual smax cutoff count TV")
for R in (16., 19.):
    grid = np.linspace(-.16,.16,9)
    coarse = [sample(R,d,7,72) for d in grid]
    for width,tol in ((1.,.05),(.95,.05),(1.,.002)):
        def cost(d):
            return sample(R,d,7,72).get((width,tol),np.inf)
        a = np.array([r.get((width,tol),np.inf) for r in coarse])
        for j in range(1,len(grid)-1):
            if not (a[j] < min(a[j-1],a[j+1]) < np.inf):
                continue
            u = optimize.minimize_scalar(cost,bounds=(grid[j-1],grid[j+1]),
                                         method='bounded', options=dict(xatol=.00025))
            row("minimum",R,width,tol,u.x,u.fun)
            for d in (u.x-.01,u.x,u.x+.01):
                sample(R,d,11,112)
    for d in (.03,grid[np.argmin([r.get((1.,.05),np.inf) for r in coarse])]):
        sample(R,d,11,112)
