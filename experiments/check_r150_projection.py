"""Independent exact-integer check of the latitude triples in round 150.

Use explicit Hankel and Legendre sums instead of either three-term recurrence.
Coefficients are stored in increasing powers of z. No floating point is used.
Run via experiments/run_remote.py on orbenchtest.
"""

from fractions import Fraction
from math import comb, factorial, prod


N = 19
ONE = ([1], [0])


def add(a, b, sign=1):
    c = a + [0] * max(0, len(b) - len(a))
    for j, v in enumerate(b):
        c[j] += sign * v
    return c


def multiply(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for j, u in enumerate(a):
        if u:
            for l, v in enumerate(b):
                c[j + l] += u * v
    return c


def gaussian_product(a, b):
    (u, v), (r, s) = a, b
    return (add(multiply(u, r), multiply(v, s), -1),
            add(multiply(u, s), multiply(v, r)))


def linear_power(a, c, degree):
    return [comb(degree, j) * a**(degree-j) * c**j for j in range(degree+1)]


def hankel(a, c, degree):
    # D_l = sum_m i^m (l+m)!/(2^m m!(l-m)!) p^(l-m) t^m.
    parts = [[0] * (degree + 1) for _ in range(2)]
    for m in range(degree + 1):
        factor, rem = divmod(factorial(degree+m),
                             2**m * factorial(m) * factorial(degree-m))
        assert rem == 0
        term = multiply(linear_power(a, c, degree-m), linear_power(100, 100, m))
        for j, v in enumerate(term):
            parts[m % 2][j] += (-1)**(m // 2) * factor * v
    return parts


def legendre(x, l):
    return sum(comb(l, j)**2 * (x-100)**(l-j) * (x+100)**j for j in range(l+1))


def check(a, c, points, expected):
    den = ONE
    rows = [ONE] * len(points)
    for l in range(1, N+1):
        d = hankel(a, c, l)
        extra = [multiply(f, linear_power(a, c, l)) for f in den]
        den = gaussian_product(den, d)
        for j, x in enumerate(points):
            scale = (2*l+1) * legendre(x, l)
            w = gaussian_product(rows[j], d)
            rows[j] = tuple([200*u + scale*v for u, v in zip(f, g, strict=True)]
                            for f, g in zip(w, extra, strict=True))
    u, v = den
    norm = [200**(2*N)*t for t in add(multiply(u, u), multiply(v, v))]
    assert len(norm) == 381 and min(norm) > 0
    bounds = []
    for base in range(0, len(points) - 2, 2):
        for i, j in [(base, base+1), (base+1, base+2), (base+2, base)]:
            u, v = rows[i]
            r, s = rows[j]
            det = add(multiply(u, s), multiply(v, r), -1)
            assert len(det) == len(norm)
            bounds.append(min(10**6*t // h for t, h in zip(det, norm)))
    assert min(bounds) == expected > 2000
    print(a, c, "triplet determinants", len(bounds), "minimum x 10^6", min(bounds))


if __name__ == "__main__":
    assert __debug__
    first = Fraction(41, prod(range(1, 40, 2))) * Fraction(63, 10)**20
    assert Fraction(43, 41**2) * Fraction(63, 10) < Fraction(1, 5)
    tail = first * Fraction(5, 4)
    assert tail < Fraction(2, 10**6)
    assert tail * (2*(N+1)**2 + tail) < Fraction(2, 1000)
    check(449, 577, [100, 60, 20, -10, -40, -68, -88], 240824)
    check(576, 629, [100, 70, 43, 16, -8, -31, -52, -70, -84, -96, -100], 82941)
    print("PASS: explicit coefficients, degree 380, exact tail and determinant errors")

