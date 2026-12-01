"""Bound the physical ball's first three angular projections on a source-free collar."""

from flint import acb, arb, ctx, fmpq


def interval(lower, upper):
    return arb((lower + upper) / 2, (upper - lower) / 2)


def spherical(x):
    sine, cosine = x.sin(), x.cos()
    j0, y0 = sine / x, -cosine / x
    j1, y1 = (j0 - cosine) / x, (y0 - sine) / x
    return (j0, j1, 3 * j1 / x - j0), (y0, y1, 3 * y1 / x - y0)


def certify():
    ctx.prec = 160
    lo, hi = fmpq(4493409, 1000000), fmpq(4493410, 1000000)
    assert spherical(arb(lo))[0][1] > 0 and spherical(arb(hi))[0][1] < 0
    root = interval(lo, hi)
    next_root_lower = fmpq(23, 4)
    assert spherical(arb(next_root_lower))[0][2] > 0
    assert arb(next_root_lower) < 2 * arb.pi()
    start, end = fmpq(1, 2), fmpq(19, 20)
    mass = arb((end ** 3 - start ** 3) / 3)
    steps = 512
    width = (end - start) / steps
    radii = [interval(start + i * width, start + (i + 1) * width) for i in range(steps)]
    # For j_1 at its Dirichlet zero, its radial norm squared equals j_0(root)^2 / 2.
    radial_norm_sq = spherical(root)[0][0] ** 2 / 2
    dipole = sum(r ** 2 * spherical(root * r)[0][1] for r in radii) * width
    raw_dipole_sq = dipole ** 2 / radial_norm_sq
    worst_angle = arb(1)
    worst_energy = arb(100)
    lower, upper = fmpq(4493, 1000), fmpq(91, 20)
    cells = 114
    for cell in range(cells):
        k = interval(lower + (upper - lower) * cell / cells,
                     lower + (upper - lower) * (cell + 1) / cells)
        wall_j, wall_y = spherical(k)
        moments = [arb(0) for _ in range(3)]
        for r in radii:
            jr, yr = spherical(k * r)
            for ell in range(3):
                moments[ell] += r ** 2 * (jr[ell] * wall_y[ell] - yr[ell] * wall_j[ell])
        rows = [(acb(0, 1) ** (ell + 1)) * arb(2 * ell + 1).sqrt() * width *
                moments[ell] / acb(wall_j[ell], wall_y[ell]) for ell in range(3)]
        det_sq = (rows[0].conjugate() * rows[2]).imag ** 2
        frob_sq = abs(rows[0]) ** 2 + abs(rows[2]) ** 2
        assert det_sq > 0
        beta_sq = raw_dipole_sq * det_sq / (mass * (det_sq + abs(rows[1]) ** 2 * frob_sq))
        assert beta_sq > 0
        # The spectral bound increases in beta squared. Reusing its certified
        # lower endpoint avoids treating two occurrences as independent intervals.
        angle_lower = beta_sq.lower()
        threshold = (root ** 2 + next_root_lower ** 2 * angle_lower) / (1 + angle_lower)
        if beta_sq.lower() < worst_angle:
            worst_angle = beta_sq.lower()
        if threshold.lower() < worst_energy:
            worst_energy = threshold.lower()
        if not threshold > upper ** 2:
            raise ArithmeticError(f"cell {cell}: {beta_sq=}, {threshold=}")
    print(f"first positive dipole root in [{lo}, {hi}]")
    print(f"{cells} frequency boxes over [{lower}, {upper}], {steps} radial boxes over [{start}, {end}]")
    print(f"lower bound for squared restriction angle: {worst_angle}")
    print(f"lower energy threshold: {worst_energy} > {upper ** 2}")


if __name__ == "__main__":
    certify()
