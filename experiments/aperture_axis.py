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
    margins = guard(z,ell)
    j = np.array([-3,-2,1,2,3])
    m = j+1
    c = z[3::2]*np.exp(2*ell*np.minimum(j,0))
    radius = np.exp(2*ell)
    a2 = R+radius*(-z[2]+np.dot(c,(-1.)**m))
    pole = z[2]-np.dot(abs(c),m*m)
    a1 = R-np.exp(ell)*(3.+abs(z[3:]).sum())
    if err > 1.e-7 or min(margins[0],a1,pole) < .001:
        raise RuntimeError((err,margins,a1,pole))
    t,w = special.roots_legendre(n+12)
    V = response(z,ell,np.r_[1.,t],n,p.steps)["V"]
    r = [solve(V,w/2.,tol) for tol in (.05,.002)]
    row("point",R,d,l,n,shift,ell,z[5],err,sig,margins[0],a1,pole,a2,
        *[v[0] for v in r],*[v[2] for v in r],*[v[4] for v in r])
    return np.array([a2,r[0][0],r[1][0]])

print("point R d l n shift ell b eig sigma inj wall axis_test axis_gap norm5 norm02 dual5 dual02 cutoff5 cutoff02")
for R,d,i in ((16.,-.008542853186,1),(16.,.0570470807,2),
              (19.,-.01039066829,1),(19.,.02393349228,2)):
    for l,n in ((7,72),(11,112)):
        def test(r=0.,u=0.,v=0.):
            return sample(R+r,d+u,l,n,v)[i]
        row("slopes",R,d,i,l,test(),(test(.01)-test(-.01))/.02,
            (test(0,.001)-test(0,-.001))/.002,
            (test(0,0,.001)-test(0,0,-.001))/.002)
for d in (-.008542853186,.0570470807):
    for l,n in ((7,72),(11,112)):
        pole = optimize.brentq(lambda r: sample(r,d,l,n)[0],11.5,14.,xtol=.00001)
        for R in (16.,15.,14.,pole+.5,pole+.1,pole+.01,pole):
            vals = sample(R,d,l,n)
            row("step",l,d,pole,R,*vals)
