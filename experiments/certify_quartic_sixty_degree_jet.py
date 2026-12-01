#!/usr/bin/env python3
"""Exact chart and potential coefficients for the reflected quartic at T=1/3."""

from flint import fmpq, fmpq_poly

R = fmpq_poly([0, 1])
SLOPE = 2 * (R**3 - R)
MODULUS = 3 * SLOPE**2 - 1


def reduced(p):
    return fmpq_poly(p) % MODULUS


def inverse(p):
    divisor, left, _ = reduced(p).xgcd(MODULUS)
    assert divisor.degree() == 0 and divisor[0] != 0
    return reduced(left / divisor[0])


def product(left, right, order):
    return [
        reduced(sum(left[j] * right[n - j] for j in range(n + 1)))
        for n in range(order + 1)
    ]


def residual(chart):
    x, z = [], []
    real, imag = 1, 0
    for coefficient in chart:
        x.append(reduced(real * coefficient))
        z.append(reduced(imag * coefficient))
        real, imag = reduced(real - SLOPE * imag), reduced(imag + SLOPE * real)
    x[0] += R
    degree = len(chart) - 1
    h = [reduced(a + b) for a, b in zip(product(x, x, degree), product(z, z, degree))]
    h[0] -= 1
    defect = [reduced(a - 2 * b) for a, b in zip(product(h, h, degree), z)]
    defect[0] = reduced(defect[0] - (R**2 - 1)**2)
    return defect


def multiply2(a, b, degree):
    answer = {}
    for (j, k), left in a.items():
        for (l, m), right in b.items():
            if j + k + l + m <= degree:
                key = (j + l, k + m)
                answer[key] = reduced(answer.get(key, 0) + left * right)
    return answer


def potential(chart):
    # In the expansion in zeta and its conjugate, write Q_jk = C_jk*k^2 + D_jk.
    order = 4
    dpsi = {j: (j + 1) * chart[j + 1] for j in range(order + 1)}
    c = {(j, k): reduced(dpsi[j] * dpsi[k]) for j in dpsi for k in dpsi if j + k <= order}
    inv_r = inverse(R)
    x_over_r = {(j, 0): reduced(inv_r * chart[j] / 2) for j in range(1, order + 1)}
    x_over_r.update({(0, j): value for (j, _), value in tuple(x_over_r.items())})
    power = {(0, 0): fmpq_poly([1])}
    h = {}
    for j in range(order + 1):
        for key, value in power.items():
            h[key] = reduced(h.get(key, 0) + (-1)**j * (j + 1) * value * inv_r**2 / 4)
        power = multiply2(power, x_over_r, order)
    return c, multiply2(c, h, order)


def poly_interval(poly, lower, upper):
    lo = hi = fmpq(0)
    for c in reversed(poly.coeffs()):
        products = lo * lower, lo * upper, hi * lower, hi * upper
        lo, hi = min(products) + c, max(products) + c
    return lo, hi



def paired_degree_test(beta, c, d):
    """Eliminate k² if both quadratic degree roots are rational."""
    u0, u1 = d[0, 0], c[0, 0]
    v0, v1 = 2 * d[1, 0], 2 * c[1, 0]
    b0, b1 = 2 * d[2, 0], 2 * c[2, 0]
    d0, d1 = 2 * d[3, 1], 2 * c[3, 1]
    e0, e1 = 2 * d[4, 0], 2 * c[4, 0]
    lam = reduced(2 * SLOPE * beta)
    h0, h1 = reduced(d0 / 32 + e0 / 10), reduced(d1 / 32 + e1 / 10)
    assert h1 != 0
    # For S the rational sum of the two squared shifted degrees, k²=k0+k1*S.
    k0, k1 = reduced((-5 * lam - h0) * inverse(h1)), reduced(lam * inverse(h1))
    # In the polynomial expression for the product in terms of k².
    p0 = reduced(4 * lam + d0 / 8 + e0 / 10 + (8 * u0 * b0 + v0**2) / 256)
    p1 = reduced(d1 / 8 + e1 / 10 + (8 * (u0 * b1 + u1 * b0) + 2 * v0 * v1) / 256)
    p2 = reduced((8 * u1 * b1 + v1**2) / 256)
    inv_lam = inverse(lam)
    coefficients = (
        reduced((p0 + p1 * k0 + p2 * k0**2) * inv_lam),
        reduced((p1 * k1 + 2 * p2 * k0 * k1) * inv_lam),
        reduced(p2 * k1**2 * inv_lam),
    )
    assert all(poly[j] == 0 for poly in coefficients for j in (1, 3, 5))
    rows = {j: fmpq_poly([poly[j] for poly in coefficients]) for j in (0, 2, 4)}
    for power, row in rows.items():
        print(f"product coefficient at R^{power}: {row} (variable is S)")
    quartic_row = rows[4]
    assert quartic_row == fmpq_poly([
        fmpq(-95435067741949887861168, 2811527915234814939083),
        fmpq(8234840724396560, 1206836820556249),
        fmpq(91041828659616, 1206836820556249),
    ])
    assert quartic_row[2] > 0 and quartic_row[1] > 6 and quartic_row[0] > -35
    print("R^4 row strictly positive for S >= 6")
    gcd = rows[2].gcd(rows[4])
    assert gcd.degree() == 0
    print("gcd of the irrational coefficient rows =", gcd)

def main():
    assert reduced(SLOPE**2) == fmpq_poly([fmpq(1, 3)])
    chart = [0, 1, 0, 0, 0, 0, 0, 0]
    for j in range(2, 7):
        chart[j] = 1
        trial = residual(chart)[j]
        chart[j] = 0
        free = residual(chart)[j]
        chart[j] = reduced(-free * inverse(trial - free))
    defect = residual(chart)
    assert defect[:7] == [0] * 7
    chart[7] = 1
    assert residual(chart) == defect

    # Ray t(1+i/sqrt(3)) has length 2t/sqrt(3), and minus the
    # unit angular derivative of the linear term is 4/sqrt(3).
    assert defect[7] == 1560 * R**5 - 1323 * R**3 + 177 * R
    beta = reduced(defect[7] * fmpq(81, 512))
    lo, hi = fmpq(11, 10), fmpq(6, 5)
    assert MODULUS(lo) < 0 < MODULUS(hi)
    # MODULUS is increasing for R>1.
    for _ in range(32):
        md = (lo + hi) / 2
        if MODULUS(md) < 0:
            lo = md
        else:
            hi = md
    beta_lo, beta_hi = poly_interval(beta, lo, hi)
    assert 173 < beta_lo < beta_hi < 175
    print("R lies in", lo, hi)
    for j in range(2, 7):
        print(f"a{j} =", chart[j], tuple(float(v) for v in poly_interval(chart[j], lo, hi)))
    print("F7 =", defect[7])
    print("beta =", beta, tuple(float(v) for v in poly_interval(beta, lo, hi)))
    c, d = potential(chart)
    for n in range(5):
        for j in range((n + 1) // 2, n + 1):
            m = n - j
            f = 1 if j == m else 2
            C, D = f * c.get((j, m), 0), f * d.get((j, m), 0)
            print((n, j - m), "k^2 * (", C, ") + (", D, ")")
    paired_degree_test(beta, c, d)


if __name__ == "__main__":
    main()
