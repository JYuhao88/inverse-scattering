"""Bound the even axisymmetric shell eigenvalue count by rational bracketing.

Every input decimal is exact and each of the ten fitted parameters has its own
allowed radius 1e-5. The comparison energy lower bounds use only rational
operations, a rational lower bound for pi, and the stated Neumann cuts.
"""

import json
from fractions import Fraction as F
from math import ceil, comb, floor, isqrt
from pathlib import Path

TOL = F(1, 100000)
PI_LO = F("3.14159265358979")
TARGET = F("1.050271")
BOUND_SUBDIVISIONS = 16
DISPLAY_SCALE = 10**6

# P_0, ..., P_8 in increasing powers of x = mu².
EVEN_LEGENDRE = (
    (F(1),),
    tuple(F(a, 2) for a in (-1, 3)),
    tuple(F(a, 8) for a in (3, -30, 35)),
    tuple(F(a, 16) for a in (-5, 105, -315, 231)),
    tuple(F(a, 128) for a in (35, -1260, 6930, -12012, 6435)),
)

# Right endpoint, fraction of radial energy assigned to the local gap,
# and allowed low comparison eigenvalues. The left endpoint starts at zero.
PARTITION = (
    (F(".365"), F(1), 0),
    (F(".63"), F(".905"), 1),
    (F(".82"), F(".88"), 1),
    (F(".945"), F(".915"), 1),
    (F(1), F(".9025"), 1),
)


def arctan_partial(x, terms):
    return sum((-1) ** j * x ** (2 * j + 1) / (2 * j + 1) for j in range(terms))


def radial_polynomial(legendre):
    return tuple(
        sum(a * p[j] for a, p in zip(legendre, EVEN_LEGENDRE) if j < len(p))
        for j in range(len(EVEN_LEGENDRE))
    )


def bernstein_controls(poly, left, right):
    degree = len(poly) - 1
    scaled = [
        (right - left) ** i
        * sum(poly[j] * comb(j, i) * left ** (j - i) for j in range(i, degree + 1))
        for i in range(degree + 1)
    ]
    return [
        sum(scaled[i] * F(comb(j, i), comb(degree, i)) for i in range(j + 1))
        for j in range(degree + 1)
    ]


def polynomial_bounds(poly, lo, hi):
    """Exact Bernstein enclosures in x=mu² on auxiliary subintervals."""
    left, right = lo**2, hi**2
    step = (right - left) / BOUND_SUBDIVISIONS
    controls = [
        value
        for j in range(BOUND_SUBDIVISIONS)
        for value in bernstein_controls(poly, left + j * step, left + (j + 1) * step)
    ]
    return min(controls), max(controls)


def lower_cutoff_squared(lo, hi, a, b, h, eta, allowed):
    """Lower bound for the (allowed+1)-st separated comparison eigenvalue."""
    if not (
        0 <= lo < hi <= 1
        and 0 < a < b
        and 0 < h
        and 0 <= eta <= 1
        and allowed >= 0
        and (eta < 1 or allowed == 0)
    ):
        raise ValueError("invalid comparison cell")
    length = hi - lo

    def angular(j):
        unweighted = (1 - hi**2) * (j * PI_LO / length) ** 2
        legendre = (1 + lo) * j * (j + 1) / length
        return max(unweighted, legendre) / b**2

    def radial(n):
        return (1 - eta) * (n * PI_LO / (b - a)) ** 2 + eta * (PI_LO / h) ** 2

    # Monotonicity in each index makes the square of these indices exhaustive
    # for this order statistic. If eta=1 and allowed=0 only the floor is used.
    return sorted(
        radial(n) + angular(j)
        for n in range(1, allowed + 2)
        for j in range(allowed + 1)
    )[allowed]


def floor_decimal(x):
    return F(floor(x * DISPLAY_SCALE), DISPLAY_SCALE)


def ceil_decimal(x):
    return F(ceil(x * DISPLAY_SCALE), DISPLAY_SCALE)


def floor_sqrt_decimal(x):
    squared = x * DISPLAY_SCALE**2
    return F(isqrt(squared.numerator // squared.denominator), DISPLAY_SCALE)


def decimal_display(x):
    scaled = x * DISPLAY_SCALE
    if scaled.denominator != 1 or scaled < 0:
        raise ValueError("expected a nonnegative six-place decimal")
    integer, tail = divmod(scaled.numerator, DISPLAY_SCALE)
    return f"{integer}.{tail:06d}"


def self_check():
    # Machin's identity and alternating bounds for arctan give the chosen
    # positive rational lower bound for pi.
    machin_lower = 16 * arctan_partial(F(1, 5), 12) - 4 * arctan_partial(F(1, 239), 7)
    if not 0 < PI_LO < machin_lower:
        raise ArithmeticError("invalid rational lower bound for pi")
    if bernstein_controls((F(0), F(0), F(1)), F(1, 2), F(1)) != [
        F(1, 4),
        F(1, 2),
        F(1),
    ]:
        raise ArithmeticError("invalid conversion from powers to Bernstein controls")
    if lower_cutoff_squared(F(0), F(1), F(1), F(2), F(1), F(1), 0) != PI_LO**2:
        raise ArithmeticError("invalid pure-gap comparison")
    if lower_cutoff_squared(F(0), F(1), F(1), F(2), F(1), F(0), 1) != PI_LO**2 + F(
        1, 2
    ):
        raise ArithmeticError("invalid first nonconstant angular level")


def main():
    self_check()
    path = Path(__file__).with_name("baseline") / "refined_pair.json"
    params = json.loads(path.read_text(), parse_float=F, parse_int=F)["p"]
    if len(params) != 10:
        raise ValueError("expected five inner and five gap coefficients")
    inner, gap = params[:5], params[5:]
    outer = [a + b for a, b in zip(inner, gap)]
    inner, gap, outer = map(radial_polynomial, (inner, gap, outer))
    if polynomial_bounds(gap, F(0), F(1))[0] <= 5 * TOL:
        raise ArithmeticError("strict nesting was not certified")

    left, count = F(0), 0
    cutoffs = []
    for right, eta, allowed in PARTITION:
        a = floor_decimal(polynomial_bounds(inner, left, right)[0] - 5 * TOL)
        b = ceil_decimal(polynomial_bounds(outer, left, right)[1] + 10 * TOL)
        h = ceil_decimal(polynomial_bounds(gap, left, right)[1] + 5 * TOL)
        cutoff = lower_cutoff_squared(left, right, a, b, h, eta, allowed)
        if not cutoff > TARGET**2:
            raise ArithmeticError(f"local count failed on [{left}, {right}]")
        print(
            f"mu=[{left}, {right}] a={decimal_display(a)} b={decimal_display(b)}"
            f" h={decimal_display(h)} eta={eta} count<={allowed}"
            f" cutoff>={decimal_display(floor_sqrt_decimal(cutoff))}"
        )
        cutoffs.append(cutoff)
        count += allowed
        left = right
    if left != 1 or count > 4:
        raise ArithmeticError("partition does not establish the requested upper count")
    print(f"certified: N_even(k²) <= {count} for 0 < k <= {decimal_display(TARGET)}")
    print(
        f"lower bound on sqrt(lambda_even[5]): {decimal_display(floor_sqrt_decimal(min(cutoffs)))}"
    )


if __name__ == "__main__":
    main()
