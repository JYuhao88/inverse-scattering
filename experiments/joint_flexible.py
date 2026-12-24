"""Projected descent with independent latitude controls. No rigorous enclosure."""
import argparse
import json
import numpy as np
from numpy import pi, exp, sqrt
from scipy import linalg, special
from joint_torus import seed, setup, incident, realify, spectrum, response, evaluate, guard
from torus_pair import rms, fft, winding


def update(z, u, v, h, p):
    l = len(z)
    y = z+h*v[:l]
    b = u.copy()
    b[1:] += h*(v[l:l+p.count]+1j*v[l+p.count:])
    return y, b


def data(z, u, par, factor=1):
    out = response(z, par.ell, par.t, par.n*factor, par.steps*factor)
    v, q, Q, J = evaluate(out, u)
    m = np.arange(-par.m, par.m+1)
    order = exp(abs(m)*par.ell)/sqrt(par.R)
    project = lambda b: realify(fft(b)[m, :]*order[:, None])
    V = out["V"][:, 1:]
    L = project(np.column_stack([J, V, 1j*V]))
    r, f = project(np.column_stack([v, 1j*Q])).T
    P = linalg.null_space(f[None, :]).T
    s = P@L
    # Metric for Newton correction and constrained steepest descent.
    t = s*par.scales[None, :]
    a, sig, b = linalg.svd(t, full_matrices=False)
    err = P@r
    dz = -(b.T@((a.T@err)/np.maximum(sig, 1.e-12)))*par.scales
    w, jump = winding(q)
    amp = np.linalg.svd(np.stack((q.real, q.imag), axis=1), compute_uv=False)
    point = [abs(u[1:]).sum(), linalg.norm(u[1:]/par.cscale),
             linalg.norm(err), rms(v)/sqrt(par.R), max(abs(v))/sqrt(par.R),
             rms(out["V"][:, 0])/sqrt(par.R), sig[-1], sig[-1]/sig[0],
             np.linalg.cond(out["S"]), *guard(z, par.ell), w, jump,
             min(abs(q))/sqrt(par.R), amp[1]/amp[0]]
    return dict(dz=dz, err=point[2], point=point, rows=b, J=s, sv=sig, v=v, q=q)


def safe(z, par):
    return min(guard(z, par.ell)) > .02


def solve(z, u, par):
    if not safe(z, par):
        return None
    info = data(z, u, par)
    for it in range(13):
        if info["err"] < par.tol:
            info["it"] = it
            return z, u, info
        for h in (1., .5, .25, .125, .0625):
            x, v = update(z, u, info["dz"], h, par)
            if not safe(x, par):
                continue
            trial = data(x, v, par)
            if trial["err"] < (1-.2*h)*info["err"]:
                z, u, info = x, v, trial
                break
        else:
            return None
    return None


def direction(z, u, info, par):
    # TV gradient at nonzero coefficients, differentiable surrogate near zero.
    c = u[1:]
    grad = c/np.hypot(abs(c), par.eps)
    a = np.r_[np.zeros(len(z)), realify(grad)]*par.scales
    b = info["rows"]
    v = a-b.T@(b@a)
    norm = linalg.norm(v)
    return -v*par.scales/max(norm, 1.e-20), norm


def report(j, info, norm, length):
    print("row", j, info.get("it", -1), *["%.8g"%x for x in info["point"]+[norm, length]])


def run(par):
    print("par", vars(par))
    z, par.ell, par.t, mu = seed(par.R, par.a, par.d, par.m, par.count,
                                 par.band, par.n, par.steps, par.phase)
    par.cscale = sqrt(special.roots_legendre(par.count)[1])
    modes = np.r_[np.arange(-par.d, -1), np.arange(1, par.d+1)]
    zs = np.r_[np.ones(3), np.repeat(1/(1+abs(modes))**1.5, 2)]
    par.scales = np.r_[par.zscale*zs, par.cscale, par.cscale]
    u = incident(mu, 1.)
    info = data(z, u, par)
    print("row j it TV L2 projected rms max pure_rms smin ratio condS guard radial wind jump qmin qratio proj_grad step")
    report(-1, info, 0., 0.)
    result = solve(z, u, par)
    if result is None:
        print("no seed root")
        return
    length = par.start
    for j in range(par.limit+1):
        z, u, info = result
        v, norm = direction(z, u, info, par)
        report(j, info, norm, length)
        if j == 0 or j % 20 == 0:
            print("ritz", spectrum(z, par))
        if j == par.limit:
            break
        while length >= 1e-6:
            nxt = solve(*update(z, u, v, length, par), par)
            if nxt is not None and nxt[2]["point"][0] < info["point"][0]-.03*length*norm:
                result = nxt
                length = min(par.maxstep, length*1.4)
                break
            length *= .5
        else:
            print("stop", length, guard(z, par.ell), norm)
            break
    fine = data(z, u, par, 2)
    report(-2, fine, 0., 0.)
    print("ritz fine", spectrum(z, par, 16, 15, 128))
    print("endpoint", json.dumps(dict(z=z.tolist(), ell=par.ell, t=par.t.tolist(),
                                      ur=u.real.tolist(), ui=u.imag.tolist())))


def arguments(args=None):
    pa = argparse.ArgumentParser()
    for key, default in [("n", 64), ("steps", 88), ("d", 4), ("m", 13),
                         ("count", 64), ("limit", 60)]:
        pa.add_argument("--"+key, type=int, default=default)
    for key, default in [("R", 23.), ("a", 3.), ("tol", 3.e-9),
                         ("phase", 0.), ("start", 3.), ("maxstep", 8.),
                         ("eps", .001), ("zscale", .003)]:
        pa.add_argument("--"+key, type=float, default=default)
    pa.add_argument("--band", nargs=2, type=float, default=(-1., 1.))
    return pa.parse_args(args)


if __name__ == "__main__":
    run(arguments())
