"""Reproduce the numerical inequalities in round-twelve-double.md.

Only integers and fractions enter the checks. This does not verify the PDE,
geometric, or spectral reductions, nor does it replace the tail argument
that its geometric majorant is decreasing with the degree.
"""

from fractions import Fraction as Q
from math import comb, factorial


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def taylor_bounds(x, degree):
    sine = sum((-1)**(j // 2) * x**j / factorial(j) for j in range(1, degree + 1, 2))
    cosine = sum((-1)**(j // 2) * x**j / factorial(j) for j in range(0, degree + 1, 2))
    error = x**(degree + 1) / factorial(degree + 1)
    return (sine - error, sine + error), (cosine - error, cosine + error)


def radial_bounds(a, lower, upper):
    # Check the four corners of the rational sine/cosine rectangle.
    # j_l and y_l are affine in these two inputs, and all denominators
    # in the resulting ratio bounds are checked to have a fixed sign.
    sine_box = Q(".97384763087"), Q(".97384763089")
    cosine_box = Q("-.22720209470"), Q("-.22720209468")
    for box, rigorous in zip((sine_box, cosine_box), taylor_bounds(a, 22)):
        check(box[0] < rigorous[0] <= rigorous[1] < box[1], "trigonometric enclosure at a")
    for sine in sine_box:
        for cosine in cosine_box:
            j0, y0 = sine/a, -cosine/a
            j = [j0, (j0-cosine)/a]
            y = [y0, (y0-sine)/a]
            for degree in range(1, 5):
                j.append((2*degree+1)*j[-1]/a-j[-2])
                y.append((2*degree+1)*y[-1]/a-y[-2])
            check(y[0] > 0 and y[1] < 0 and y[2] < 0, "Neumann signs")
            check(0 < y[1]/y[2] < 1/a, "Neumann ratio")
            check(-y[5] > 1000*j[5], "M5")
            for degree in range(6):
                denominator = 2*j[degree]-y[degree]
                check(j[degree] > 0 and denominator > 0, f"signs at degree {degree}")
                coefficient = (2*degree+1)*j[degree]/denominator
                check(lower[degree] < coefficient < upper[degree], f"c at degree {degree}")


def squared_hankel(degree, radius):
    return sum(
        comb(2*j, j) * factorial(degree+j)
        / (factorial(degree-j)*(2*radius)**(2*j))
        for j in range(degree+1)
    )


def main():
    a, b = Q(9, 5), Q(112, 25)
    lower = [Q(".566"), Q(".966"), 0, 0, 0, 0]
    c = list(map(Q, [".567", ".967", ".681", ".151", ".0122", ".00054"]))
    v = list(map(Q, ["1", "1.05", "1.172", "1.44", "2.10", "4.20"]))
    root = list(map(Q, ["1", "1.025", "1.083", "1.2", "1.45"]))
    half_sqrt5 = Q("1.12")
    radial_bounds(a, lower, c)
    check(a*a < 4 and a*a < 6, "base ratios for recurrences")
    for degree in range(6):
        check(squared_hankel(degree, b) <= v[degree], f"V at degree {degree}")
        if degree < 5:
            check(root[degree]**2 >= v[degree], f"root bound at degree {degree}")
    check(4*half_sqrt5**2 >= 5, "square root of five")
    print("PASS  Taylor bounds, radial coefficients and Hankel majorants")

    n = 5
    ratio = Q(2*n+3, 2*n+1)*Q("1.002")*a**2*(1+(2*n+1)/b)**2/(2*n*(2*n+1))
    check(2*n*(2*n+1) > a*a, "M growth")
    check(ratio < Q(1, 2) and ratio*Q(n+2, n) < Q(".7"), "tail ratios")
    tail, derivative_tail = Q(".0046"), Q(".114")
    check(2*c[5]*v[5] < tail, "value tail")
    check(15*c[5]*v[5]/Q(".3") < derivative_tail, "derivative tail")
    m = [degree*(degree+1)//2 for degree in range(5)]
    d0 = sum(c[:5]) + tail
    e = sum(c[i]*v[i] for i in range(5)) + tail
    ell = sum(m[i]*c[i]*v[i] for i in range(5)) + derivative_tail
    derivative = half_sqrt5*(sum(m[i]*c[i]*root[i] for i in range(5)) + derivative_tail)
    check(d0 < Q("2.39") and 5*d0/4 < 3, "centered energy")
    check(e < Q("2.63") and ell < Q("5.1") and derivative < Q("5.2"), "evaluation norms")
    print("PASS  geometric tails and all four weighted sums in (2)")

    eps, slope, threshold = Q(".05"), Q("5.2"), Q(".96")
    value_max, angular_loss = Q("2.81"), Q(".09")
    check(3*Q("2.63") < value_max**2, "value bound in (3)")
    check(2*angular_loss*Q("5.1")*value_max < Q("2.63"), "tangent to square root")
    check(3*Q("5.1") < (4-eps)**2, "angular derivative budget")
    check(0 < 4/(b*b-slope) < Q(".27"), "angular aperture")
    check(threshold**2 + Q(".27")**2 < 1, "pole dichotomy")

    # mu < -0.96. The codomain subtraction is squared only after
    # verifying that its desired upper bound is positive.
    pair = Q(".401")
    check(c[1]-lower[0] <= pair and c[0]-threshold*lower[1] <= pair, "reverse cancellation")
    remaining = sum(c[i]*root[i] for i in (2, 3, 4)) + tail
    allowance = Q("1.57")/half_sqrt5 - remaining
    check(allowance > 0 and pair**2 + (c[1]/b)**2 < allowance**2, "reverse center")
    check(Q("1.57") + value_max + eps < b, "reverse margin")
    print("PASS  reverse hemisphere and combined jet budget")

    # mu > 0.96. Positive P_l on this interval for l=0,1,2,3
    # follows from the explicit degree-two and degree-three polynomials.
    check(3*threshold**2 > 1 and 5*threshold**2 > 3, "Legendre signs")
    real, imag = Q(".8"), Q(".6")
    check(real*real + imag*imag == 1, "unit projection")
    alpha, beta = (-real+2*imag)/2, (2*real+imag)/2
    check(alpha == Q(".2") and beta == Q("1.1"), "center signs")
    low = [alpha-beta/b,
           alpha*(1-3/b**2)-3*beta/b,
           alpha*(1-15/b**2)-6*beta/b]
    check(max(low) < 0, "negative projected coefficient bounds")
    center = alpha*lower[0] + sum(c[i+1]*low[i] for i in range(3))
    center -= half_sqrt5*(c[4]*root[4]+tail)
    check(center > Q("-.56"), "forward center")
    delta = Q(".17")
    check(16*b/((1+threshold)*(b*b-slope)**2) < delta, "phase deviation")
    check((imag+real*delta/2)/(1+threshold) < Q(".35"), "phase cost")
    check(angular_loss*(b*b-slope)**2/2 >= Q(".35")*b*b, "derivative compensation")
    check(real*b-Q(".56")-value_max-angular_loss*eps**2 > eps, "forward margin")
    print("PASS  forward projection, phase cost and derivative compensation")

    sine, cosine = taylor_bounds(b, 26)
    check(sine[0]-b*cosine[1] > Q(".04"), "first zero of j_1")
    print("PASS  sin(b)-b cos(b) > 1/25")
    print("PASS  all rational checks for kR <= 9/5")


if __name__ == "__main__":
    main()
