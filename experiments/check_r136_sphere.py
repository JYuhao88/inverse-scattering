"""Certify |U_{B_b}(R omega)/(R-b)| > 1/16; formulas in round-136-sphere.md.

R is the first positive zero of j_1. The b interval [R, 5.77] includes
the first positive zero of j_2. At b=R we use the removable value.
"""
from functools import lru_cache
from hashlib import sha256
from pathlib import Path

import flint
from flint import acb, arb, ctx, fmpq as Q

ctx.prec = 320
I = acb(0, 1)
N = 32
LEFT, RIGHT = Q(449, 100), Q(577, 100)
THETA = Q(63, 20)
MARGIN = Q(1, 16)


def require(test, label):
    if not test:
        raise ArithmeticError(label)


def dipole_root():
    def f(x):
        return x.sin() - x * x.cos()

    lo, hi = LEFT, Q(9, 2)
    pi = arb.pi()
    require(pi < lo and 2*pi > hi and pi < THETA, "pi")
    require(f(arb(lo)) > 0 and f(arb(hi)) < 0, "dipole bracket")
    for _ in range(220):
        mid = (lo + hi) / 2
        val = f(arb(mid))
        if val > 0:
            lo = mid
        elif val < 0:
            hi = mid
        else:
            raise ArithmeticError("bisection")
    x = arb(RIGHT)
    require((3-x*x)*x.sin() - 3*x*x.cos() < 0, "j_2 upper bound")
    return arb((lo+hi)/2, (hi-lo)/2)


def hankel(x):
    """w_l(x)=x h_l^(1)(x)."""
    phase = (I*x).exp()
    w = [-I*phase, -phase*(1+I/x)]
    for l in range(1, N):
        w.append((2*l+1)*w[-1]/x - w[-2])
    return w


R = dipole_root()
WR = hankel(R)
WB = hankel(arb(RIGHT))


def errors():
    radial = angular = arb(0)
    for l in range(N+1):
        size = (2*l+1)*abs(WR[l]) / (R*abs(WB[l])**2)
        log_der = 1 + l/LEFT
        ode = 1 + l*(l+1)/(LEFT*LEFT)
        radial += size*(6*log_der**2 + 2*ode)/3
        angular += size*l*l
    n = N+1
    odd = 1
    for k in range(1, 2*n, 2):
        odd *= k
    x = RIGHT**2/LEFT
    ratio = x*(2*n+3)/(2*n+1)**2
    require(ratio < 1, "tail ratio")
    tail = arb(Q(9, 2)).exp() * ((2*n+1)*x**n / (odd*LEFT*(1-ratio)))
    return radial.upper(), angular.upper(), tail.upper()


@lru_cache(maxsize=None)
def coeff(s):
    if s == 0:
        return [(2*l+1)*I**(l-1)/(R*WR[l]) for l in range(N+1)]
    step = (arb(RIGHT)-R)*s
    b = R+step
    wb = hankel(b)
    return [-(2*l+1)*I**l*(WR[l].real - WR[l]*(wb[l].real/wb[l]))/(R*step)
            for l in range(N+1)]


@lru_cache(maxsize=None)
def legendre(t):
    c = arb(THETA*t).cos()
    p = [arb(1), c]
    for l in range(1, N):
        p.append(((2*l+1)*c*p[-1] - l*p[-2])/(l+1))
    return p


@lru_cache(maxsize=None)
def value(s, t):
    return sum(a*p for a, p in zip(coeff(s), legendre(t)))


def certify():
    b2, t2, tail = errors()
    print("python-flint", flint.__version__, "precision", ctx.prec, "degree", N)
    print("sha256", sha256(Path(__file__).read_bytes()).hexdigest())
    print("R", R, "upper b", RIGHT)
    print("b second derivative bound", b2)
    print("theta second derivative bound", t2)
    print("uniform tail upper", tail)
    require(tail < Q(1, 10**8), "tail too large")
    b_scale = b2*(RIGHT-LEFT)**2
    t_scale = t2*THETA**2
    todo = [(Q(0), Q(1), Q(0), Q(1), 0)]
    boxes = deepest = 0
    covered = Q(0)
    while todo:
        a, b, c, d, depth = todo.pop()
        eb = b_scale*(b-a)**2/8
        et = t_scale*(d-c)**2/8
        tol = MARGIN + tail + eb + et
        z = value(a, c)
        thresh = abs(z)*tol
        if all((z.conjugate()*value(s, t)).real > thresh
               for s, t in ((a, c), (b, c), (a, d), (b, d))):
            boxes += 1
            deepest = max(deepest, depth)
            covered += (b-a)*(d-c)
            continue
        require(depth < 44, f"unresolved: {(a,b,c,d)}")
        if eb > et:
            m = (a+b)/2
            todo.extend([(a, m, c, d, depth+1), (m, b, c, d, depth+1)])
        else:
            m = (c+d)/2
            todo.extend([(a, b, c, m, depth+1), (a, b, m, d, depth+1)])
    require(covered == 1, "coverage")
    print("certified rectangles", boxes, "maximum depth", deepest)
    print("normalized parameter area", covered, "distinct nodes", value.cache_info().misses)
    print("PASS: normalized field modulus >", MARGIN, "everywhere")


if __name__ == "__main__":
    certify()
