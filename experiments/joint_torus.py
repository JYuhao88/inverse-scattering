"""Mixed latitude continuation for sound-soft torus pairs, k=1.

Floating diagnostics only. Run via experiments/run_remote.py on DevCloud.
The prescribed pole always has coefficient 1. Other latitudes are controls.
"""
import argparse
import json
import numpy as np
from numpy import pi, exp, sqrt
from scipy import linalg, special, optimize
from torus_pair import normalized_layer, fft, rms, winding


def ring(theta, ell, d, t):
    # F=R+i*y+a*w+sum f_j w^(1+j), j != -1,0. Scale on the double ring.
    n = len(theta)
    j = np.r_[np.arange(-d, -1), np.arange(1, d+1)]
    base = exp(t*ell+1j*theta)
    w = base[:, None]*exp(1j*theta[:, None]*j + ell*(t*j-2*np.maximum(j, 0)))
    a = np.empty((n, 4*d+1), complex)
    a[:, 0:3] = np.column_stack((np.ones(n), 1j*np.ones(n), base))
    a[:, 3::2], a[:, 4::2] = w, 1j*w
    m = np.r_[0, 0, 1, np.repeat(j+1, 2)]
    return a, a*m


def guard(z, ell):
    # Difference quotient on the entire double annulus, including its diagonal.
    d = len(z)//4
    j = np.r_[np.arange(-d, -1), np.arange(1, d+1)]
    c = abs(z[3::2]+1j*z[4::2])
    return z[2] - abs(j+1)@c, z[0] - (z[2]+c.sum())*exp(2*ell)


def beams(x, t):
    r = x.real[:, None]
    k = sqrt(np.maximum(0., 1-t*t))
    y = sqrt(r)*exp(1j*x.imag[:, None]*t)
    v = y*special.j0(r*k)
    return v, v/(2*r)-y*k*special.j1(r*k), 1j*t*v


def response(z, ell, t, n, steps):
    theta = 2*pi*np.arange(n)/n
    dx, sx = ring(theta, ell, len(z)//4, 0)
    dy, sy = ring(theta, ell, len(z)//4, 1)
    x, y, a, b = dx@z, dy@z, sx@z, sy@z
    S = normalized_layer(x, x, steps, abs(a))
    Y, Yr, Yz = normalized_layer(y, x, steps)
    B, Br, Bz = beams(y, t)
    lu = linalg.lu_factor(S)
    sol = lambda v: linalg.lu_solve(lu, v)
    q = sol(beams(x, t)[0])
    return dict(V=B-Y@q, gr=Br-Yr@q, gz=Bz-Yz@q, q=q, a=a, b=b,
                dx=dx, dy=dy, solve=sol, Y=Y, S=S, x=x, y=y)


def evaluate(out, u):
    v, gr, gz, q = [out[key]@u for key in ("V", "gr", "gz", "q")]
    b, dy = out["b"], out["dy"]
    Q = gr*b.real+gz*b.imag
    h = q[:, None]*(out["dx"]/out["a"][:, None]).real
    J = gr[:, None]*dy.real + gz[:, None]*dy.imag - out["Y"]@out["solve"](h)
    return v, q, Q, J


def seed(R, a, D, M, count, band, n, steps, phase):
    j, y = special.j1(a), special.y1(a)
    b = optimize.brentq(lambda r: special.j1(r)*y-special.y1(r)*j, a+2.8, a+3.8)
    ell = np.log(b/a)
    t, w = special.roots_legendre(count)
    lo, hi = band
    t = np.r_[1., (lo+hi)/2+(hi-lo)*t/2]
    z = np.zeros(4*D+1)
    z[0], z[2] = R, a
    out = response(z, ell, t, n, steps)
    m = np.arange(-M, M+1)
    vmat = fft(out['V'])[m[abs(m) != 1]]
    A = np.vstack((vmat, fft(out['q'])[[1, -1]]))
    target = np.zeros(len(A), complex)
    target[-2] = sqrt(R)*2.5*exp(1j*phase)
    scale = np.linalg.norm(A, axis=1)
    X = (A[:, 1:]/scale[:, None])*sqrt(w)
    u, _, rank, sv = linalg.lstsq(X, (target-A[:, 0])/scale, cond=1e-11)
    mu = np.r_[0., u*sqrt(w)]
    print("seed", R, a, b, ell, D, M, rank, sv[-1]/sv[0], abs(mu).sum(), flush=True)
    return z, ell, t, mu


def setup(z, par):
    return response(z, par.ell, par.t, par.n, par.steps)


def incident(mu, tau):
    u = mu*tau
    u[0] = 1.
    return u


def realify(v):
    return np.concatenate([v.real, v.imag], axis=0)


def projected(out, u, par):
    v, q, Q, J = evaluate(out, u)
    m = 1+np.arange(-par.d, par.d+1)
    weight = exp(abs(m-1)*par.ell)/sqrt(par.R)
    project = lambda W: realify(fft(W)[m, :]*weight[:, None])
    r = project(v[:, None])[:, 0]
    # Remove the flux row by projecting away i Q, never silently drop a mode.
    f = project(1j*Q[:, None])
    f /= linalg.norm(f)
    tangent = linalg.null_space(f.T).T
    return tangent@r, tangent@project(J), tangent@project(np.hstack((out["V"][:, 1:], 1j*out["V"][:, 1:]))), v, q, Q


def newton(z, u, par):
    out = setup(z, par)
    for it in range(14):
        r, J, T, v, q, Q = projected(out, u, par)
        s = linalg.svdvals(J)
        err = linalg.norm(r)
        if err < par.tol:
            return z, out, it, s
        dz = linalg.lstsq(J, r, cond=1e-10)[0]
        for h in (.999999, .5, .25, .125, .0625, .03125):
            trial = z-h*dz
            if min(guard(trial, par.ell)) < .015:
                continue
            test = setup(trial, par)
            if linalg.norm(projected(test, u, par)[0]) < err*(1-.1*h):
                z, out = trial, test
                break
        else:
            print("reject", it, err, rms(v)/sqrt(par.R), s[-1], guard(z, par.ell),
                  "step", linalg.norm(dz), "trial", guard(z-dz, par.ell))
            return None
    return None


def spectrum(z, par, m=10, l=9, n=80):
    # Ritz values of -Delta-B in conformal cylinder coordinates.
    ell, d = par.ell, par.d
    x, w = special.roots_legendre(2*l+8)
    theta = 2*pi*np.arange(n)/n
    N = np.arange(1, l+1)
    M = np.arange(-m, m+1)
    A = np.diag(((N[:, None]*pi/ell)**2+M*M).ravel()).astype(complex)
    for t, wt in zip((x+1)/2, w):
        P, S = ring(theta, ell, d, t)
        B = abs(S@z)**2*(1+.25/(P@z).real**2)
        b = fft(B)[M[:, None]-M[None, :]]
        s = np.sin(pi*t*N)
        A -= wt*np.kron(np.outer(s, s), b)
    return linalg.eigvalsh(A, subset_by_index=(0, 3))


def log_step(z, out, u, par, tau, it, s):
    r, J, T, v, q, Q = projected(out, u, par)
    w, jump = winding(q)
    print("point", *["%.8g"%a for a in (
        tau, abs(u[1:]).sum(), it, linalg.norm(r), rms(v)/sqrt(par.R),
        max(abs(v))/sqrt(par.R), rms(out["V"][:, 0])/sqrt(par.R),
        s[-1], s[-1]/s[0], linalg.svdvals(T)[-1], np.linalg.cond(out["S"]),
        *guard(z, par.ell), w, jump, min(abs(q))/sqrt(par.R))])


def main():
    pa = argparse.ArgumentParser()
    for key, default in [("n", 64), ("steps", 88), ("d", 7), ("M", 13),
                         ("count", 64), ("limit", 32)]:
        pa.add_argument("--"+key, type=int, default=default)
    for key, default in [("R", 23.), ("a", 3.0), ("tol", 2e-10),
                         ("phase", 0.), ("start", .01)]:
        pa.add_argument("--"+key, type=float, default=default)
    pa.add_argument("--band", nargs=2, type=float, default=(-1., 1.))
    par = pa.parse_args()
    print("parameters", vars(par))
    z, par.ell, par.t, par.mu = seed(par.R, par.a, par.d, par.M, par.count,
                                    par.band, par.n, par.steps, par.phase)
    tau, step = 1., par.start
    print("point tau TV it projected rms max pure_rms smin ratio control_smin condS guard radial wind jump qmin")
    result = newton(z, incident(par.mu, tau), par)
    if result is None:
        print("no initial solution")
        return
    for i in range(par.limit+1):
        z, out, it, s = result
        u = incident(par.mu, tau)
        log_step(z, out, u, par, tau, it, s)
        if i == 0 or i == par.limit or tau == 0:
            print("ritz", spectrum(z, par))
        if tau == 0 or i == par.limit:
            break
        sol = projected(out, u, par)
        target = sol[2]@realify(par.mu[1:])
        dz = linalg.lstsq(sol[1], target, cond=1e-10)[0]
        while step >= 1e-6:
            h = min(tau, step)
            pred = z+h*dz
            if min(guard(pred, par.ell)) >= .015:
                nxt = newton(pred, incident(par.mu, tau-h), par)
                if nxt is not None:
                    tau -= h
                    step = min(.10, step*1.5)
                    result = nxt
                    break
            step *= .5
        else:
            print("step floor", step, linalg.norm(dz))
            break
    print("endpoint", json.dumps(dict(z=z.tolist(), ell=par.ell, tau=tau)))
    for factor in [1, 2]:
        test = response(z, par.ell, par.t, par.n*factor, par.steps*factor)
        log_step(z, test, u, par, tau, -1, linalg.svdvals(projected(test, u, par)[1]))
    print("ritz refined", spectrum(z, par, 16, 15, 128))


if __name__ == "__main__":
    main()
