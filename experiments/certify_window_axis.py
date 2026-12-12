"""A single-axis certificate for the spherical aperture at the two poles.
Use the project's DevCloud snapshot runner.  Requires python-flint.
All conclusions use outward-rounded Arb balls.  Point samples are diagnostics only.
"""
from flint import arb, acb, acb_poly, ctx, fmpq as Q


ctx.prec = 440
N = 510                 # first omitted degree of the Poisson kernel
L = 31                  # first omitted degree of the plane-wave correction
K = arb.pi()
I = acb(0, 1)
B = Q(20, 23)           # reciprocal radius 1 / 1.15
BOX = acb(arb(0, 1), arb(0, 1))


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def coefficients():
    # h_l(pi) = i C_l Z_l(1)/pi, C_l=(2l-1)!!/pi^l.
    # h_l(pi r)/h_l(pi) = exp(i pi (r-1)) x Z_l(x)/Z_l(1), x=1/r.
    coeff = [acb(0)] * N
    eta = [acb(0)] * N
    fb = {s: [acb(0)] * L for s in (-1, 1)}
    fe = {s: [acb(0)] * L for s in (-1, 1)}
    q = {s: acb(0) for s in (-1, 1)}
    km = arb(0)
    c = arb(1)
    for l in range(N):
        z = [acb(1)] * (l + 1)
        for m in range(l, 0, -1):
            z[m-1] = z[m] * (-I) * (2*m) * K / ((l+m)*(l-m+1))
        z1 = sum(z)
        w = (2*l+1)/z1
        angular = l*(l+1)//2
        for m in range(l+1):
            a = w*z[m]
            coeff[m] += a
            eta[m] += angular*a
        if l < L:
            km += (2*l+1)/(4*c*c*abs(z1)**2)
            jl = -c*z1.imag/K
            for s in (-1, 1):
                weight = (I*s)**l*w
                q[s] -= weight/c
                for m in range(l+1):
                    a = weight*jl*z[m]
                    fb[s][m] += a
                    fe[s][m] += a*angular
            c *= (2*l+1)/K

    # |Z_l(1)|>=1 by the positive Hankel square polynomial.
    # On [0,b], |Z_l(x)|<=b^l exp(pi/b) and |Z'_l|<=l b^(l-1) exp(pi/b).
    # For j_l(pi), use |j_l(pi)|<=pi^l/(2l+1)!! by the Poisson integral.
    # P, P_eta and d_x of its polynomial use one common majorant.
    require((K/arb(B)).exp() < 38, "exp bound")
    rp = B * Q((N+2)**3, (N+1)**3)
    require(rp < 1, "Poisson tail ratio")
    ep = arb(130*(N+1)**3 * B**N / (1-rp))
    # The first omitted reciprocal C_L is 1/c.  For n>=L the envelopes
    # 100*(n+1)^3/C_n cover F correction, eta and x, q and kM.
    require(c > 1 and 4*Q((L+2)**3, (L+1)**3*(2*L+1)) < Q(1, 8),
            "plane tail ratio")
    ef = 120*(L+1)**3 / c
    print("tail bounds Poisson / plane", ep.str(9), ef.str(9))
    km += arb(0, 1)*ef
    print("kM =", km.str(14))
    for s in (-1, 1):
        q[s] += BOX*ef
        print("q", s, q[s].str(14))
    return (acb_poly(coeff), acb_poly(eta), ep, km, q, ef,
            {s: (acb_poly(fb[s]), acb_poly(fe[s])) for s in (-1,1)})


def axis(data, s):
    p, pe, ep, km, q, ef, pol = data
    f, fe = pol[s]
    px, fx = p.derivative(), f.derivative()
    q0 = q[s]

    def values(x):
        # Common unit phase exp(-i pi (r-1)) has been removed from F,P.
        # The Wronskians cancel its derivative.
        a = -acb(1) if s == 1 else -(-2*I*K/x).exp()
        ax = acb(0) if s == 1 else 2*I*K*a/(x*x)
        b, h = f(x) + BOX*ef, p(x) + BOX*ep
        F, P = a-x*b, x*h/(4*K)
        Fx = ax-b-x*(fx(x)+BOX*ef)
        Px = (h+x*(px(x)+BOX*ep))/(4*K)
        Fe = I*s*K*a/x-x*(fe(x)+BOX*ef)
        Pe = x*(pe(x)+BOX*ep)/(4*K)
        S = km*abs(F)**2 - (F.conjugate()*P*q0).imag
        # J = -x^2 * W / |P|^4 if P!=0. A nonzero W and S=0
        # themselves exclude P=0 because S=0=P would imply F=0.
        W = ((Fx*P-F*Px)*(Fe*P-F*Pe).conjugate()).imag
        Sx = 2*km*(F.conjugate()*Fx).real - (
            (Fx.conjugate()*P+F.conjugate()*Px)*q0).imag
        return S, Sx, W, P

    def sample():
        for r in ("1.15", "1.75", "1.9", "2", "4", "16"):
            x = 1/arb(r)
            S, _, W, P = values(x)
            print("sample", s, r, "S", S.str(8), "J", (-x*x*W/abs(P)**4).str(8))

    def certify():
        # At x<=1/16 bound the plane contribution by its modulus one.
        start = Q(1, 16)
        small = arb(start/2, start/2)
        lower = 1-small*(abs(f(small))+ef)
        upper = small*(abs(p(small))+ep)/(4*K)
        require(lower > 0 and km*lower > abs(q0)*upper, "far-zone comparison")
        counts = [0, 0, 0]
        # For incidence -y use 7/4 <= r <= 19/10 as the isolated-root zone.
        pending = ([(start, B, 0, 0)] if s == 1 else [
            (start, Q(10, 19), 0, 0),
            (Q(10, 19), Q(4, 7), 0, 2),
            (Q(4, 7), B, 0, 1),
        ])
        while pending:
            l, r, depth, task = pending.pop()
            x = arb((l+r)/2, (r-l)/2)
            S, Sx, W, _ = values(x)
            if (S > 0, S < 0, Sx < 0 and W < 0)[task]:
                counts[task] += 1
            else:
                require(depth < 40, ("undecided", s, task, l, r, S, Sx, W))
                m = (l+r)/2
                pending.extend([(l, m, depth+1, task), (m, r, depth+1, task)])
        print("PASS sigma", s, "r >= 1.15; S>0, S<0, Sx<0 and W<0 interval counts", counts)
        if s == -1:
            lo, hi = Q(7, 4), Q(19, 10)
            for _ in range(24):
                m = (lo+hi)/2
                S, _, _, _ = values(1/arb(m))
                require(not S.contains(0), "root bisection")
                if S > 0:
                    hi = m
                else:
                    lo = m
            print("PASS unique simple root in", lo, hi, arb((lo+hi)/2, (hi-lo)/2).str(12))

    sample()
    certify()


if __name__ == "__main__":
    tables = coefficients()
    for sign in (1, -1):
        axis(tables, sign)
