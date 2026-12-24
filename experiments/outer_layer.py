"""Exact first variation of the floating, equal-curve torus_pair Nyström rule.

This is a discrete sensitivity, not an interval certificate.  Import alongside
experiments/torus_pair.py.  The source is the unit axial plane wave at k=1.
"""
import numpy as np
from scipy import linalg, special
from torus_pair import rule, incident


def outer_pressure(x, speed, dx, dspeed, steps=72):
    """Return q, dq, cond(S), checkerr for an equally spaced, even angular grid.

    x=rho+i*y and speed=w*F'(w) have shape (n,).  dx and dspeed have
    shape (n,p), for real shape parameters at fixed grid angles.  q has
    the normalization sqrt(rho)*abs(speed)*normal_derivative.  checkerr
    is the maximum relative residual in the original and differentiated
    boundary equations, not a quadrature or physical error estimate.
    """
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
    rhs = incident(x)
    q = linalg.lu_solve(lu, rhs)
    condS = np.linalg.cond(S)
    checkerr = np.linalg.norm(S@q-rhs)/np.linalg.norm(rhs)
    if dx.shape[1] == 0:
        return q, np.empty_like(dx), condS, float(checkerr)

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
    drhs = rhs[:, None]*(.5*Z + 1j*Y)
    dq = linalg.lu_solve(lu, drhs-dSq)
    num = np.linalg.norm(S@dq+dSq-drhs, axis=0)
    scale = np.linalg.norm(drhs, axis=0)+np.linalg.norm(dSq, axis=0)
    checkerr = max(checkerr, np.max(num/np.maximum(scale, np.finfo(float).tiny)))
    return q, dq, condS, float(checkerr)
