"""Scout or certify a shifted exterior barrier for the outer quartic at k=6."""

import argparse
from math import comb, factorial

import numpy as np
from flint import acb, arb, ctx, fmpq
from scipy.linalg import lstsq
from scipy.special import eval_legendre, spherical_jn, spherical_yn

from certify_refined_farfield import I, exact_real, hankel, legendre


def fit_shifted(sign, shift, degree):
    """Propose binary64 coefficients for shifted outgoing multipoles."""
    theta = np.linspace(0, np.pi, 1000)
    mu = np.cos(theta)
    d = 1 - mu
    r = (d + np.sqrt(d * d + 4)) / 2
    z = r * mu
    rb = np.sqrt(r * r + 2 * shift * z + shift * shift)
    m = np.arange(degree + 1)
    rad = 6 * rb[:, None]
    basis = eval_legendre(m, ((z + shift) / rb)[:, None]) * (
        spherical_jn(m, rad) + 1j * spherical_yn(m, rad)
    )
    scales = np.max(abs(basis), axis=0)
    rhs = -np.exp(6j * sign * z)
    coeff = lstsq(basis / scales, rhs, cond=1e-14)[0] / scales
    if not np.isfinite(coeff).all():
        raise ArithmeticError("nonfinite trial coefficients")
    return coeff, np.sqrt(np.mean(abs(basis @ coeff - rhs) ** 2))


def scout():
    mu = np.cos(np.linspace(0, np.pi, 1800))
    radii = np.linspace(1.8, 2.22, 43)
    for shift in (0.0, 0.65, 0.7, 0.72):
        for sign in (1, -1):
            for degree in (28, 36, 46):
                coeff, rms = fit_shifted(sign, shift, degree)
                print(f"{shift=}, {sign=:+}, {degree=}, sampled wall rms={rms:.4g}", flush=True)
            m = np.arange(degree + 1)
            proj = eval_legendre(m, mu[:, None])
            r = radii[:, None]
            h = spherical_jn(m, 6 * r) + 1j * spherical_yn(m, 6 * r)
            trial = np.exp(6j * sign * (r * mu - shift)) + (h * coeff) @ proj.T
            minima = abs(trial).min(axis=1)
            for i in sorted(np.argsort(minima)[-5:]):
                radius = radii[i]
                samples = np.linspace(radius, 22, 1000)
                hp = spherical_jn(m, 6 * samples[:, None]) + 1j * spherical_yn(
                    m, 6 * samples[:, None]
                )
                a = (hp * ((-sign) ** m * coeff)).sum(axis=1)
                total = a + np.exp(-6j * (samples + sign * shift))
                print(f"  S={radius:.3f}: sphere min={minima[i]:.6f}; "
                      f"upstream |sc| max={abs(a).max():.6f}; "
                      f"upstream |total| min={abs(total).min():.6f}", flush=True)


def shifted_radius_squared(r):
    """Wall identity |x+0.7 e_3|^2 in terms of the original radius."""
    return -fmpq(2, 5) * r**2 + fmpq(7, 5) * r + fmpq(189, 100)


def wall_strip_bound(trial):
    """Bound the full trial residual on the closed complex azimuthal-free strip."""
    tau = arb(1) / 16
    t_upper = 1 + tau.cosh()
    root_lower = (4 - tau.sinh()**2).sqrt()
    r_upper = (t_upper + (4 + t_upper**2).sqrt()) / 2
    dr_upper = tau.cosh() * (1 + t_upper / root_lower) / 2
    if not (root_lower > 0 and r_upper < fmpq(5, 2) and dr_upper < fmpq(11, 10)):
        raise ArithmeticError("uncertified wall strip")
    # The shifted square differs from its value at Re(theta) by at most this
    # product, using |r-r_real| <= tau sup|r'| and the explicit quadratic.
    perturbation = fmpq(17, 5) * fmpq(11, 10) * tau
    rb_lower = (fmpq(289, 100) - perturbation).sqrt()
    rb_upper = (fmpq(623, 200) + perturbation).sqrt()
    if not rb_lower > 0:
        raise ArithmeticError("the shifted wall radius crosses its square-root cut")
    z_upper = fmpq(5, 2) * tau.cosh()
    mu_upper = (z_upper + fmpq(7, 10)) / rb_lower
    inv_s = 1 / (6 * rb_lower)
    h0 = (6 * rb_upper).exp() * inv_s
    h_bounds = [h0, h0 * (1 + inv_s)]
    for ell in range(1, len(trial) - 1):
        h_bounds.append((2 * ell + 1) * inv_s * h_bounds[-1] + h_bounds[-2])
    # The Legendre recurrence implies |P_l(mu)| <= (2 sup|mu|+1)^l.
    bound = (6 * z_upper).exp() + sum(
        abs(a) * h * (2 * mu_upper + 1) ** ell
        for ell, (a, h) in enumerate(zip(trial, h_bounds))
    )
    return tau, bound


def wall_rms(trial, sign, nodes=4096):
    """Flat periodic wall RMS by interval evaluation and a strip alias bound."""
    degree = len(trial) - 1
    shift = arb(7) / 10
    tau, strip_bound = wall_strip_bound(trial)
    total = arb(0)
    for j in range(nodes // 2 + 1):
        mu = (arb.pi() * 2 * j / nodes).cos()
        t = 1 - mu
        r = (t + (t**2 + 4).sqrt()) / 2
        z = r * mu
        rb = shifted_radius_squared(r).sqrt()
        vals = zip(legendre((z + shift) / rb, degree), hankel(6 * rb, degree), trial)
        f = (6 * sign * I * z).exp() + sum(p * h * a for p, h, a in vals)
        weight = 1 if j in (0, nodes // 2) else 2
        total += weight * abs(f)**2
    alias = 2 * strip_bound**2 / ((nodes * tau).exp() - 1)
    return (total / nodes + alias).sqrt()


def reciprocal_error(residual, radius):
    """Certify the collar geometry and a physical error outside its sphere."""
    a = arb(17) / 10
    beta = arb(177) / 100
    if not (
        shifted_radius_squared(1 + arb(2).sqrt()) > a**2
        and beta**2 > fmpq(623, 200)
        and radius > beta
        and 6 * (radius - a) < arb.pi()
    ):
        raise ArithmeticError("uncertified shifted collar geometry or spectrum")
    clearance = radius - beta
    # Original radial graph: 1 <= R < 5/2, |R_theta| <= 1.
    # Thus J/h <= (5/2)((5/2)^2+1)=145/8. On the source wall
    # |y| <= 5/2, so the reciprocal multiplier bound is
    # (31+(5/2)/clearance)/(4*pi*clearance).
    return ((2 * arb.pi()).sqrt() * fmpq(145, 8) * (31 + fmpq(5, 2) / clearance)
            * residual / clearance)


def shifted_sphere_lower(trial, sign, radius, cells=4096):
    """Bound the trial on every angle of the shifted sphere by interpolation."""
    degree = len(trial) - 1
    step = arb.pi() / cells
    s = 6 * radius
    factors = [a * h for a, h in zip(trial, hankel(s, degree))]
    curvature = s + s**2 + sum(ell**2 * abs(a) for ell, a in enumerate(factors))
    error = curvature * step**2 / 8
    lower = None
    previous = None
    for j in range(cells + 1):
        cosine = (j * step).cos()
        z = radius * cosine - fmpq(7, 10)
        value = (6 * I * sign * z).exp() + sum(
            a * p for a, p in zip(factors, legendre(cosine, degree))
        )
        if previous is not None:
            chord = min(abs(previous).lower(), abs(value).lower()) - abs(value - previous) / 2
            bound = (chord - error).lower()
            lower = bound if lower is None else min(lower, bound)
        previous = value
    return lower


def upstream_ray_upper(trial, sign, radius, bernstein_degree=80):
    """Bound the full scattered trial ray by its exact Bernstein coefficients."""
    s0 = 6 * radius
    power = [acb(0) for _ in range(len(trial) + 1)]
    for ell, a in enumerate(trial):
        phase = a * (-sign) ** ell * (-I) ** (ell + 1) / s0
        for m in range(ell + 1):
            ratio = fmpq(factorial(ell + m), factorial(m) * factorial(ell - m))
            power[m + 1] += phase * ratio * (I / (2 * s0)) ** m
    n = bernstein_degree
    return max(
        abs(sum(power[m] * fmpq(comb(j, m), comb(n, m))
                    for m in range(min(j, len(power) - 1) + 1))).upper()
        for j in range(n + 1)
    )


def certify():
    ctx.prec = 256
    radius = arb(11) / 5
    for sign, sphere_threshold, ray_threshold in ((1, 3128, 651204), (-1, 3177, 669056)):
        proposed, _ = fit_shifted(sign, 0.7, 36)
        trial = [acb(exact_real(float(a.real)), exact_real(float(a.imag))) for a in proposed]
        residual = wall_rms(trial, sign)
        error = reciprocal_error(residual, radius)
        sphere = shifted_sphere_lower(trial, sign, radius) - error
        ray = upstream_ray_upper(trial, sign, radius) + error
        print(f"{sign=:+}: wall RMS <= {residual}; reciprocal point error <= {error}", flush=True)
        print(f"{sign=:+}: physical sphere modulus >= {sphere}; "
              f"physical upstream scattered modulus <= {ray}", flush=True)
        if not (
            error < fmpq(287, 10**12)
            and sphere > fmpq(sphere_threshold, 10**5)
            and ray < fmpq(ray_threshold, 10**6)
        ):
            raise ArithmeticError("one of the strict physical barrier checks failed")
    print("shifted collar lambda_1 > 36 for both incidence signs", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--scout", action="store_true")
    args = parser.parse_args()
    if args.scout:
        scout()
    else:
        certify()
