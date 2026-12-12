"""Certify the two axial flux inequalities on the whole exterior r >= 2.

Run via experiments/run_remote.py on orbenchtest. Requires python-flint.
Use dyadic centers, exact rational subdivisions, derivatives of truncated
polynomials and rigorous Taylor and spherical series bounds. No sampling.
"""
from functools import lru_cache
from flint import acb, acb_poly, arb, arb_poly, ctx, fmpq as Q

ctx.prec = 220
I = acb(0, 1)
K = arb.pi()
N = 44       # first omitted degree in the Poisson series
L = 24       # first omitted degree in the plane-wave correction
FAR = Q(1, 16)
TARGET = Q(1, 10)
BOX = acb(arb(0, 1), arb(0, 1))


def require(check, message):
    if not check:
        raise ArithmeticError(message)


def series():
    # x=1/r, including the x factor in the radial polynomials.  Z_l(1)
    # has modulus >=1 by the positive-square Hankel identity.
    require((K*2).exp() < 536, "Poisson tail coefficient")
    ep = arb(1200*(N+1)*Q(1, 2)**N)/(4*K)
    leg = [arb_poly([1]), arb_poly([0, 1])]
    for l in range(1, N-1):
        leg.append(((2*l+1)*leg[1]*leg[l]-l*leg[l-1])*arb(Q(1,l+1)))
    leg = [acb_poly([acb(p[m]) for m in range(l+1)]) for l,p in enumerate(leg)]
    T, q = arb(0), {1: acb(0), -1: acb(0)}
    C = arb(1)
    polys = {1: [], -1: [], 0: []}
    for l in range(N):
        z = [acb(1)]*(l+1)
        for m in range(l, 0, -1):
            z[m-1] = z[m]*(-I)*(2*m)*K/((l+m)*(l-m+1))
        z1 = sum(z)
        w = (2*l+1)/z1

        def append_to(channel, scale):
            coeff = [acb(0)] + [scale*w*zm for zm in z]
            a = acb_poly(coeff)
            majorant = arb_poly([abs(c) for c in coeff])
            polys[channel].append((a, a.derivative(), majorant))
        append_to(0, 1/(4*K))
        if l < L:
            T += (2*l+1)/(4*C*C*abs(z1)**2)
            jl = -C*z1.imag/K
            for s in (1, -1):
                q[s] -= (I*s)**l*w/C
                append_to(s, (I*s)**l*jl)
            C *= (2*l+1)/K
    # C=C_L. For n>=L the value tails of the correction, q and T are
    # individually bounded term by term by 536*(n+1)/C_n.
    require(C > 1 and Q(4*(L+2), (2*L+1)*(L+1)) < Q(1, 8), "plane tail")
    ef = 1000*(L+1)/C
    T += arb(0, 1)*ef
    for s in (1, -1):
        q[s] += BOX*ef
    print("tail P / B,q,T", ep.str(9), ef.str(9))
    print("T", T.str(14), "q(-)", q[-1].str(14), "q(+)", q[1].str(14))
    return leg, polys, ep, ef, T, q


def certify(data):
    leg, polys, ep, ef, T, q = data
    # For 0<x<=FAR, bound the modulus of the subtracted plane series B
    # and the Poisson kernel P by summing absolute monomials at FAR.
    def upper(channel):
        tail = ep if channel == 0 else ef
        return sum(p(arb(FAR)) for _, _, p in polys[channel]) + tail

    for s in (1, -1):
        lower = 1-upper(s)
        gap = T*lower-abs(q[s])*upper(0)
        require(lower > 0 and gap > 0 and lower*gap > TARGET, ("far", s, lower, gap))
        print("far sigma", s, "S >=", (lower*gap).str(12))

    @lru_cache(maxsize=240)
    def model(channel, xbase, dx):
        # Taylor model of the truncated channel about xbase. Evaluate
        # coefficient polynomials in eta only at point centers.
        x = arb(xbase)
        xend = arb(xbase+dx)
        poly = acb_poly([])
        px = acb_poly([])
        mxx, mxe, mee = arb(0), arb(0), arb(0)
        for l, (a, da, abs_poly) in enumerate(polys[channel]):
            u, v = a(x), da(x)
            poly += leg[l]*u
            px += leg[l]*v
            mxx += abs_poly.derivative().derivative()(xend)
            mxe += abs(v)*(l*(l+1)//2)
            mee += abs(u)*((l-1)*l*(l+1)*(l+2)//8)
        return poly, px, poly.derivative(), mxx, mxe, mee

    def enclosure(channel, xbase, dx, ebase, de):
        poly, px, pe, mxx, mxe, mee = model(channel, xbase, dx)
        eta = arb(ebase)
        err = (ep if channel == 0 else ef) + (mxx*dx**2 + mee*de**2)/2 + mxe*dx*de
        return poly(eta)+px(eta)*arb(0, dx)+pe(eta)*arb(0, de)+BOX*err

    def milligap(value):
        # Largest integer c <= 5000 certified with S > c/1000.
        lo, hi = 100, 5001
        while hi-lo > 1:
            m = (hi+lo)//2
            if value > Q(m, 1000):
                lo = m
            else:
                hi = m
        require(value > Q(lo, 1000), "reported lower bound")
        return lo

    for s in (1, -1):
        # S=T(|F-C|^2-|C|^2), C=-i P q/(2T), F=unit phase-B.
        xx = [FAR + Q(7*i, 64) for i in range(5)]
        ee = [Q(i-2, 2) for i in range(5)]
        pending = [(xx[i], xx[i+1], ee[j], ee[j+1], 2, i, j)
                   for i in range(4) for j in range(4)]
        blocks = {(i, j): [5000, 0, 0, 0, 0]
                  for i in range(4) for j in range(4)}
        counts = [0, 0]
        maxdepth = 0
        while pending:
            xl, xr, el, er, depth, i, j = pending.pop()
            x, e = (xl+xr)/2, (el+er)/2
            dx, de = (xr-xl)/2, (er-el)/2
            P = enclosure(0, x, dx, e, de)
            B = enclosure(s, x, dx, e, de)
            C = -I*P*q[s]/(2*T)
            U = B+C
            lower = 1-abs(U)
            maxdepth = max(maxdepth, depth)
            bound = T*(lower**2-abs(C)**2)
            test = 0
            if not (lower > 0 and bound > TARGET):
                a = -(I*K*(s*arb(e, de)-1)/arb(x, dx)).exp()
                bound = T*(abs(a-U)**2-abs(C)**2)
                test = 1
            if bound > TARGET:
                counts[test] += 1
                record = blocks[i, j]
                record[0] = min(record[0], milligap(bound))
                record[1] = max(record[1], depth)
                record[2+test] += 1
                record[4] += 4**(18-depth)
                continue
            require(depth < 18, ("unresolved", s, xl, xr, el, er))
            for a1,a2 in ((xl,x),(x,xr)):
                for b1,b2 in ((el,e),(e,er)):
                    pending.append((a1,a2,b1,b2,depth+1,i,j))
        print("blocks sigma", s, "x-index, then eta-columns: [strict milligap, max depth, phase-free count, direct count]")
        for i in range(4):
            for j in range(4):
                require(blocks[i, j][4] == 4**16, ("block area", i, j))
            print("row", i, *(blocks[i, j][:4] for j in range(4)))
        print("bounded sigma", s, "phase-free/direct leaves", counts, "max depth", maxdepth)
    print("PASS for both signs, all eta in [-1,1], r >= 2 : S >", TARGET)


if __name__ == "__main__":
    certify(series())
