"""Moving both walls on a discrete triple cluster with band cost.
Use experiments/run_remote.py. Only decimal endpoint geometry uses Arb."""
from cross_triple import chamber, scaling, solve, pressure, certify, grids, star
from cross_tangent import direction
from joint_torus import response, evaluate
from band_cost import file
from spectral_torus import coordinates
from scipy import linalg, optimize
import numpy as np
import json


def fit(z, eps, n=144, steps=220):
    t = np.r_[1., .5+.35*np.cos(np.pi*np.arange(161)/160)]
    Z = z.copy()
    Z[1] = 0.
    out = response(Z, z[1], t, n, steps)
    (x, y), (a, b), (dx, dy), (_, db) = coordinates(z, [0., 1.], n)
    assert np.max(abs(out["x"]-x)+abs(out["y"]-y)) < 1.e-10
    out.update(dx=dx, dy=dy)
    weight = np.sqrt(abs(b)/n)
    mat = weight[:, None]*out['V']
    ref = linalg.norm(mat[:, 0])
    p, A = mat[:, 0]/ref, mat[:, 1:]/ref
    U, s, V = linalg.svd(A, full_matrices=False)
    h = U.conj().T@p
    tail = linalg.norm(p-U@h)

    def error(logmu):
        mu = np.exp(logmu)
        return np.hypot(tail, linalg.norm(h*(mu/(s*s+mu))))-eps

    mu = np.exp(optimize.brentq(error, -75., 5.))
    c = V.conj().T@(h*(s/(s*s+mu)))
    r = p-A@c

    def deriv(coeff):
        v, _, _, J = evaluate(out, coeff)
        return (J + .5*v[:, None]*(db/b[:, None]).real)*(weight/ref)[:, None]

    first = np.zeros_like(t)
    first[0] = 1.
    num = (r.conj()@deriv(np.r_[1., -c])-eps**2*p.conj()@deriv(first)).real
    g = num/(mu*linalg.norm(c)**2)
    j = np.count_nonzero(s > np.sqrt(mu))
    return np.log(linalg.norm(c)), g, c, [np.sum(abs(c)), linalg.norm(r),
            j, s[0]/np.sqrt(mu), np.linalg.cond(out['S']), ref], p, A


def report(label, i, z, par, fitdata):
    e, T, _, _, _, gap = chamber(z, par)
    s = scaling(z)
    sv = linalg.svdvals(T*s)
    f, g, c, items = fitdata[:4]
    N = s[:, None]*linalg.null_space(T*s)
    print(label, i, *[float(v) for v in [np.exp(f), *items, linalg.norm(e), gap,
          sv[-1], sv[0], min(star(z)), z[0], z[1], linalg.norm(g@N)]])
    return N


def run():
    line, = [v for v in file.read_text().splitlines() if v.startswith('endpointfine 50b0 ')]
    start = np.array(json.loads(line.split(' ', 2)[2]))
    p, q = grids(9)
    p.base = q.base = 9
    eps = .001
    z = solve(start, p)
    data = fit(z,eps)
    print('key i l2 tv residual rank bandRatio condS ref spectral gap smin smax star R ell grad')
    for i in range(17):
        N = report('follow', i, z, p, data)
        f, g = data[:2]
        D = g@N
        u = N@(D/linalg.norm(D))
        if i in (0, 8, 16):
            for h in (1.e-4, 1.e-5):
                fd = (fit(z+h*u,eps)[0]-fit(z-h*u,eps)[0])/(2*h)
                print('derivative', i, h, g@u, fd, fd/(g@u)-1.)
            print('pressure', i, pressure(z,p)[0][3])
        if i == 16:
            break
        step = direction((np.array([1.]), D[None,:], N), z, .55, True)
        if step is None:
            print('qp-stopped', i)
            break
        u, pred, grad, size, active = step
        for h in 2.**(-np.arange(10)):
            try:
                w = solve(z+h*u, p)
                trial = fit(w, eps)
            except (ArithmeticError, ValueError):
                continue
            if trial[0] < f-.03*h*pred:
                print('step', i, h, pred, (f-trial[0])/(h*pred), size, active)
                z, data = w, trial
                break
        else:
            print('backtrack-stopped', i)
            break
    for name, a in [('start',start), ('moved',z), ('projected',solve(z,q))]:
        print('point', name, json.dumps(a.tolist()))
        certify(name,json.dumps(a.tolist()))
        print('pressure-fine', name, pressure(a,q)[0][3])
        coarse = fit(a,eps)
        fine = fit(a,eps,384,400)
        report('fine',name,a,q,fine)
        print('replay',name,linalg.norm(fine[4]-fine[5]@coarse[2]),np.sum(abs(coarse[2])))
        if name!='moved':
            for tol in [.1,.01]:
                report('other',str(tol)+name,a,q,fit(a,tol,288,342))


if __name__ == '__main__':
    run()
