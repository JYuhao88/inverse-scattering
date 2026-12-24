"""Integer interval verification of support cylinder, a=53/20.
Run via python3 experiments/run_remote.py --detach python experiments/angled_integer_1489.py.
Only the integer arithmetic / trig / Horner API of round21 is used.
Its import runs a separate old a=5/2 setup (the initial 1e-9 line).
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial as fac, prod
from multiprocessing import get_context

from round21_radius_integer import S, It, en, Z, zero as o, one as i, demand, trig, horner

a, N, M = F(53, 20), 74, 24
eps = F(1, 10**12)
tail = en(-eps, eps)
alphas = {"side": F(5, 2), "down": F(7, 2), "up": F(16, 5)}
tables = {}


def tails():
    demand(a < 3 and a*a < 10 and N >= M >= 3, "Bessel series")
    demand(2*a**(2*M+1) < prod(range(1, 2*M, 2))*prod(range(1, 2*M+2, 2)),
           "regular / outgoing")
    demand(sum(F(4**j, fac(j)) for j in range(31))+F(2*4**31, fac(31)) < 55, "exp")
    first = 32*a*55**2*(a/4)**(2*N)*(N*(N+1))**2
    rate = (a/4)**2*F((N+2)**2, N**2)
    demand(rate < 1 and first/(1-rate) < eps, "Gram tails")
    first = 8*a*55*(a*a/4)**M*(M*(M+1))**2/prod(range(1, 2*M, 2))
    rate = a*a/4*F((M+2)**2, M**2*(2*M+1))
    demand(rate < 1 and first/(1-rate) < eps, "center tails")
    print("a =", a, "N =", N, "M =", M, "all new tails <", eps, flush=True)


def bessel_corners():
    sn = sum((-1)**(k//2)*a**k/fac(k) for k in range(1, 241, 2))
    cs = sum((-1)**(k//2)*a**k/fac(k) for k in range(0, 241, 2))
    err = a**241/fac(241)
    for x in (sn-err, sn+err):
        for y in (cs-err, cs+err):
            j = [x/a, (x/a-y)/a]
            n = [-y/a, (-y/a-x)/a]
            for l in range(1, N-1):
                j.append((2*l+1)*j[-1]/a-j[-2])
                n.append((2*l+1)*n[-1]/a-n[-2])
            demand(min(j) > 0 and n[M] < n[M-1] < 0 and (2*M+1) > 2*a, "signs")
            yield list(zip(j, n))


def setup(corners, mode):
    alpha = alphas[mode]
    c = []
    polys = [[o for _ in range(N)] for _ in range(9)]
    for l, column in enumerate(zip(*corners)):
        L = l*(l+1)
        demand(all(alpha*j > n for j, n in column), "weight")
        vals = [(2*l+1)*j/(alpha*j-n) for j, n in column]
        # Delay rounding c_l*p_lj to the final scale: high-l c_l are tiny.
        lo, hi = F((min(vals)*S**2)//1, S**2), F(-((-max(vals)*S**2)//1), S**2)
        demand(lo > 0, "coefficient")
        c.append(en(lo, hi))
        for j in range(l+1):
            p = F(comb(2*j, j)*fac(l+j), 4**j*fac(l-j))
            h = en(lo*p, hi*p)
            for row, q in enumerate((1, L, L*L)):
                polys[row][j] = polys[row][j]+h*q
            if j:
                for row, q in enumerate((j, 1, j*L, L), 3):
                    polys[row][j-1] = polys[row][j-1]+h*q
                for row, q in enumerate((L, L*L), 7):
                    polys[row][j-1] = polys[row][j-1]+h*(q*j)/(j+1)
    E = (sum(c, o)+tail)*en((1+alpha**2)/4)
    f = Z(en(F(-1, 2)), en(alpha/2))
    far = E*(horner(polys[0], en(F(1, 16)))+tail)*4
    demand(far.h < 256*S, "r>=16")
    print(mode, "alpha =", alpha, "4 E S(4) <", far.h//S+1, flush=True)
    tables[mode] = (c[:M], polys, E, f)


@lru_cache(maxsize=2048)
def radial(mode, low, high):
    c, polys, E, f = tables[mode]
    r = en(low, high)
    t = i/r
    t2 = t.sq()
    s0, l1, l2, u, v, u1, v1, h, h1 = [horner(p, t2) for p in polys]
    s0, l1, l2, h, h1 = (w+tail for w in (s0, l1, l2, h, h1))
    m = Z(-t*u+tail, -v+tail)
    m1 = Z(-t*u1+tail, -v1+tail)
    demand(s0.l > 0 and l1.l > 0, "S,L1")
    b = m*(i/s0)
    A = h-m.sq()/s0
    aux = None
    if A.l > 0:
        Q = m1-b*l1
        gamma = Z(Q.r, -Q.i)*(i/A)
        lam = m1*(i/l1)
        C = l2-l1.sq()/s0-Q.sq()/A
        Dv = (h1-m1.sq()/l1)/2
        Je = (l2-l1*2)/8
        aux = (A*t2.sq(), l1*t2/2, gamma, lam, C, Dv, Je)
    T, D = [Z(i, o), Z(i, t)], [Z(o, o), Z(o, -i)]
    for l in range(1, M-1):
        T.append(T[-2]+T[-1].rot()*t*(2*l+1))
        D.append(D[-2]+(D[-1]*t-T[-2]).rot()*(2*l+1))
    weighted = [y*x for y, x in zip(T, c)]
    weightedD = [y*x for y, x in zip(D, c)]
    weightedL = [y*(l*(l+1)) for l, y in enumerate(weighted)]
    return (r, t, t2, s0, b, l1/s0, aux, weighted, weightedD, weightedL)


@lru_cache(maxsize=4096)
def angular(sign, low, high):
    def zf(u):
        return sign*(1-u*u)/(1+u*u)
    def sf(u):
        return 2*u/(1+u*u)
    z = en(*sorted((zf(low), zf(high))))
    s = en(sf(low), sf(high))
    m, w = z.mid(), z.gap()
    P, dP = [i, m], [o, i]
    for l in range(1, M-1):
        dP.append(((P[-1]+m*dP[-1])*(2*l+1)-dP[-2]*l)/(l+1))
        P.append((m*P[-1]*(2*l+1)-P[-2]*l)/(l+1))
    for l in range(M):
        h = l*(l+1)//2
        P[l] = P[l]+w*h
        dP[l] = dP[l]+w*(h*(h-1)//2)
    return z, s, P, dP


def pair(x, y):
    return sum((u*v for u, v in zip(x, y)), Z(tail, tail))


def test(mode, sign, rl, rh, ul, uh):
    z, s, P, dP = angular(sign, ul, uh)
    if mode == "side":
        if rh*s.h < 4*S:
            return "outside"
        p, q, J = s, -z, 1
    else:
        if rh*(z*sign).h < (F(28, 5) if sign > 0 else F(51, 10))*S:
            return "outside"
        p, q, J = z*sign, s*sign, -1
    _, _, E, f = tables[mode]
    r, t, t2, s0, b, c0, aux, WT, WD, WL = radial(mode, rl, rh)
    if (r.sq()-E*s0*4).l > 0:
        return "far"
    phase = r*(z-i)
    # Use the half argument only at large angles.
    if phase.l < -24*S:
        h = trig(phase/2)
        ep = h*h*r
    else:
        ep = trig(phase)*r
    V = ep+f*pair(WT, P)
    budget = E-V.sq()/s0
    if budget.h < 0:
        return "value"
    if aux is None:
        return None
    Ar, Aa, gamma, lam, C, Dv, Je = aux
    F0 = p.sq()*Aa+q.sq()*Ar
    if F0.l <= 0:
        return None
    n = pair(WT, dP)
    hr = ep*Z(t, z-i)+(f*pair(WD, P)-b*V)*t2
    ha = ep.rot()*s+f*n*(t*s)
    g = ha*p-hr*q
    rem = budget-g.sq()/F0
    if rem.h < 0:
        return "tangent"
    nu = (hr*(p*Aa)+ha*(q*Ar))*(i/F0)
    D0 = Ar*Aa/F0
    z2, s2 = z.sq(), s.sq()
    a2, m = (z2*3-i)/2, z*s*2
    LTP = pair(WL, P)
    Y = (ep*Z((z*2-i)*s2, z*t*(i*3-z2))
         +(f*LTP-V*c0)*(a2*t2)
         +f*pair(WD, dP)*(m*t2*t*s)
         +f*(n*z-LTP*en(F(1, 2)))*(s2*t2))
    beta0 = Z(a2*t*p*2+m*t*q*2, -m*q)
    beta = beta0-gamma*(a2*p)-lam*(m*t2*q)
    # X=h_b-beta*nu; use hr-p*nu=-q*Ar*g/F0, ha-q*nu=p*Aa*g/F0.
    X = Y-beta0*nu+(gamma*(a2*q*Ar)-lam*(m*t2*p*Aa))*g*(i/F0)
    V3 = (C*a2.sq()+Dv*m.sq()*t2+Je*s2.sq())*t2.sq()
    p0 = X.sq()-rem*(V3+beta.sq()*D0)
    p1 = (X.dot(nu)+rem*D0*beta.r)*(-J)
    p2 = nu.sq()-rem*D0
    if p0.l > 0 and p2.l > 0:
        if p1.l >= 0:
            return "cone"
        if p0.l*p2.l > p1.l*p1.l:
            return "det"
    return None


def worker(task):
    mode, sign, sector = task
    demand(mode == "side" or (sign == 1 and mode == "down") or
           (sign == -1 and mode == "up"), "chart")
    todo = [(F(4), F(16), F(sector, 8), F(sector+1, 8), 0)]
    count, depth, mass = Counter(), 0, 0
    while todo:
        rl, rh, ul, uh, level = todo.pop()
        result = test(mode, sign, rl, rh, ul, uh)
        if result:
            count[result] += 1
            depth = max(depth, level)
            mass += 1 << (60-level)
        else:
            demand(level < 60, (task, rl, rh, ul, uh))
            if rh-rl > (uh-ul)*12:
                b = (rl+rh)/2
                todo.extend([(rl, b, ul, uh, level+1), (b, rh, ul, uh, level+1)])
            else:
                b = (ul+uh)/2
                todo.extend([(rl, rh, ul, b, level+1), (rl, rh, b, uh, level+1)])
    demand(mass == 1 << 60, "coverage")
    return task, count, depth


if __name__ == "__main__":
    tails()
    corners = list(bessel_corners())
    for mode in alphas:
        setup(corners, mode)
    jobs = [(mode, sign, sector) for mode, sign in
            (("side", 1), ("side", -1), ("down", 1), ("up", -1)) for sector in range(8)]
    totals = {m: Counter() for m in alphas}
    depths = {m: 0 for m in alphas}
    with get_context("fork").Pool(8) as pool:
        for task, count, depth in pool.imap_unordered(worker, jobs):
            mode = task[0]
            print(task, dict(count), "depth", depth, flush=True)
            totals[mode].update(count)
            depths[mode] = max(depths[mode], depth)
    for mode, counts in totals.items():
        print(mode, "leaves", sum(counts.values()), "max_depth", depths[mode], dict(counts))
    print("PASS: integer interval verification at", a, flush=True)
