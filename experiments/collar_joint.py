"""Released conformal modulus, pinned translation and smooth incoming control.
Floating-point diagnostics. Run only in a DevCloud snapshot.
"""
import os
for key in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[key] = "1"
import argparse
from types import SimpleNamespace
import numpy as np
from numpy import exp, sqrt, pi
from scipy import special, linalg
from joint_torus import seed, ring, beams, response, evaluate, guard, realify, spectrum
from torus_pair import normalized_layer, fft, rms


def unpack(x, p):
    z = x[:p.dim].copy()
    ell, z[1] = z[1], 0.
    c = x[p.dim:].reshape(2, -1)
    return z, ell, c[0]+1j*c[1]


def basis(count, degree):
    t, w = special.roots_legendre(count)
    E = np.polynomial.legendre.legvander(t, degree)*sqrt(2*np.arange(degree+1)+1)
    return np.r_[1., t], E, E*w[:, None]/2


def state(x, p, factor=1):
    z, ell, c = unpack(x, p)
    n = factor*p.n
    t, _, W = basis(p.count*factor, p.degree)
    out = response(z, ell, t, n, factor*p.steps)
    u = np.r_[1., W@c]
    v, q, Q, J = evaluate(out, u)
    gr, gz = out["gr"]@u, out["gz"]@u
    j = np.r_[np.arange(-p.d, -1), np.arange(1, p.d+1)]
    rate = np.r_[0., 0., 0., np.repeat(-2*np.maximum(j, 0), 2)]
    dx = out["dx"]@(rate*z)
    dy = out["dy"]@(rate*z)+out["b"]
    J[:, 1] = gr*dy.real+gz*dy.imag-out["Y"]@out["solve"](q*(dx/out["a"]).real)
    m = np.arange(-p.m, p.m+1)
    def proj(Y):
        return realify(fft(Y)[m, :]*exp(abs(m)*ell)[:, None]/sqrt(p.R))
    D = out["V"][:, 1:]@W
    A = proj(np.column_stack([J, D, 1j*D]))
    r, f = proj(np.column_stack([v, 1j*Q])).T
    P = linalg.null_space(f[None, :]).T
    e = P@r
    a, s, b = linalg.svd((P@A)*p.scale, full_matrices=False)
    correction = -p.scale*(b.T@((a.T@e)/np.maximum(s, 1.e-12)))
    grad = np.r_[np.zeros(len(z)), realify(c)/linalg.norm(c)]*p.scale
    desc = grad-b.T@(b@grad)
    size = linalg.norm(desc)
    direction = -p.scale*desc/max(size, 1.e-16)
    amp = linalg.svdvals(np.column_stack((q.real, q.imag)))
    vals = (linalg.norm(c), ell, *guard(z, ell), linalg.norm(e), linalg.norm(r),
            rms(v)/sqrt(p.R), rms(out['V'][:, 0])/sqrt(p.R),
            s[-1], s[-1]/s[0], size, amp[1]/amp[0], np.linalg.cond(out["S"]))
    return SimpleNamespace(vals=vals, err=vals[4], cost=vals[0], step=correction,
                           grad=direction, x=x, u=u, out=out, v=v, q=q, gr=gr, gz=gz, t=t)


def safe(x, p):
    z, ell, _ = unpack(x, p)
    return .20 < ell < 1.4 and min(guard(z, ell)) > .015


def newton(x, p):
    if not safe(x, p):
        return None
    a = state(x, p)
    for _ in range(12):
        if a.err < 2.e-9:
            return a
        for h in (1., .5, .25, .125, .0625):
            y = a.x+h*a.step
            if safe(y, p):
                b = state(y, p)
                if b.err < (1-.2*h)*a.err:
                    a = b
                    break
        else:
            return None


def report(tag, a):
    print(tag, *("%.9g"%v for v in a.vals), flush=True)


def columns(a):
    return np.column_stack((a.real, a.imag))


def transfer(a, p, factor):
    z, ell, _ = unpack(a.x, p)
    n = len(a.q)
    theta = 2*pi*np.arange(n)/n
    r, s = columns(a.gr), columns(a.gz)
    top = np.column_stack([(r-1j*s)/2, (r+1j*s)/2, columns(a.v)])
    for frac in (.4, .21):
        dx, sx = ring(theta, ell, p.d, frac)
        _, sy = ring(theta, ell, p.d, 2-frac)
        x, L, U = dx@z, sx@z, sy@z
        _, Yr, Yz = normalized_layer(x, a.out["x"], factor*p.steps)
        _, Br, Bz = beams(x, a.t)
        R = (columns(Br@a.u-Yr@a.q)+1j*columns(Bz@a.u-Yz@a.q))/2
        for K in (12, 18, 24, 30):
            m = np.arange(-K, K+1)
            E = exp((1j*theta[:, None]+ell*(1-frac))*m[None, :])
            G = fft(top)[m]
            g = E@G
            P, Rs = g[:, :2], g[:, 2:4]
            defect = U[:, None]*P-L.conj()[:, None]*Rs
            check = defect-E@(m[:, None]*G[:, 4:])
            M = np.stack((P, R-Rs), axis=2)/sqrt(p.R)
            val = np.linalg.svd(M, compute_uv=False)[:, -1]
            print("collar", n, frac, K, *("%.9g"%v for v in
                  [min(val), np.mean(val**-4), rms(defect)/sqrt(p.R), rms(check)/sqrt(p.R)]))


def inspect(a, p):
    z, ell, _ = unpack(a.x, p)
    print("ritz", spectrum(z, SimpleNamespace(ell=ell, d=p.d), m=14, l=12))
    print("point", a.x.tolist())
    transfer(a, p, 1)
    b = state(a.x, p, factor=2)
    report("refined", b)
    transfer(b, p, 2)


def run(p):
    print("parameters", vars(p))
    z, ell, t, mu = seed(p.R, 3., p.d, p.m, p.count, (-1., 1.), p.n, p.steps, 0.)
    _, E, _ = basis(p.count, p.degree)
    z[1] = ell
    p.dim = len(z)
    p.scale = np.r_[.25, .025, .20, np.full(len(z)-3, .02), np.ones(2*p.degree+2)]
    x = np.r_[z, realify(E.T@mu[1:])]
    print("iter cost ell chord radial projected all_low rms pure smin ratio descent qratio cond")
    print("collar n frac K min_sigma mean_inv4 shifted_residual identity_error")
    report("start", state(x, p))
    a = newton(x, p)
    if a is None:
        print("no seed")
        return
    step = min(a.cost*.1, 1.)
    for j in range(p.limit+1):
        report(j, a)
        if j == 0:
            inspect(a, p)
        if j == p.limit:
            break
        while step > 1.e-6:
            b = newton(a.x+step*a.grad, p)
            if b is not None and b.cost < a.cost-.05*step*a.vals[10]:
                a, step = b, min(1., step*1.3)
                break
            step *= .5
        else:
            print("stall", j, step)
            break
    inspect(a, p)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    for name, val in dict(n=72, steps=88, m=9, d=6, count=80, degree=48, R=22., limit=70).items():
        parser.add_argument("--"+name, type=type(val), default=val)
    run(parser.parse_args())
