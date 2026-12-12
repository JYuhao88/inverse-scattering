"""Exact checks of the transverse harmonic cone and the 5:4 waist.

For T_n the degree in A is at most floor(n/2) per entry.  The determinant
identities are proved by interpolation using exact rational arithmetic.
All coefficient arrays are computed by polynomial differentiation.
"""
from fractions import Fraction as Q
from hashlib import sha256
from math import factorial
from pathlib import Path


def add(*parts):
    result = {}
    for part in parts:
        for powers, value in part.items():
            result[powers] = result.get(powers, 0) + value
    return {key: value for key, value in result.items() if value}


def scale(q, p):
    return {powers: q * value for powers, value in p.items() if q * value}


def multiply(p, q):
    answer = {}
    for a, v in p.items():
        for b, w in q.items():
            e = tuple(x + y for x, y in zip(a, b, strict=True))
            answer[e] = answer.get(e, 0) + v * w
    return {key: value for key, value in answer.items() if value}


def laplace(p):
    terms = []
    for powers, v in p.items():
        for i, exponent in enumerate(powers):
            if exponent >= 2:
                e = list(powers)
                e[i] -= 2
                terms.append({tuple(e): v * exponent * (exponent - 1)})
    return add(*terms)


def odd_cone_matrix(n, a):
    cone = {(2, 0): a, (0, 2): 3 - a}
    columns = []
    for j in range(n + 1):
        g = {(j, n - j): Q(1)}
        power = {(0, 0): Q(1)}
        result = {}
        for i in range(1 + n // 2):
            term = scale(Q((-1) ** i, factorial(2 * i + 1)), multiply(g, power))
            result = add(result, term)
            g, power = laplace(g), multiply(power, cone)
        assert not g and all(sum(p) == n for p in result)
        columns.append([result.get((t, n - t), Q(0)) for t in range(n + 1)])
    return columns  # transpose, determinant unchanged


def determinant(rows):
    result = Q(1)
    for i, row in enumerate(rows):
        if not row[i]:
            j = next((j for j in range(i + 1, len(rows)) if rows[j][i]), None)
            if j is None:
                return Q(0)
            rows[i], rows[j] = rows[j], row
            result = -result
            row = rows[i]
        result *= row[i]
        for j in range(i + 1, len(rows)):
            factor = rows[j][i] / row[i]
            rows[j] = [x - factor * y for x, y in zip(rows[j], row, strict=True)]
    return result


def verify_determinants():
    formulas = {
        3: (2, lambda w: 4*w/9),
        4: (2, lambda w: -16*w/5),
        5: (6, lambda w: 64*w**2*(10+w)/225),
        6: (6, lambda w: 45056*w**2*(9*w-20)/70875),
    }
    for n, (degree, rhs) in formulas.items():
        bound = max(degree, (n + 1) * (n // 2))
        for j in range(bound + 1):
            a = Q(j - 4)
            assert determinant(odd_cone_matrix(n, a)) == rhs(a * (3 - a))
        print(f"D_{n} verified at {bound + 1} distinct points, degree <= {bound}")
    assert determinant(odd_cone_matrix(6, Q(5, 3))) == 0


def verify_waist():
    waist = {(2, 0, 1): Q(5, 3), (0, 2, 1): Q(4, 3),
             (0, 0, 3): -1, (0, 0, 1): -1}
    quartic = scale(Q(1, 16), {
        (4, 0, 0): 35, (2, 2, 0): -40, (2, 0, 2): -150,
        (0, 4, 0): -64, (0, 2, 2): 312, (0, 0, 4): -9})
    quadratic = scale(Q(1, 8), {(2, 0, 0): -21, (0, 2, 0): 48, (0, 0, 2): -9})
    second = multiply(waist, add(quartic, quadratic))
    for field, degree in [(waist, 3), (second, 7)]:
        assert not laplace(field)
        assert all(p[2] % 2 == 1 for p in field)
        assert max(map(sum, field)) == degree
        print(f"5:4 waist, degree {degree}, odd and harmonic, exact common factor")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Checks require assertions")
    print("source-sha256", sha256(Path(__file__).read_bytes()).hexdigest())
    verify_determinants()
    verify_waist()
    print("PASS")
