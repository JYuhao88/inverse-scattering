"""Check the unit-ball axial derivative for the large-c quartic test."""

from math import prod

from flint import acb, arb, ctx, fmpq


def main():
    ctx.prec = 192
    k = 6
    last = 42
    i = acb(0, 1)
    h0 = -i * (i * k).exp() / k
    hankel = [h0, (1 / acb(k) - i) * h0]
    for ell in range(1, last):
        hankel.append(fmpq(2 * ell + 1, k) * hankel[-1] - hankel[-2])
    first = last + 1
    first_majorant = fmpq((2 * first + 1) * k**first, prod(range(1, 2 * first, 2)))
    assert 2 * k * (2 * first + 3) < (2 * first + 1) ** 2
    tail = arb(2 * first_majorant)
    assert tail < arb(fmpq(1, 10**23))
    for sigma in (1, -1):
        partial = -i / k * sum(
            (2 * ell + 1) * (i * sigma) ** (ell % 4) / value
            for ell, value in enumerate(hankel)
        )
        modulus_lower = abs(partial) - tail
        assert modulus_lower > arb(fmpq(1, 2))
        print(f"incidence {sigma:+d}: derivative partial sum {partial}")
        print(f"  omitted modulus <= {tail}, derivative modulus > {modulus_lower.lower()}")
    print("Both exact derivative moduli exceed 1/2.")


if __name__ == "__main__":
    main()
