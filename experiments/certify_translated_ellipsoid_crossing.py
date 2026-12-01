"""Exact certificate for two crossing, nonconcentric rational ellipsoids.

Run with Python 3 and SymPy. All polynomial computations use Q.
"""

import sympy as sp


def main():
    x, y, z, t, lam = sp.symbols("x y z t lam")
    coordinates = (x, y, z)
    point = sp.Matrix(coordinates)
    a = sp.diag(2, 3, 12)
    b = sp.diag(1, 4, 9)
    center = sp.Matrix([sp.Rational(1, 5), sp.Rational(1, 7), sp.Rational(1, 9)])
    assert all(center) and len(set(b.diagonal())) == 3
    assert all(entry > 0 for entry in (*a.diagonal(), *b.diagonal()))

    na = a * (point - t * center)
    nb = b * point
    qa = (point - t * center).dot(na) - t**2
    qb = point.dot(nb) - t**2
    ga, gb, cross = na.dot(na), nb.dot(nb), na.dot(nb)

    # A singular intersection would give a kernel vector v of a pencil
    # matrix with vᵀ Q_B v = 0. Rank <= 2 makes the determinant derivative
    # zero. At rank 3 its adjugate is proportional to vvᵀ, with the same
    # consequence. The nonzero quartic leading coefficient covers [0:1].
    qa_matrix = sp.hessian(qa, (*coordinates, t)) / 2
    qb_matrix = sp.hessian(qb, (*coordinates, t)) / 2
    pencil = sp.Poly((qa_matrix + lam * qb_matrix).det(), lam, domain=sp.QQ)
    assert pencil.degree() == 4
    assert pencil.gcd(pencil.diff()).degree() == 0
    print(
        "Primitive pencil determinant:",
        pencil.clear_denoms()[1].primitive()[1].as_expr(),
    )

    # At infinity all three equations are diagonal. Invertibility in the
    # squared coordinates excludes every projective point there.
    infinity = sp.Matrix(
        [
            [
                sp.Poly(f.subs(t, 0), coordinates).coeff_monomial(v**2)
                for v in coordinates
            ]
            for f in (qa, qb, gb)
        ]
    )
    assert all(
        sp.expand(f.subs(t, 0) - sum(c * v**2 for c, v in zip(row, coordinates))) == 0
        for f, row in zip((qa, qb, gb), infinity.tolist())
    )
    infinity_det = infinity.det()
    assert infinity_det != 0
    print("Infinity determinant:", infinity_det)

    # The lexicographic basis presents the affine quotient as Q[z]/(P).
    # A squarefree P of degree eight gives eight reduced points over C,
    # hence simple zeros of g_B on the smooth projective curve.
    affine = [f.subs(t, 1) for f in (qa, qb, gb)]
    basis = sp.groebner(affine, *coordinates, domain=sp.QQ, order="lex")
    assert len(basis.polys) == 3
    x_rule, y_rule, equation = [poly.as_expr() for poly in basis.polys]
    assert (x_rule - x).free_symbols <= {z}
    assert (y_rule - y).free_symbols <= {z}
    assert equation.free_symbols == {z}
    eliminant = sp.Poly(equation, z, domain=sp.QQ)
    assert eliminant.degree() == 8
    assert eliminant.gcd(eliminant.diff()).degree() == 0

    # Exclude cancellation from the other squared normal or the mixed normal
    # pairing at these points by taking their residues in the same quotient.
    for auxiliary in (ga, cross):
        _, remainder = basis.reduce(auxiliary.subs(t, 1))
        assert remainder.free_symbols <= {z}
        assert eliminant.gcd(sp.Poly(remainder, z, domain=sp.QQ)).degree() == 0
    print(
        "Eight simple zeros of g_B; g_A and the mixed pairing are nonzero at all eight."
    )

    # Two points on the same connected real B-boundary lie on different sides
    # of A. Projective smoothness proved above makes the resulting rim transverse.
    for sign, p in [
        (1, (-1, 0, 0)),
        (-1, (0, sp.Rational(1, 2), 0)),
    ]:
        substitution = dict(zip((*coordinates, t), (*p, 1)))
        assert qb.subs(substitution) == 0
        level = qa.subs(substitution)
        assert sp.sign(level) == sign
        print(f"B-wall witness {p}: Q_A = {level}")


if __name__ == "__main__":
    main()
