"""Certify a shifted exterior barrier and a solid spectral gap at c=1, k=6."""

from math import comb, factorial

from certify_quartic_farfield import fit_trial, wall_rms
from certify_refined_farfield import I, hankel, legendre
from flint import acb, arb, ctx, fmpq


def geometry_and_error(residual):
    """Uniform reciprocal point error for |x+e_3/3| >= 1."""
    inner_radius = arb(2) / 3
    outer_radius = arb(187) / 250
    true_outer_radius_sq = inner_radius**2 + (2 - arb(2).sqrt()) ** 2 / 3
    if not true_outer_radius_sq < outer_radius**2:
        raise ArithmeticError("The shifted circumball does not enclose the quartic")
    if not 6 * (1 - inner_radius) < arb.pi():
        raise ArithmeticError("The shifted collar is not spectrally subcritical")

    argument = 6 * outer_radius
    if not (
        arb.pi() < argument < 3 * arb.pi() / 2
        and argument < 2 * arb.pi()
        and argument.sin() - argument * argument.cos() > 0
    ):
        raise ArithmeticError("The shifted circumball's second level is not certified")

    clearance = 1 - outer_radius
    # About the original origin, R <= 1, |R_theta| <= 1/2 and R > 2/5.
    # The upper radial area factor divided by the lower star support is 125/16.
    return (
        (2 * arb.pi()).sqrt()
        * fmpq(125, 16)
        * (13 + 1 / clearance)
        * residual
        / clearance
    )


def shifted_sphere_lower(trial, sign, cells=4096):
    """Enclose the minimum trial modulus over the entire shifted unit sphere."""
    degree = len(trial) - 1
    step = arb.pi() / cells
    radial = [abs(value) for value in hankel(arb(4), degree + 1)]
    curvature = arb(42)
    for ell, a in enumerate(trial):
        first = ell * radial[ell] / 4 + radial[ell + 1]
        second = (1 + fmpq(ell * (ell + 1), 16)) * radial[ell] + first / 2
        angular_second = fmpq(9 * ell**2, 4) + 6 * ell
        curvature += abs(a) * (
            36 * second + (15 + 18 * ell) * first + angular_second * radial[ell]
        )
    interpolation_error = curvature * step**2 / 8
    minimum = None
    previous = None
    for j in range(cells + 1):
        cosine = (j * step).cos()
        z = cosine - arb(1) / 3
        r = (arb(10) / 9 - 2 * cosine / 3).sqrt()
        trial_value = (6 * sign * I * z).exp() + sum(
            a * p * h
            for a, p, h in zip(trial, legendre(z / r, degree), hankel(6 * r, degree))
        )
        if previous is not None:
            chord_lower = min(abs(trial_value).lower(), abs(previous).lower())
            chord_lower -= abs(trial_value - previous) / 2
            panel_lower = (chord_lower - interpolation_error).lower()
            minimum = panel_lower if minimum is None else min(minimum, panel_lower)
        previous = trial_value
    return minimum


def upstream_ray_upper(trial, sign, bernstein_degree=80):
    """Upper-bound the trial scattered modulus on the full upstream shifted ray."""
    # With x=-e_3/3 - sign*t*e_3, t>=1, the original-axis argument
    # s=6|x| has initial value s0, and P_l(omega_z)=(-sign)^l.
    s0 = arb(6 + 2 * sign)
    power = [acb(0) for _ in range(len(trial) + 1)]
    for ell, a in enumerate(trial):
        factor = a * (-sign) ** ell * (-I) ** (ell + 1) / s0
        for m in range(ell + 1):
            coefficient = fmpq(factorial(ell + m), factorial(m) * factorial(ell - m))
            power[m + 1] += factor * coefficient * (I / (2 * s0)) ** m
    # The polynomial in u=s0/s represents the outgoing trial after dividing
    # out exp(i*s). Each Bernstein basis vector is nonnegative on u in [0,1].
    n = bernstein_degree
    return max(
        abs(
            sum(
                power[m] * fmpq(comb(j, m), comb(n, m))
                for m in range(min(j, len(power) - 1) + 1)
            )
        ).upper()
        for j in range(n + 1)
    )


def main():
    ctx.prec = 256
    for sign, sphere_cutoff, ray_cutoff in ((1, 111, 517), (-1, 137, 579)):
        trial = fit_trial(outer=False, sign=sign, degree=36)
        residual = wall_rms(trial, outer=False, sign=sign, nodes=1024)[0]
        error = geometry_and_error(residual)
        sphere = shifted_sphere_lower(trial, sign) - error
        ray = upstream_ray_upper(trial, sign) + error
        print(f"sign={sign:+} wall RMS={residual}; point error <= {error}", flush=True)
        print(
            f"sign={sign:+} physical sphere modulus >= {sphere}; "
            f"upstream scattered modulus <= {ray}",
            flush=True,
        )
        if not (
            error < fmpq(1, 5000)
            and sphere > fmpq(sphere_cutoff, 1000)
            and ray < fmpq(ray_cutoff, 1000)
        ):
            raise ArithmeticError("A strict shifted exterior barrier was not certified")
    print(
        "shifted collar lambda_1 > 36 and shifted circumball lambda_2 > 36", flush=True
    )


if __name__ == "__main__":
    main()
