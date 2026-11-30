"""Verify the spherical complex normal trace for 1/4 <= ka <= 20."""

from functools import lru_cache

from certify_upstream_sphere import hankel_coefficients
from flint import acb, arb, ctx
from flint import fmpq as Q

ctx.prec = 100
N = 53
B = 20
I = acb(0, 1)
rows = hankel_coefficients(N)


def tail_bound(last_degree, max_frequency):
    """Bound the series past the last retained mode by a geometric series."""
    degree = last_degree + 1
    first = Q((2 * degree + 1) * max_frequency**degree)
    for odd_factor in range(1, 2 * degree, 2):
        first /= odd_factor
    ratio = Q(max_frequency * (2 * degree + 3), (2 * degree + 1) ** 2)
    return arb(first / (1 - ratio))


tail = tail_bound(N, B)


@lru_cache(maxsize=8192)
def frequency(lo, hi):
    """Enclose midpoint coefficients and bound the Hessian across this frequency cell."""
    mid, rad = arb((lo + hi) / 2), arb((hi - lo) / 2)
    left = arb(lo)
    powers = [acb(1)]
    for _ in range(N):
        powers.append(powers[-1] * (I / mid))
    values, derivatives = [], []
    hbb, hbt, htt = arb(0), arb(0), arb(0)
    for l, row in enumerate(rows):
        terms = [x * a for x, a in zip(powers, row)]
        hankel = sum(terms)
        coefficient = (2 * l + 1) * (-1) ** l / hankel
        log_derivative = -sum(j * a for j, a in enumerate(terms)) / (mid * hankel)
        values.append(coefficient)
        derivatives.append(-coefficient * log_derivative)
        M = 1 + l / left
        upper = abs(coefficient) * (M * rad).exp()
        hbb += upper * (2 * M * M + 2 * M + l * (l + 1) / left**2)
        hbt += upper * M * l
        htt += upper * l * l
    return values, derivatives, hbb, hbt, htt


@lru_cache(maxsize=8192)
def angular(lo, hi):
    """Evaluate the Legendre polynomials and angular derivatives at the midpoint."""
    mid = arb((lo + hi) / 2)
    co, si = mid.cos(), mid.sin()
    p, dp = [arb(1), co], [arb(0), -si]
    for l in range(1, N):
        p.append(((2 * l + 1) * co * p[l] - l * p[l - 1]) / (l + 1))
        dp.append(((2 * l + 1) * (co * dp[l] - si * p[l]) - l * dp[l - 1]) / (l + 1))
    return p, dp


def dot(u, v):
    return sum(a * b for a, b in zip(u, v))


def bound(bl, br, tl, tr):
    """Return a Taylor lower bound and the dimension whose error is larger."""
    c, dc, hbb, hbt, htt = frequency(bl, br)
    p, dp = angular(tl, tr)
    db, dt = arb((br - bl) / 2), arb((tr - tl) / 2)
    eb = db * abs(dot(dc, p)) + db**2 * hbb / 2
    et = dt * abs(dot(c, dp)) + dt**2 * htt / 2
    lower = (abs(dot(c, p)) - eb - et - db * dt * hbt - tail).lower()
    return lower, eb > et


def certify(lo, hi):
    pending = [(Q(lo), Q(hi), Q(0), Q(22, 7), 0)]
    count = 0
    while pending:
        bl, br, tl, tr, depth = pending.pop()
        lower, split_frequency = bound(bl, br, tl, tr)
        if lower > 0:
            count += 1
            continue
        if depth >= 32:
            raise RuntimeError((bl, br, tl, tr))
        if split_frequency:
            mid = (bl + br) / 2
            pending.extend([(bl, mid, tl, tr, depth + 1), (mid, br, tl, tr, depth + 1)])
        else:
            mid = (tl + tr) / 2
            pending.extend([(bl, br, tl, mid, depth + 1), (bl, br, mid, tr, depth + 1)])
    print(lo, hi, count)
    return count


def main():
    total = certify(Q(1, 4), 1)
    total += sum(certify(p, p + 1) for p in range(1, B))
    print("Certified boxes:", total)


if __name__ == "__main__":
    main()
