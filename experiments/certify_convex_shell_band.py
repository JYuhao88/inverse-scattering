"""Enclose four radial Dirichlet levels of one spherical shell using python-flint."""

from flint import arb, ctx


def certify():
    ctx.prec = 160
    pi = arb.pi()
    fixed_energy = 23 * pi**2
    angular_orders = (910078, 845754, 725991, 513353)
    radius = (arb(angular_orders[0]) + arb(1) / 2) / (pi * arb(22).sqrt())
    low_radius = radius - arb(1) / 2
    high_radius = radius + arb(1) / 2
    print(f"mid-radius: {radius}")
    for radial_order, ell in enumerate(angular_orders, start=1):
        coefficient = arb(ell) * (ell + 1)
        center = (radial_order * pi)**2 + coefficient / radius**2
        potential_width = coefficient * (1 / low_radius**2 - 1 / high_radius**2)
        mean_error = 3 * coefficient / (4 * low_radius**4)
        # Every radial level is within potential_width of its flat reference.
        # Use barriers at the true Rayleigh quotient ±10; adjacent radial
        # reference energies are separated by at least 3π² for every n≥1.
        assert 2 * potential_width + mean_error + 10 < 3 * pi**2
        assert potential_width + mean_error < 10
        error = mean_error + potential_width**2 / 10
        scaled_detuning = radius * (abs(center - fixed_energy) + error)
        scaled_other_gap = 2 * ell * radius / high_radius**2 - scaled_detuning
        assert scaled_detuning < arb(1) / 2
        assert scaled_other_gap > 16
        print(f"n={radial_order} ell={ell}  R*detuning ≤ {scaled_detuning}"
              f"  R*other-angular-gap ≥ {scaled_other_gap}")
    assert radius * (25 * pi**2 - fixed_energy) > 16


if __name__ == "__main__":
    certify()
