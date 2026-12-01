"""Exact Helmholtz jet obstruction at the orthogonal ellipsoid rim.

For A=diag(2,3/2,4/3) centered at e1 and B=diag(2,3,4) centered at
zero, take coordinates s=Q_A, t=Q_B, z=x3 near x2>0 and z=0. Write
m for the first nonzero normal degree of any putative analytic homogeneous
Helmholtz field vanishing on both walls, and q for the initial z-order of
its rim coefficient. The degree m+2 corner equation requires 4q=3m+1.
Run with Python 3 and SymPy. Computations are symbolic in m and q.
"""

import sympy as sp

I = sp.I
Q = sp.Rational
D = sp.sqrt(10)
S, T = sp.symbols("s t")
M, ORDER = sp.symbols("m q", real=True)
GAMMA = sp.symbols("gamma", real=True, positive=True)

# Dictionaries index W^i * Wbar^j, where W=s+i gamma t. Indices can
# be affine functions of the symbolic degree M.


def add(*polynomials):
    result = {}
    for polynomial in polynomials:
        for term, coefficient in polynomial.items():
            result[term] = result.get(term, 0) + coefficient
    return result


def scale(polynomial, constant):
    return {term: constant * coefficient for term, coefficient in polynomial.items()}


def multiply(left, right):
    result = {}
    for (i, j), c in left.items():
        for (k, ell), d in right.items():
            term = (i + k, j + ell)
            result[term] = result.get(term, 0) + c * d
    return result


def power(polynomial, exponent):
    result = {(0, 0): 1}
    for _ in range(exponent):
        result = multiply(result, polynomial)
    return result


def derivative(polynomial, index):
    return {
        (i - int(index == 0), j - int(index == 1)): (i, j)[index] * c
        for (i, j), c in polynomial.items()
        if (i, j)[index] != 0
    }


def ds(polynomial):
    return add(derivative(polynomial, 0), derivative(polynomial, 1))


def dt(polynomial):
    return scale(
        add(derivative(polynomial, 0), scale(derivative(polynomial, 1), -1)),
        I * GAMMA,
    )


def in_complex_coordinates(expression):
    s = {(1, 0): Q(1, 2), (0, 1): Q(1, 2)}
    t = {(1, 0): 1 / (2 * I * GAMMA), (0, 1): -1 / (2 * I * GAMMA)}
    return add(
        *[
            scale(multiply(power(s, i), power(t, j)), c)
            for (i, j), c in sp.Poly(expression, S, T).terms()
        ]
    )


def normal_coefficients():
    """Normal Taylor jets of |∇Q_A|² and |∇Q_B|² at z=0."""
    # At z=0, x1=2−sqrt(5/2+s−t/2) and 3*x2²=1+t−2*x1².
    d = S - T / 2
    x1 = 2 - D / 2 - d / D + d**2 / (10 * D)
    x2_sq = (1 + T - 2 * x1**2) / 3
    a = sp.Poly(16 * (x1 - 1) ** 2 + 9 * x2_sq, S, T)
    b = sp.Poly(16 * x1**2 + 36 * x2_sq, S, T)

    def degree_part(polynomial, degree):
        return sp.simplify(
            sum(c * S**i * T**j for (i, j), c in polynomial.terms() if i + j == degree)
        )

    return tuple(degree_part(a, j) for j in range(3)), tuple(
        degree_part(b, j) for j in range(3)
    )


def parity_at_even_degree(exponent):
    """Parity is constant as a function of the even integer M."""
    polynomial = sp.Poly(exponent, M)
    assert polynomial.degree() <= 1 and all(
        c.is_Integer for c in polynomial.all_coeffs()
    )
    return (-1) ** polynomial.eval(0)


def correction_and_source(degree, a, b):
    """Construct U_{m+1} and return the order-m source for U_{m+2}."""
    a0, a1, a2 = a
    _, b1, b2 = b
    a1, a2, b1, b2, mixed = map(in_complex_coordinates, (a1, a2, b1, b2, 8 * (S + T)))

    def first(polynomial):
        # ∇Q_A·∇Q_B=4(s+t). At the z^q coefficient, z∂_z acts as q.
        return add(
            multiply(a1, ds(ds(polynomial))),
            multiply(b1, dt(dt(polynomial))),
            multiply(mixed, ds(dt(polynomial))),
            scale(ds(polynomial), Q(29, 3) + Q(16, 3) * ORDER),
            scale(dt(polynomial), 18 + 16 * ORDER),
        )

    # Im(W^m) is the unique leading Dirichlet harmonic direction.
    leading = {(degree, 0): -I / 2, (0, degree): I / 2}

    # 4*a0*∂_W∂_Wbar is the principal normal Laplacian. Invert it
    # termwise on −first(leading), then correct the values on both axes.
    particular = {
        (i + 1, j + 1): -c / (4 * a0 * (i + 1) * (j + 1))
        for (i, j), c in first(leading).items()
    }
    axis_t_zero = sum(particular.values())
    axis_s_zero = sum(parity_at_even_degree(j) * c for (_, j), c in particular.items())
    next_order = add(
        particular,
        {
            (degree + 1, 0): (-axis_t_zero - axis_s_zero) / 2,
            (0, degree + 1): (-axis_t_zero + axis_s_zero) / 2,
        },
    )

    # The remaining U_{m,zz}+k²U_m is odd in both normal coordinates.
    # It is orthogonal to sin((m+2)θ) on the normalized quarter circle,
    # even when the normal coefficients of U_m vary with z.
    return add(
        first(next_order),
        multiply(a2, ds(ds(leading))),
        multiply(b2, dt(dt(leading))),
    )


def corner_projection(source, degree):
    """Integrate the normal source against sin((m+2)θ) on [0,π/2]."""
    result = 0
    p = degree + 2
    for (i, j), coefficient in source.items():
        # W=e^(iθ) on the unit normal circle. Every sine component of
        # the degree-m source is orthogonal to sin((m+2)θ).
        assert sp.expand(i + j - degree) == 0
        frequency = i - j
        plus = p + frequency
        minus = p - frequency
        # Both integers have constant mod-4 residues for even m:
        # p +/- (i-j) = 2*(i+1) or 2*(j+1).
        weight = (1 - parity_at_even_degree(i + 1)) / (2 * plus)
        weight += (1 - parity_at_even_degree(j + 1)) / (2 * minus)
        result += sp.re(coefficient) * weight
    return result


def main():
    a, b = normal_coefficients()
    assert sp.simplify(a[0] - (20 - 4 * D)) == 0
    assert sp.simplify(b[0] - (-40 + 16 * D)) == 0
    gamma_sq = sp.simplify(a[0] / b[0])

    # Symbolic indices describe every even m>=8 without a negative
    # exponent. Test the small degrees separately with explicit indices.
    for degree in (sp.Integer(2), sp.Integer(4), sp.Integer(6), M):
        source = correction_and_source(degree, a, b)
        projected = corner_projection(source, degree)
        actual = sp.cancel((GAMMA * projected).expand()).subs(GAMMA**2, gamma_sq)
        expected = (
            (D + 4)
            * degree
            * (degree + 2)
            * (4 * ORDER - 3 * degree - 1)
            / (90 * (degree + 1))
        )
        assert sp.simplify(actual - expected) == 0
        print(f"m={degree}: gamma times corner obstruction = {sp.factor(expected)}")


if __name__ == "__main__":
    main()
