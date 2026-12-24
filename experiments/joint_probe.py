"""Descent on a fixed interior sample, with TV regularization. Floating point."""
import json
import numpy as np
from numpy import pi, exp, sqrt
from scipy import linalg
from joint_torus import beams, seed, spectrum, incident, realify
from joint_flexible import arguments, solve, update, data, special


def probes(R, t):
    # A cross section near the initial core. These samples are not an L2 certificate.
    x = R+np.r_[0., (np.array([.9, 1.8, 2.5])[:, None] *
                       exp(2j*pi*np.arange(24)/24)).ravel()]
    return beams(x, t)[0]/sqrt(x.real[:, None]*len(x))


def run(p, weight, extra, keep):
    z, p.ell, p.t, mu = seed(p.R, p.a, p.d, p.m, p.count,
                             p.band, p.n, p.steps, p.phase)
    p.cscale = sqrt(special.roots_legendre(p.count)[1])
    modes = np.r_[np.arange(-p.d, -1), np.arange(1, p.d+1)]
    zs = np.r_[np.ones(3), np.repeat(1/(1+abs(modes))**1.5, 2)]
    p.scales = np.r_[p.zscale*zs, p.cscale, p.cscale]
    probe = probes(p.R, p.t)
    P = probe[:, 1:]
    u = incident(mu, 1.)
    result = solve(z, u, p)
    if result is None:
        print("no seed")
        return
    print("experiment", p.R, p.d, p.m, p.band, weight, extra, keep)
    print("j TV probe total projected rms pureRMS smin guard radial winding minq ratio slope step")
    def cost(v):
        return .5*linalg.norm(P@v[1:])**2 + weight*np.hypot(abs(v[1:]), p.eps).sum()

    step = p.start
    for j in range(p.limit+1):
        z, u, d = result
        a = d['point']
        c = u[1:]
        grad = P.conj().T@(P@c)+weight*c/np.hypot(abs(c), p.eps)
        B = np.r_[np.zeros(len(z)), realify(grad)]*p.scales
        row = d["rows"]
        v = B-row.T@(row@B)
        norm = linalg.norm(v)
        dz = -v*p.scales/max(norm, 1.e-20)
        if j % 5 == 0:
            print("p", j, *["%.7g"%x for x in (a[0], linalg.norm(P@c),
                  linalg.norm(probe@u), a[2], a[3], a[5], a[6], *a[9:12], a[13], a[14], norm, step)])
        if j == p.limit:
            break
        while step > 1e-6:
            trial = solve(*update(z, u, dz, step, p), p)
            if trial is not None:
                b = trial[2]["point"]
                if (cost(trial[1]) <= cost(u)-.05*step*norm
                        and b[13] > keep and b[14] > keep and b[0] <= extra):
                    result = trial
                    step = min(p.maxstep, step*1.5)
                    break
            step *= .5
        else:
            break

    f = data(z, u, p, 2)
    a = f["point"]
    print("end", j, *["%.8g"%x for x in (a[0], linalg.norm(P@c), linalg.norm(probe@u),
          a[2], a[3], a[5], a[6], *a[9:12], a[13], a[14], norm, step)])
    print("ritz", spectrum(z, p, 16, 15, 128))
    print("endpoint", json.dumps(dict(z=z.tolist(), ell=p.ell, t=p.t.tolist(),
                                      ur=u.real.tolist(), ui=u.imag.tolist())))


if __name__ == "__main__":
    for k, r, s, band, weight, keep in [
        (13, 23, .003, 1., 1.e-3, 0.),
        (13, 23, .1, 1., 1.e-3, .05),
        (13, 35, .1, 1., 1.e-3, .05),
        (13, 35, .1, .95, 1.e-3, .05),
        (15, 35, .1, 1., 1.e-4, .05),
        (13, 23, .1, 1., 0., .05),
    ]:
        p = arguments(["--zscale", str(s), "--R", str(r), "--m", str(k),
                       "--count", "80", "--steps", "112", "--d", "5",
                       "--band", str(-band), str(band), "--limit", "55",
                       "--tol", "2e-8"])
        run(p, weight, 1.e5, keep)
