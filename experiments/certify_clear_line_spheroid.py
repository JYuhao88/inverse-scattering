"""Certify the axial spheroid intersection and near-wall tests with python-flint."""

from flint import arb, ctx


def certify():
    ctx.prec = 192
    k = arb(12)
    half_width = arb(17) / 20
    depth = arb(21) / 50
    window = arb(1) / 10
    axial_radius = arb(1) / 4
    mass = (9 + 37 * k**2 / 8).sqrt()
    clearance_at_anchor = (1 - depth**2).sqrt()
    gain = depth * (1 - axial_radius / (axial_radius**2 + clearance_at_anchor**2).sqrt())
    anchor_lower = 1 - mass * (-k * gain).exp() / clearance_at_anchor
    edge_clearance = (1 - half_width**2).sqrt()
    lower_edge = 1 + mass / edge_clearance
    upper_edge = 1 + mass * (2 * k * half_width).exp() / edge_clearance
    anchor_bound = ((half_width + depth) / (2 * half_width) * lower_edge.log()
                    + (half_width - depth) / (2 * half_width) * upper_edge.log()).exp()
    scale = arb.pi() / (4 * half_width)
    horizontal = (2 * scale * window).cosh()
    vertical = (2 * scale * depth).cos()
    factor = ((horizontal - vertical) / (horizontal + vertical)).sqrt()
    count = (anchor_bound / anchor_lower).log() / (-factor.log())
    assert count > arb(1183) / 100 and count < arb(1184) / 100

    nodes = [-window + 2 * window * j / 11 for j in range(12)]
    inverse_separations = arb(0)
    for j, node in enumerate(nodes):
        separation = arb(1)
        for i, other in enumerate(nodes):
            if i != j:
                separation *= abs((scale * (node - other)).tanh())
        inverse_separations += 1 / separation
    residual = ((lower_edge * upper_edge).sqrt()
                * (anchor_lower / anchor_bound - factor**len(nodes))
                / ((1 + factor**len(nodes)) * inverse_separations))
    displacement = arb(1) / arb(10)**20
    wall_lower = residual - displacement * mass * (2 * k + 4)
    assert wall_lower > 0
    for name, value in [("mass upper bound", mass), ("anchor lower bound", anchor_lower),
                        ("zero count upper bound", count), ("sample amplitude lower bound", residual),
                        ("perturbed sample amplitude lower bound", wall_lower)]:
        print(f"{name}: {value}")


if __name__ == "__main__":
    certify()
