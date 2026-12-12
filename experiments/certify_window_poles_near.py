"""Near-axis scalar flux exclusion for a resonant unit spherical window.

All inequalities below use Arb enclosures. See round-thirteen-poles.md.
"""
from math import factorial
from flint import acb, arb, ctx, fmpq

ctx.prec = 160
K = arb.pi()
I = acb(0, 1)
N = 60
L = 36
END = fmpq(3, 20)
R = arb(2)/5


def radial_coeff(l):
    # At u=r-1, r times the regular Dirichlet radial solution,
    # normalized to derivative 1, satisfies (1+u)^2 w''=(l(l+1)-k^2(1+u)^2) w.
    v = [arb(0), arb(1)]
    for n in range(N):
        rhs = (l*(l+1) - K*K - n*(n-1)) * v[n] - 2*n*(n+1)*v[n+1]
        if n >= 1:
            rhs -= 2*K*K*v[n-1]
        if n >= 2:
            rhs -= K*K*v[n-2]
        v.append(rhs/((n+1)*(n+2)))
    assert v[2] == 0
    return v[3:]


def hankel(l):
    # e^(i*pi) = -1
    return -(-I)**(l+1) * sum(
        (I/K)**p * (factorial(l+p)//(2**p * factorial(p)*factorial(l-p)))
        for p in range(l+1))/K


def series():
    # The series for U and V are truncated after degree N-2.
    q = [acb(0), acb(0)]
    u = [[acb(0) for _ in range(N-1)] for side in range(2)]
    v = [arb(0) for _ in range(N-1)]
    t = arb(0)
    for l in range(L+1):
        h = hankel(l)
        a = (2*l+1)*(-I)*I**l/(K*h)
        b = (2*l+1)/(4*K*K*abs(h)**2)
        g = radial_coeff(l)
        for side in range(2):
            z = a * (-1)**(l*side)
            q[side] += z
            u[side] = [c + z*x for c, x in zip(u[side],g)]
        t += b
        v = [c + b*x for c,x in zip(v,g)]
    return q,u,t,v


def at(poly, x):
    p = poly[-1]
    for item in reversed(poly[:-1]):
        p = item + x*p
    return p


def bounds():
    # Uniform on |u|<=R. radial w(u)/u bounded by exp((l+5)*R/(1-R)).
    a = arb(1)
    bsum = arb(0)
    for l in range(L+1):
        if l > 0:
            a *= K/(2*l-1)
        bsum += (2*l+1)*(a+a*a)*((l+5)*R/(1-R)).exp()
    m = L+1
    a *= K/(2*m-1)
    assert a < 1 and K/(2*m+1)*(2*m+3)/(2*m+1)*(R/(1-R)).exp() < arb(1)/2
    tail = 2*(2*m+1)*a*((m+5)*R/(1-R)).exp()
    x = arb(END)/R
    err = (bsum*x**(N-1)+tail)/(R**2*(1-x))
    print("q,T error", tail, "polynomial error", err)
    return arb(0,tail),arb(0,err)


def main():
    q,u,t,v = series()
    e0,e = bounds()
    t += e0
    print("kM",t)
    assert (K*END).cos() > arb(7)/8
    for side in range(2):
        normal = q[side]+acb(e0,e0)
        print("t",(-1)**side, "q",normal)
        lo = arb(100)
        for cell in range(100):
            s = arb(END*(2*cell+1)/200,END/200)
            r = 1+s
            a = (at(u[side],s)+acb(e,e))/normal
            b = at(v,s)+e
            remainder = t*(a.real+s*s*abs(a)**2)-b*(1+s*s*a.real)
            margin = (-1)**side * a.imag*(arb(7)/8)/(2*K)-s**3*abs(remainder)/r
            if cell in (0,99):
                print("cell", cell, "U",a,"V",b, "margin",margin)
            assert margin > (fmpq(43,100) if not side else fmpq(12,100)), (side,cell,margin)
            if margin.lower() < lo:
                lo = margin.lower()
        print("minimum lower bound",lo)
    print("PASS: S has no zeros on 0 < r-1 <=",END)


if __name__ == "__main__":
    main()
