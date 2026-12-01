"""Certify a physical sphere point where unit modulus passes but curvature fails."""

from math import factorial

from flint import acb, arb, ctx, fmpq


ctx.prec = 256
A = 20
LAST = 120
I = acb(0, 1)
LEFT = fmpq(63, 2)
RIGHT = fmpq(158, 5)


def build_series():
    """Collect the finite series in the real variable 1/r."""
    b = arb(A)
    amplitude = [acb(0) for _ in range(LAST + 1)]
    angular = [acb(0) for _ in range(LAST + 1)]
    for ell in range(LAST + 1):
        coefficients = [
            factorial(ell + j) // (2**j * factorial(j) * factorial(ell - j)) * I**j
            for j in range(ell + 1)
        ]
        q_b = evaluate(coefficients, 1 / b)
        spherical_j = (arb.pi() / (2 * b)).sqrt() * b.bessel_j(arb(ell) + arb(1) / 2)
        scale = -(2 * ell + 1) * I**ell * spherical_j * b * acb(0, -b).exp() / q_b
        for j, coeff in enumerate(coefficients):
            term = scale * coeff
            amplitude[j] += term
            angular[j] += ell * (ell + 1) * term
    derivative = [-j * coeff for j, coeff in enumerate(amplitude)]
    return amplitude, derivative, angular


def evaluate(coefficients, inverse):
    result = acb(0)
    for coefficient in reversed(coefficients):
        result = result * inverse + coefficient
    return result


def finite_series(series, radius):
    """Enclose F, F' and F''+2iF' at mu=1 and k=1."""
    amplitude, derivative, angular = series
    inverse = 1 / radius
    return (
        evaluate(amplitude, inverse),
        inverse * evaluate(derivative, inverse),
        inverse**2 * evaluate(angular, inverse),
    )


def shared_tail():
    """Majorize each omitted sum, uniformly for real radii r >= A."""
    ell = LAST + 1
    odd_double_factorial = 1
    for value in range(1, 2 * ell + 2, 2):
        odd_double_factorial *= value
    # The same (ell+1)^2 multiplier bounds 1, ell/r and ell(ell+1)/r^2.
    first = (
        A
        * (arb(A) + arb(A**2) / 6).exp()
        * (2 * ell + 1)
        * (ell + 1) ** 2
        * arb(A**ell)
        / odd_double_factorial
    )
    # For ell >= LAST+1 the ratio simplifies to
    # A(ell+2)^2 / ((2ell+1)(ell+1)^2), decreasing in ell.
    assert fmpq(A * (ell + 2) ** 2, (2 * ell + 1) * (ell + 1) ** 2) < fmpq(1, 2)
    return 2 * first


def main():
    series = build_series()
    tail = shared_tail()
    left_total = abs(finite_series(series, arb(LEFT))[0])
    right_total = abs(finite_series(series, arb(RIGHT))[0])
    assert left_total - tail > arb(LEFT)
    assert right_total + tail < arb(RIGHT)
    print(f"Forward |u^s| above one at {LEFT}, below one at {RIGHT}")
    print(f"Endpoint amplitudes: {left_total / arb(LEFT)}, {right_total / arb(RIGHT)}")
    print(f"Shared absolute tail bound: {tail}")

    # Wide intervals suffer harmless dependency error from Hankel polynomials.
    # A mesh gives a certified uniform estimate, not just sampled point values.
    derivative_max = arb(0)
    angular_max = arb(0)
    subdivisions = 1000
    step = (RIGHT - LEFT) / subdivisions
    for index in range(subdivisions):
        center = LEFT + (fmpq(index) + fmpq(1, 2)) * step
        radius = arb(arb(center), arb(step / 2))
        _, derivative, angular = finite_series(series, radius)
        db = (abs(derivative) + tail).upper()
        cb = (abs(angular) + tail).upper()
        derivative_max = max(derivative_max, db)
        angular_max = max(angular_max, cb)
    print(f"Uniform bounds on [{LEFT}, {RIGHT}]: |F'| <= {derivative_max}, |C| <= {angular_max}")
    assert derivative_max < arb(fmpq(1, 2))
    assert angular_max < arb(fmpq(4, 5))


if __name__ == "__main__":
    main()
