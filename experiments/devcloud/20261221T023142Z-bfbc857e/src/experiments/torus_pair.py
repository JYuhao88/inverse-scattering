"""Finite coaxial solid tori, k=1, incident exp(iz).

Exploratory Nyström calculations only.  No interval enclosures.  See
notes/reassessment-149/finite-1369.md for conventions and limitations.
"""
import argparse
from functools import lru_cache
import math
import numpy as np
from numpy import pi, exp, sqrt
from scipy import special, linalg


@lru_cache(None)
def rule(m):
    x, w = special.roots_legendre(m)
    t = (x + 1) / 2
    angle = (pi / 2) * t**2
    return np.sin(angle)**2, (pi / 2) * t * w


def normalized_layer(x, y, steps=72, diagonal_speed=None):
    """Azimuthally integrated sqrt(rho*r) times outgoing Green function.

    Equal curves: Kress quadrature includes dtheta for every column.
    Separate curves: values and both Cartesian meridian derivatives,
    also including dtheta.  x and y are arrays of rho + i z.
    """
    n = len(y)
    a, b = x.real[:, None], y.real[None, :]
    p, q = a - b, x.imag[:, None] - y.imag[None, :]
    h = p*p + q*q
    L = 2*sqrt(a*b)
    sn2, weights = rule(steps)
    if diagonal_speed is not None:
        assert len(x) == n and n % 2 == 0
        i = np.arange(n)
        m = h / (h + L*L)
        m[i, i] = 1
        static = L / sqrt(h + L*L) * special.ellipkm1(m)
        static[i, i] = np.log(4*L[i, i] / diagonal_speed)
        dyn = np.zeros_like(h, dtype=complex)
        for s, w in zip(sn2, weights):
            r = sqrt(h + L*L*s)
            dyn += w * np.expm1(1j*r)/r
        # C is the analytic coefficient of -log(distance)/(2 pi).
        C = np.zeros_like(h)
        for j in range(steps // 2):
            angle = pi * (j + 0.5) / steps
            C += np.cos(sqrt(h)*np.cos(angle)) / sqrt(1+h*np.sin(angle)**2/L**2)
        C *= 2/steps
        offset = (i[:, None]-i[None, :]) % n
        chord = 2*np.sin(pi*i/n)
        chord[0] = 1.
        # log(2|sin(t/2)|) has integral zero; modes -1/(2|m|).
        freq = abs(np.fft.fftfreq(n)*n)
        freq[0] = np.inf
        corr = np.log(chord) - np.fft.fft(-.5/freq).real
        return (static + L*dyn + C*corr[offset])/n
    val = np.zeros_like(h, dtype=complex)
    dr, dz = val.copy(), val.copy()
    for s, w in zip(sn2, weights):
        r = sqrt(h + L*L*s)
        term = w * np.exp(1j*r)/r
        val += term
        grad = term * (1j*r-1)/(r*r)
        dr += grad * (p + 2*b*s)
        dz += grad * q
    return tuple(Z*L/n for Z in (val, dr+.5*val/a, dz))

def incident(x):
    return sqrt(x.real)*exp(1j*x.imag)


def fft(x):
    return np.fft.fft(x, axis=0)/len(x)


def rms(x):
    return np.linalg.norm(x)/math.sqrt(len(x))


def design(deg, radius, a, b, thickness):
    # F(w) = R + A w + B/w gives a horizontal ellipse with semiaxes a,b.
    # The vertical semiaxis grows by thickness between t=0 and t=ell.
    A = (a+b)*.5
    B = (a-b)*.5
    ell = math.log((b+thickness+math.sqrt((b+thickness)**2+4*A*B))/(2*A))
    # f_1 is physical, f_j for j>1 is scaled at the auxiliary circle.
    z = np.zeros(4*deg+1)
    z[:4] = radius, ell, A, B
    return z


def coords(z, t, n, jac=False):
    """F(exp(t*ell+i theta)), wF', and total parameter variation."""
    deg = (len(z)-1)//4
    rho, ell, a = z[:3]
    phase = (2j*pi/n)*np.arange(n)
    m = np.r_[1, np.arange(-1, -deg-1, -1), np.arange(2, deg+1)]
    expos = t*m - 2*m*(m > 1)
    basis = exp(phase[:, None]*m + ell*expos)
    f = np.r_[a, z[3::2] + 1j*z[4::2]]
    curve = rho + basis@f
    speed = basis@(m*f)
    if not jac:
        return curve, speed
    h = np.empty((n, len(z)), complex)
    h[:, 0], h[:, 1], h[:, 2] = 1, basis@(expos*f), basis[:, 0]
    h[:, 3::2], h[:, 4::2] = basis[:, 1:], 1j*basis[:, 1:]
    return curve, speed, h


def evaluate(z, n=80, steps=72, check=False):
    x, speed, dx = coords(z, 0, n, True)
    y, motion, dy = coords(z, 1, n, True)
    S = normalized_layer(x, x, steps, abs(speed))
    lu = linalg.lu_factor(S)
    solve = lambda b: linalg.lu_solve(lu, b)
    pressure = solve(incident(x))
    S1, D1, D2 = normalized_layer(y, x, steps)
    Y = incident(y)
    V = Y - S1 @ pressure
    gr = Y/(2*y.real) - D1 @ pressure
    gz = 1j*Y - D2 @ pressure
    Q = gr*motion.real + gz*motion.imag
    T = -gr*motion.imag + gz*motion.real
    tr = pressure[:, None]*(dx/speed[:, None]).real
    J = gr[:, None]*dy.real + gz[:, None]*dy.imag - S1@solve(tr)
    out = dict(V=V, Q=Q, T=T, q=pressure, J=J)
    if check:
        # Interior potential check assumes the design center lies in the inner disk.
        pt = z[0] + .1*(x[::max(n//8, 1)]-z[0])
        Si, Sr, Sz = normalized_layer(pt, x, steps)
        out['in_err'] = max(abs(Si@pressure - incident(pt)).max(),
                            abs(Sr@pressure - incident(pt)/2/pt.real).max(),
                            abs(Sz@pressure - 1j*incident(pt)).max())
        out['cond'] = np.linalg.cond(S)
        out['flux'] = np.vdot(V, Q).imag/(np.linalg.norm(V)*np.linalg.norm(Q))
        # Tangential and axial-translation tests (without using the shape Jacobian).
        out['t_err'] = rms(np.fft.ifft(np.fft.fft(V)*(1j*n*np.fft.fftfreq(n))) - T)
        out['z_err'] = rms(gz-S1@solve(pressure*(1j/speed).real)-1j*V)
    return out

def info(z, n, steps, h=2e-5):
    out = evaluate(z, n, steps, True)
    e = np.zeros_like(z)
    e[::3] = np.random.default_rng(608).normal(size=e[::3].shape)
    e /= np.linalg.norm(e)
    fd = (evaluate(z+h*e, n, steps)['V']-evaluate(z-h*e, n, steps)['V'])/(2*h)
    results = [n, steps, *[out[key] for key in ('cond', 'in_err', 'flux', 't_err', 'z_err')],
               rms(fd-out['J']@e)/rms(fd), rms(out['V'])/sqrt(z[0]), abs(out['q']).min()]
    print(" ".join("%.8g" % v for v in results))


def verify():
    print("n steps cond interior flux tangential axial shape_rel wall_rms min_pressure")
    for par in [(17., 4., 4., 3.2), (20., 8., 2., 3.2)]:
        z = design(5, *par)
        z[6:10] = .14, -.09, .04, .05
        print("shape", par, "ell", z[1])
        for n, steps in [(48, 64), (96, 80), (160, 96), (240, 128)]:
            info(z, n, steps)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("action", choices=['verify','explore'])
    parser.add_argument("--iterations", type=int, default=32)
    args = parser.parse_args()
    if args.action == "explore":
        explore(args.iterations)
    if args.action == "verify":
        verify()




def margins(z, n=48):
    tests = [np.array([z[2]*z[1]-1.1])]
    t = exp((2j*pi/n)*np.arange(n))
    for r in (0, 2):
        x, s = coords(z, r, n)
        h = x - z[0]
        tests.extend([(h / (z[2]*exp(r*z[1])*t)).real-.2,
                      (s / h).real-.18, x.real-.5])
    return np.concatenate(tests)


def winding(f):
    inc = np.angle(np.roll(f, -1)/f)
    return round(inc.sum()/(2*pi)), max(abs(inc))


def shifted(z, out, modes):
    n = len(out['V'])
    nu = np.rint(np.fft.fftfreq(n)*n)
    weight = exp(nu*z[1])*(abs(nu) <= modes)

    def slide(f):
        return np.fft.ifft(np.fft.fft(f)*weight)

    v, q, T, p = [out[s] for s in ("V", "Q", "T", "q")]
    a, b = -p+2j*slide(T), slide(q-1j*T)
    c = -p.conj()+2j*slide(T.conj())
    d = slide(q.conj()-1j*T.conj())
    det = a*d-b*c
    scale = sqrt((abs(a)**2+abs(c)**2)*(abs(b)**2+abs(d)**2))
    w, jump = winding(det)
    return (modes, w, round(jump, 5), round(min(abs(det)/scale), 8),
            round(rms(slide(v))/sqrt(z[0]), 6))


def objective(z, n=64):
    y, _, dy = coords(z, 1, n, True)
    if min(y.real) <= 0 or min(coords(z, 0, n)[0].real) <= 0:
        return 100., np.zeros_like(z)
    out = evaluate(z, n, 64)
    v = out["V"]
    val = np.mean(abs(v)**2/y.real)
    grad = (2*(v.conj()/y.real)@out["J"]).real-(abs(v/y.real)**2)@dy.real
    return val, grad/n


def inspect(z, n, steps):
    out = evaluate(z, n, steps, True)
    x = coords(z, 1, n)[0]
    gap = np.min(abs(x[:, None]-coords(z, 0, n)[0][None, :]))
    v = out['V']/incident(x)
    return dict(n=n, gap=float(gap), rms=float(rms(v)), sup=float(max(abs(v))),
                inerr=float(out['in_err']), cond=float(out['cond']),
                axial=float(out['z_err']), marg=float(min(margins(z, 512))),
                pressure_wind=winding(out['q'])[0],
                shift=[shifted(z, out, m) for m in [12, 18, 24, 32, 40] if m<n//2 and m*z[1]<23])

def fit(task):
    from scipy.optimize import minimize
    params, iterations = task
    z = design(5, *params)
    floor = min(margins(z))
    if floor < 0:
        return dict(seed=params, skipped=float(floor))
    # Restrict the parameter box for the exploratory search.
    bounds = [(max(4., z[0]-5), z[0]+5), (.15, .97), (1.6, 12)]
    bounds += [(-7., 7.)]*(len(z)-3)
    result = minimize(objective, z, jac=True, method="SLSQP", bounds=bounds,
                      constraints=[dict(type="ineq", fun=margins)],
                      options=dict(maxiter=iterations, ftol=1e-10))
    path = result.x
    return dict(seed=params, initial=math.sqrt(objective(z)[0]), result=result.message,
                iterations=result.nit, z=path.tolist(), coarse=inspect(path, 80, 80),
                fine=inspect(path, 176, 112))


def explore(steps):
    import json
    import multiprocessing
    designs = [(16., 4., 4., 3.2), (20., 8., 2., 3.2),
               (19., 6., 4., 3.3), (18., 3., 7., 3.1),
               (23., 9., 3.5, 3.1), (26., 7., 6., 6.1),
               (15., 5., 2., 3.4), (29., 9., 8., 5.9)]
    with multiprocessing.get_context("spawn").Pool(4) as pool:
        for result in pool.imap_unordered(fit, [(p, steps) for p in designs]):
            print(json.dumps(result))


if __name__ == "__main__":
    main()
