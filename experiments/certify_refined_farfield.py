"""Certify forward-amplitude separation around the frozen two-wall spectral fit.

NumPy/SciPy propose finite outgoing multipoles. The validation of their wall
residuals, the parameter box, and the final inequality use Arb ball arithmetic.
See notes/refined-farfield-certificate.md for the PDE and quadrature estimates.
"""

from dataclasses import dataclass
import json
from fractions import Fraction
from pathlib import Path

import numpy as np
from flint import acb, arb, ctx, fmpq
from scipy.linalg import lstsq
from scipy.special import eval_legendre, spherical_jn, spherical_yn


DEGREE = 70
NODES = 2048
STRIP = fmpq(1, 8)
COEFFICIENT_TOL = fmpq(1, 100000)
WAVENUMBER_TOL = fmpq(1, 100000)
I = acb(0, 1)


def exact_real(value):
    """Convert a rational or a binary64 trial number without decimal rounding."""
    num, den = value.as_integer_ratio()
    return arb(fmpq(num, den))


def fit_trial(shape):
    # Only a proposal. The proof accepts any coefficients passing the checks.
    x = np.cos(np.linspace(0, np.pi, 500))
    orders = np.arange(DEGREE + 1)
    radii = eval_legendre(np.arange(0, 9, 2), x[:, None]) @ np.array(shape, dtype=float)
    h = spherical_jn(orders, radii[:, None]) + 1j * spherical_yn(orders, radii[:, None])
    basis = eval_legendre(orders, x[:, None]) * h
    scaling = np.max(abs(basis), axis=0)
    scaled = lstsq(basis / scaling, -np.exp(1j * x * radii), cond=1e-14)[0]
    return [acb(exact_real(float(a.real)), exact_real(float(a.imag))) for a in scaled / scaling]


def legendre(x, degree):
    values = [arb(1), x]
    for ell in range(1, degree):
        values.append(((2 * ell + 1) * x * values[-1] - ell * values[-2]) / (ell + 1))
    return values


def hankel(s, degree):
    # Outgoing spherical Hankel functions, including the physical exp(i s).
    wave = (I * s).exp() / s
    values = [-I * wave, -wave * (1 + I / s)]
    for ell in range(1, degree):
        values.append((2 * ell + 1) / s * values[-1] - values[-2])
    return values


def strip_bounds(shape, trial):
    tau = arb(STRIP)
    nonconstant = sum(abs(a) * (2 * j * tau).exp() for j, a in enumerate(shape) if j)
    upper = abs(shape[0]) + nonconstant
    lower = shape[0] - nonconstant
    if not lower > 0:
        raise ArithmeticError("central radius could vanish in the complex strip")
    inv = 1 / lower
    h = [upper.exp() * inv, upper.exp() * inv * (1 + inv)]
    for ell in range(1, DEGREE + 1):
        h.append((2 * ell + 1) * inv * h[-1] + h[-2])
    incident = (upper * tau.cosh()).exp()
    value = incident
    derivative = tau.cosh() * incident
    curvature = tau.cosh() ** 2 * incident
    for ell, a in enumerate(trial):
        weight = abs(a) * (ell * tau).exp()
        value += weight * h[ell]
        h_first = ell * inv * h[ell] + h[ell + 1]
        derivative += weight * h_first
        curvature += weight * (2 * inv * h_first + (1 + ell * (ell + 1) * inv**2) * h[ell])
    return value, derivative, curvature


def central_residuals(shape, trial, nodes):
    """Upper bounds for the wall error and its first two argument derivatives in RMS."""
    if nodes < 2 or nodes % 2:
        raise ValueError("half-grid folding needs a positive even node count")
    total = arb(0)
    slope_total = arb(0)
    curvature_total = arb(0)
    for j in range(nodes // 2 + 1):
        x = (arb.pi() * (2 * j) / nodes).cos()
        polynomials = legendre(x, DEGREE)
        radius = sum(a * polynomials[2 * m] for m, a in enumerate(shape))
        h = hankel(radius, DEGREE + 1)
        incident = (I * x * radius).exp()
        value = incident
        slope = I * x * incident
        curvature = -(x**2) * incident
        inv = 1 / radius
        inv_sq = inv**2
        for ell, a in enumerate(trial):
            a_pol = a * polynomials[ell]
            value += a_pol * h[ell]
            h_first = ell * inv * h[ell] - h[ell + 1]
            slope += a_pol * h_first
            curvature += a_pol * ((ell * (ell + 1) * inv_sq - 1) * h[ell] - 2 * inv * h_first)
        weight = 1 if j in (0, nodes // 2) else 2
        total += weight * abs(value) ** 2
        slope_total += weight * abs(slope) ** 2
        curvature_total += weight * abs(curvature) ** 2
    m0, m1, m2 = strip_bounds(shape, trial)
    quadrature_factor = 2 / ((nodes * arb(STRIP)).exp() - 1)
    rms = (total / nodes + quadrature_factor * m0**2).sqrt()
    slope_rms = (slope_total / nodes + quadrature_factor * m1**2).sqrt()
    curvature_rms = (curvature_total / nodes + quadrature_factor * m2**2).sqrt()
    return rms, slope_rms, curvature_rms


@dataclass
class RadialBounds:
    lower: arb
    upper: arb
    slope: arb
    support: arb
    jacobian: arb


def radial_bounds(shape, delta):
    lower = shape[0] - sum(abs(a) for a in shape[1:]) - len(shape) * delta
    upper = sum(abs(a) for a in shape) + len(shape) * delta
    slope = sum(2 * j * (abs(a) + delta) for j, a in enumerate(shape))
    if not lower > 0:
        raise ArithmeticError("box must have positive radii")
    length = (upper**2 + slope**2).sqrt()
    return RadialBounds(lower, upper, slope, lower**2 / length, upper * length)


@dataclass
class TrialDisk:
    coefficients: list
    forward_numerator: acb
    error: arb
    center_rms: arb
    box_rms: arb
    wall: RadialBounds


def amplitude_disk(shape_values, error_per_radius_coefficient, frequency_tol=WAVENUMBER_TOL, nodes=NODES):
    trial = fit_trial(shape_values)
    shape = [exact_real(a) for a in shape_values]
    rms, slope_rms, curvature_rms = central_residuals(shape, trial, nodes)
    delta = arb(error_per_radius_coefficient)
    eps = arb(frequency_tol)
    if not (0 <= eps < 1 and 0 <= delta):
        raise ArithmeticError("box must have nonnegative widths and positive wavenumbers")
    wall = radial_bounds(shape, delta)
    k_upper = 1 + eps
    s_lower = (1 - eps) * wall.lower
    ds = len(shape) * delta + eps * wall.upper
    # |h_l(s)| decreases on the positive real axis by the positive polynomial
    # for s² |h_l(s)|². Differentiate the radial ODE once for the third derivative.
    h_lower = [abs(z) for z in hankel(s_lower, DEGREE + 1)]
    third = arb(1)
    for ell, a in enumerate(trial):
        first = (ell / s_lower) * h_lower[ell] + h_lower[ell + 1]
        eigenvalue = ell * (ell + 1)
        second = 2 * first / s_lower + (1 + eigenvalue / s_lower**2) * h_lower[ell]
        third += abs(a) * (2 * second / s_lower + (1 + (eigenvalue + 2) / s_lower**2) * first
                           + 2 * eigenvalue * h_lower[ell] / s_lower**3)
    wall_rms = rms + ds * slope_rms + ds**2 * curvature_rms / 2 + ds**3 * third / 6
    error = (2 * arb.pi()).sqrt() * wall.jacobian / wall.support * (
        1 + 4 * k_upper**2 * wall.upper**2).sqrt() * wall_rms
    # k times the forward far field, since P_l(1)=1.
    numerator = sum(a * (-I) ** (ell + 1) for ell, a in enumerate(trial))
    return TrialDisk(trial, numerator, error, rms, wall_rms, wall)


def separated_angular_integrals(wall_i, wall_o, gap_lower):
    """Uniform bounds on integrals of inverse squared and fourth-power distance on S²."""
    pi = arb.pi()
    distance = gap_lower / (1 + (pi * wall_i.slope / (2 * wall_i.lower))**2).sqrt()
    product = wall_i.lower * wall_o.lower
    if not distance**2 < 4 * product:
        raise ArithmeticError("expected the near-angle cutoff to lie on the sphere")
    integral2 = pi / product * (1 + (4 * product / distance**2).log())
    integral4 = pi / product * (2 / distance**2 - 1 / (4 * product))
    return integral2, integral4


def reciprocal_probe_bound(wall_i, wall_o, gap_lower, k_upper):
    """Bound the reciprocal inner total field on the outer wall in surface L2."""
    pi = arb.pi()
    integral2, _ = separated_angular_integrals(wall_i, wall_o, gap_lower)
    trace_source = (1 + 4 * k_upper**2 * wall_i.upper**2).sqrt()
    return (4 * pi * wall_o.jacobian).sqrt() * (
        1 + wall_i.jacobian * trace_source / wall_i.support * (integral2 / pi).sqrt())


def inner_green_layer_bound(wall_i, wall_o, integral2, integral4, k_upper):
    """L²(outer wall) norm bound for the inner outgoing Dirichlet Green single layer."""
    pi = arb.pi()
    weight = wall_i.upper + wall_i.slope**2 / wall_i.lower
    point_source = (weight * integral2).sqrt() / (4 * pi)
    point_multiplier = (weight * (
        wall_o.upper**2 * integral4 + 4 * k_upper**2 * wall_i.upper**2 * integral2
    )).sqrt() / (4 * pi)
    free = wall_o.jacobian / wall_o.lower
    smooth = 4 * pi * wall_o.jacobian * 2 * point_source * point_multiplier
    return free + smooth


def parity_response_bounds(inner, outer, k_upper):
    """Lower moduli for half the sum and half the difference of the two axial receivers."""
    responses = []
    for parity in (0, 1):
        numerator = sum(
            (inner.coefficients[ell] - outer.coefficients[ell]) * (-I)**(ell + 1)
            for ell in range(parity, DEGREE + 1, 2)
        )
        responses.append(abs(numerator) / k_upper - inner.error - outer.error)
    return responses


def main():
    ctx.prec = 256
    path = Path(__file__).with_name("baseline") / "refined_pair.json"
    params = json.loads(path.read_text(), parse_float=Fraction, parse_int=Fraction)["p"]
    inner = params[:5]
    gap = params[5:]
    if len(inner) != 5 or len(gap) != 5:
        raise ValueError("expected five radius and five gap coefficients")
    gap_lower = exact_real(gap[0] - sum(abs(a) for a in gap[1:])) - len(gap) * arb(COEFFICIENT_TOL)
    if not gap_lower > 0:
        raise ArithmeticError("strict nesting has not been certified")
    outer = [a + b for a, b in zip(inner, gap)]
    disk_i = amplitude_disk(inner, COEFFICIENT_TOL)
    disk_o = amplitude_disk(outer, 2 * COEFFICIENT_TOL)
    separation = abs(disk_i.forward_numerator - disk_o.forward_numerator) / (1 + arb(WAVENUMBER_TOL))
    margin = separation - disk_i.error - disk_o.error
    # Even, nonnegative Fourier weights of P_l(cos(theta)) give
    # |P_l(cos(theta)) - 1| <= l^2 theta^2/2 in the forward observation cap.
    cap_angle = arb(fmpq(1, 50))
    coefficients = zip(disk_i.coefficients, disk_o.coefficients)
    angular_weight = sum(ell**2 * abs(a - b) for ell, (a, b) in enumerate(coefficients))
    cap_margin = margin - cap_angle**2 * angular_weight / (2 * (1 - arb(WAVENUMBER_TOL)))
    l2_margin = cap_margin * (2 * arb.pi() * (1 - cap_angle.cos())).sqrt()
    # Bound the reciprocal inner total field on the outer boundary. Its pairing
    # annihilates every shell Neumann trace and equals 4π times the amplitude gap.
    pi = arb.pi()
    integral2, integral4 = separated_angular_integrals(disk_i.wall, disk_o.wall, gap_lower)
    k_upper = 1 + arb(WAVENUMBER_TOL)
    probe = reciprocal_probe_bound(disk_i.wall, disk_o.wall, gap_lower, k_upper)
    green_bound = inner_green_layer_bound(disk_i.wall, disk_o.wall, integral2, integral4, k_upper)
    quadratic_margin = (4 * pi * margin / green_bound).sqrt()
    trace_margin = 4 * pi * margin / probe
    parity_margins = [(4 * pi * response / green_bound).sqrt()
                      for response in parity_response_bounds(disk_i, disk_o, k_upper)]
    combined_margin = sum(x**2 for x in parity_margins).sqrt()
    print(f"central wall RMS upper bounds: {disk_i.center_rms.upper().str(12)}, {disk_o.center_rms.upper().str(12)}")
    print(f"parameter-box wall RMS upper bounds: {disk_i.box_rms.upper().str(12)}, {disk_o.box_rms.upper().str(12)}")
    print(f"forward amplitude error radii: {disk_i.error.upper().str(12)}, {disk_o.error.upper().str(12)}")
    print(f"trial separation lower bound: {separation.lower().str(12)}")
    print(f"physical separation lower bound: {margin.lower().str(12)}")
    print(f"forward-cap separation lower bound: {cap_margin.lower().str(12)}")
    print(f"full-sphere L2 separation lower bound: {l2_margin.lower().str(12)}")
    print(f"shell trace L2 residual lower bound: {trace_margin.lower().str(12)}")
    print(f"inner Green layer operator norm upper bound: {green_bound.upper().str(12)}")
    print(f"quadratic shell trace L2 residual lower bound: {quadratic_margin.lower().str(12)}")
    print(f"even and odd trace lower bounds: {parity_margins[0].lower().str(12)}, "
          f"{parity_margins[1].lower().str(12)}")
    print(f"combined parity trace lower bound: {combined_margin.lower().str(12)}")
    if not (parity_margins[0] > arb(fmpq(1516, 10000))
            and parity_margins[1] > arb(fmpq(1540, 10000))):
        raise ArithmeticError("the two standing-wave traces did not attain their stated bounds")
    if not quadratic_margin > arb(fmpq(224, 1000)):
        raise ArithmeticError("quadratic trace lower bound missed its stated margin")
    if not trace_margin > arb(fmpq(226, 10000)):
        raise ArithmeticError("shell trace mismatch was not certified")
    if not (margin > 50 and cap_margin > 39 and l2_margin > arb(fmpq(139, 100))):
        raise ArithmeticError("the verified lower bounds did not meet the stated margins")


if __name__ == "__main__":
    main()
