"""Arb validation of axial far-field separation for the actual quartic pair."""

import argparse
from fractions import Fraction
from math import factorial

import numpy as np
from flint import acb, arb, ctx, fmpq
from scipy.linalg import lstsq
from scipy.special import eval_legendre, spherical_jn, spherical_yn

from certify_refined_farfield import I, exact_real, hankel, legendre

TAYLOR_ORDER = 6


def rational(value):
    return arb(fmpq(value.numerator, value.denominator))


def fit_trial(outer, sign, degree):
    x = np.cos(np.linspace(0, np.pi, 800))
    t = 1 - x if outer else 1 + x
    roots = np.sqrt(t * t + 4)
    r = (roots + t) / 2 if outer else 2 / (roots + t)
    s = 6 * r
    modes = np.arange(degree + 1)
    basis = eval_legendre(modes, x[:, None]) * (
        spherical_jn(modes, s[:, None]) + 1j * spherical_yn(modes, s[:, None]))
    scales = np.max(abs(basis), axis=0)
    solution = lstsq(basis / scales, -np.exp(1j * sign * s * x), cond=1e-15)[0] / scales
    if not np.isfinite(solution).all():
        raise ArithmeticError("nonfinite trial coefficients")
    return [acb(exact_real(float(a.real)), exact_real(float(a.imag))) for a in solution]


def hankel_taylor(value, first, inv, eigenvalue, size, majorant=False):
    """Hankel argument Taylor coefficients from the spherical Bessel ODE."""
    result = [value, first]
    for j in range(size - 2):
        factor = j*(j+1) - eigenvalue
        middle = 1 + (abs(factor) if majorant else factor)*inv**2
        rhs = 2*(j+1)**2*inv*result[j+1] + middle*result[j]
        if j >= 1:
            rhs += 2*inv*result[j-1]
        if j >= 2:
            rhs += inv**2*result[j-2]
        result.append((rhs if majorant else -rhs)/((j+2)*(j+1)))
    return result


def strip_majorants(trial, outer):
    """Bounds on argument Taylor coefficients on the central complex wall."""
    tau = arb(1) / 8
    # t=1±cos(theta) has Re t >= 1-cosh(tau), |t| <= 1+cosh(tau),
    # and |Im t| <= sinh(tau). Use sqrt(t²+4) on the positive-real branch.
    t_max = 1 + tau.cosh()
    root_max = (4 + t_max**2).sqrt()
    denom_lower = (4 - tau.sinh()**2).sqrt() + 1 - tau.cosh()
    denom_upper = t_max + root_max
    below, above = (3 * denom_lower, 3 * denom_upper) if outer else (
        12 / denom_upper, 12 / denom_lower)
    if not below > 0:
        raise ArithmeticError("radial Hankel argument must avoid zero on the strip")
    inv = 1 / below
    h = [above.exp() * inv, above.exp() * inv * (1 + inv)]
    for ell in range(1, len(trial)):
        h.append((2 * ell + 1) * inv * h[-1] + h[-2])
    x_max = tau.cosh()
    inc = (above * x_max).exp()
    values = [inc*x_max**j/factorial(j) for j in range(TAYLOR_ORDER)]
    for ell, a in enumerate(trial):
        weight = abs(a) * (ell * tau).exp()
        first = ell * inv * h[ell] + h[ell+1]
        for j, value in enumerate(hankel_taylor(
                h[ell], first, inv, ell*(ell+1), TAYLOR_ORDER, majorant=True)):
            values[j] += weight * value
    return values


def wall_rms(trial, outer, sign, nodes):
    degree = len(trial) - 1
    sums = [arb(0) for _ in range(TAYLOR_ORDER)]
    for j in range(nodes // 2 + 1):
        x = (arb.pi() * 2 * j / nodes).cos()
        t = 1 - x if outer else 1 + x
        root = (t**2 + 4).sqrt()
        s = 3 * (root + t) if outer else 12 / (root + t)
        incident = (I * sign * s * x).exp()
        values = [incident*(I*sign*x)**m/factorial(m) for m in range(TAYLOR_ORDER)]
        p = legendre(x, degree)
        h = hankel(s, degree + 1)
        inv = 1/s
        for ell, a in enumerate(trial):
            first = ell*inv*h[ell] - h[ell+1]
            weight = a * p[ell]
            for order, value in enumerate(hankel_taylor(
                    h[ell], first, inv, ell*(ell+1), TAYLOR_ORDER)):
                values[order] += weight * value
        mult = 1 if j in (0, nodes // 2) else 2
        for order, value in enumerate(values):
            sums[order] += mult * abs(value)**2
    alias = 2 / ((arb(nodes) / 8).exp() - 1)
    return [(value / nodes + alias * bound**2).sqrt()
            for value, bound in zip(sums, strip_majorants(trial, outer))]


def physical_disk(trial, outer, sign, nodes, c_tol, k_tol):
    coefficients_rms = wall_rms(trial, outer, sign, nodes)
    c_lo, c_hi = 1-c_tol, 1+c_tol
    k_lo, k_hi = 6-k_tol, 6+k_tol
    r_min = c_lo.sqrt() if outer else (1+c_lo).sqrt()-1
    r_max = 1+(1+c_hi).sqrt() if outer else c_hi.sqrt()
    # R_theta is bounded by R_mu, and 0 <= 1±mu <= 2.
    slope_bound = (1 + 1/(1+c_lo).sqrt())/2 if outer else arb(1)/2
    radial_length = (r_max**2 + slope_bound**2).sqrt()
    jacobian = r_max * radial_length
    support = r_min**2 / radial_length
    ds = k_hi * c_tol / (2*c_lo.sqrt()) + k_tol * r_max
    s_min = r_min * k_lo
    h = [abs(value) for value in hankel(s_min, len(trial))]
    bound = arb(1)/factorial(TAYLOR_ORDER)
    inv = 1/s_min
    for ell, a in enumerate(trial):
        first = ell*inv*h[ell] + h[ell+1]
        bound += abs(a)*hankel_taylor(
            h[ell], first, inv, ell*(ell+1), TAYLOR_ORDER+1, majorant=True)[-1]
    box_rms = sum(b*ds**j for j, b in enumerate(coefficients_rms)) + bound*ds**TAYLOR_ORDER
    error = (2*arb.pi()).sqrt() * jacobian / support * (
        1 + 4*k_hi**2*r_max**2).sqrt() * box_rms
    print(f"sign={sign:+} outer={outer}: RMS={coefficients_rms[0]}, box RMS={box_rms}, error={error}",
          flush=True)
    return error


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=36)
    parser.add_argument("--nodes", type=int, default=1024)
    parser.add_argument("--c-tol", type=Fraction, default=Fraction(1, 100000))
    parser.add_argument("--k-tol", type=Fraction, default=Fraction(1, 100000))
    parser.add_argument("--cap", type=Fraction, default=Fraction(1, 50))
    parser.add_argument("--threshold", type=Fraction, default=Fraction(9))
    args = parser.parse_args()
    ctx.prec = 256
    if not (args.degree >= 2 and args.nodes >= 4 and args.nodes % 2 == 0 and
            0 <= args.c_tol < 1 and 0 <= args.k_tol < 6 and 0 < args.cap <= 1):
        raise ValueError("require a positive wavenumber/shape box and even quadrature size")
    c_tol, k_tol = rational(args.c_tol), rational(args.k_tol)
    cap = rational(args.cap)
    print(f"degree={args.degree}, nodes={args.nodes}, c_tol={args.c_tol}, "
          f"k_tol={args.k_tol}, cap={args.cap}, threshold={args.threshold}", flush=True)
    good = True
    for sign in (1, -1):
        trials = [fit_trial(outer, sign, args.degree) for outer in (False, True)]
        errors = [physical_disk(trial, outer, sign, args.nodes, c_tol, k_tol)
                  for trial, outer in zip(trials, (False, True))]
        differences = [a-b for a, b in zip(*trials)]
        numerator = sum(a * (-I)**(ell+1) * sign**ell
                        for ell, a in enumerate(differences))
        gap = abs(numerator)/(6+k_tol) - sum(errors)
        angular_loss = cap**2/(2*(6-k_tol)) * sum(
            ell**2 * abs(a) for ell, a in enumerate(differences))
        cap_gap = gap - angular_loss
        l2_gap = cap_gap * (2*arb.pi()*(1-cap.cos())).sqrt()
        print(f"sign={sign:+} forward gap lower={gap}, cap gap lower={cap_gap}, "
              f"L2 gap lower={l2_gap}", flush=True)
        good = good and cap_gap > rational(args.threshold)
    if not good:
        raise ArithmeticError("the requested strict physical amplitude gap was not certified")


if __name__ == "__main__":
    main()
