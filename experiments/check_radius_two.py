"""Rational arithmetic for the one-obstacle radius-two curvature estimate.

Checks all rounded constants and tail majorants in round-twelve-double.md,
Section 6. The PDE, geometry and min-max proof are not implemented here.
Run as a standalone script with the Python standard library.
"""

from fractions import Fraction as Rat
from math import comb, factorial


def require(test, what):
    if not test:
        raise ArithmeticError(what)


def taylor_boxes(x):
    n = 27
    error = x**(n + 1) / factorial(n + 1)
    sine = sum((-1)**(i // 2) * x**i / factorial(i) for i in range(1, n + 1, 2))
    cosine = sum((-1)**(i // 2) * x**i / factorial(i) for i in range(0, n + 1, 2))
    return (sine - error, sine + error), (cosine - error, cosine + error)


def check_coefficients(a, c):
    sine_box, cosine_box = taylor_boxes(a)
    # Every required linear inequality in j and y is affine in sin and
    # cos. Test the corners of the rectangle after clearing denominators.
    for sine in sine_box:
        for cosine in cosine_box:
            j0, y0 = sine/a, -cosine/a
            j = [j0, (j0-cosine)/a]
            y = [y0, (y0-sine)/a]
            for n in range(1, len(c)-1):
                j.append((2*n+1)*j[n]/a-j[n-1])
                y.append((2*n+1)*y[n]/a-y[n-1])
            require(y0 > 0 and y[1] < 0 and y[2] < 0, "Neumann signs")
            require(0 < y[1]/y[2] < Rat(1, 2), "ratio base")
            require(a*a < 6 and 5/a-1 > 1, "recurrence near a")
            require(-y[6] > 1000*j[6], "M6")
            for n, bound in enumerate(c):
                require(j[n] > 0 and j[n]-y[n] > 0, f"signs at degree {n}")
                require((2*n+1)*j[n] < bound*(j[n]-y[n]), f"c[{n}]")


def m(n):
    return n*(n+1)//2


def polynomial_coeff(n, j):
    return Rat(comb(2*j, j)*factorial(n+j), factorial(n-j)*4**j)


def check_radial_polynomials(v, w):
    # At r = sqrt(20), V = |T|^2, W = r^4 |T'|^2.
    # Also compute each squared norm independently from the finite
    # outgoing polynomial in powers of i/r (by even and odd terms).
    for n, bound in enumerate(v):
        value = sum(polynomial_coeff(n, j)/20**j for j in range(n+1))
        slope = sum(2*m(n)*j*polynomial_coeff(n, j)/((j+1)*20**(j-1))
                    for j in range(1, n+1))
        require(value <= bound, f"V[{n}]")
        require(slope <= 40*m(n)*value, f"derivative tail bound[{n}]")
        if n < len(w):
            require(slope <= w[n], f"derivative[{n}]")
        t = [Rat(factorial(n+j), factorial(n-j)*factorial(j)*2**j)
             for j in range(n+1)]
        re = sum(t[j]*Rat(-1, 20)**(j//2) for j in range(0, n+1, 2))
        im = sum(t[j]*Rat(-1, 20)**(j//2) for j in range(1, n+1, 2))
        dre = sum(-j*t[j]*Rat(-1, 20)**(j//2) for j in range(0, n+1, 2))
        dim = sum(-j*t[j]*Rat(-1, 20)**(j//2) for j in range(1, n+1, 2))
        require(value == re*re + im*im*Rat(1, 20), f"direct polynomial[{n}]")
        require(slope == 20*dre*dre + dim*dim, f"direct derivative[{n}]")


def main():
    a, b = Rat(2), Rat(112, 25)
    c = list(map(Rat, ["1.845", "1.663", "1.065", ".276", ".0284",
                       ".00157", ".000056", ".0000015"]))
    v = list(map(Rat, ["1", "1.05", "1.173", "1.441", "2.104", "4.225", "14", "81"]))
    w = list(map(Rat, ["0", "1", "10.8", "59.1", "272", "1333"]))
    check_coefficients(a, c)
    check_radial_polynomials(v, w)
    print("PASS  c, V and r^4 |T'|^2, including a separate polynomial check")

    # The ratio majorant decreases as shown by the factorization in the proof.
    n = 6
    low = Rat("4.47")
    require(low**2 < 20 < b**2, "evaluation radius")
    ratio = (Rat(2*n+3, 2*n+1)*Rat("1.001")*4
             * (1+(2*n+1)/low)**2/(2*n*(2*n+1)))
    factor = Rat(n+2, n)
    require(2*n*(2*n+1) > 4, "M growth")
    require(ratio < Rat(".46"), "geometric ratio of cV")
    require(Rat(".46")*factor < Rat(".62"), "geometric ratio of mcV")
    require(Rat(".46")*factor**2 < Rat(".82"), "geometric ratio of m^2cV")
    print("PASS  tail ratios at first degree n=6")

    d_sum = sum(c[:7]) + c[7]*v[7]/(1-Rat(".46"))
    q_sum = sum(c[i]*m(i)**2*v[i] for i in range(7))
    q_sum += m(7)**2*c[7]*v[7]/(1-Rat(".82"))
    p_sum = sum(c[i]*w[i] for i in range(6))
    p_sum += 40*m(6)*c[6]*v[6] + 40*m(7)*c[7]*v[7]/(1-Rat(".62"))
    d, q, p = Rat("4.89"), Rat(37), Rat("40.5")
    require(d_sum < d and q_sum < q and p_sum < p, "sums D, Q, P")
    print(f"PASS  rational upper bounds D={d_sum}, Q={q_sum}, P={p_sum}")
    require(2*d*q < b**4-b*b, "curvature constant term")
    require(2*d*p < b**4, "curvature quadratic term")
    sine, cosine = taylor_boxes(b)
    require(sine[0]-b*cosine[1] > Rat(".04"), "j1 sign at b")
    print("PASS  both curvature coefficients and the second eigenvalue sign")
    print("PASS  rational checks for one-obstacle kR <= 2")


if __name__ == "__main__":
    main()
