"""Three equally weighted sources defeat the value and gradient test.

Run via run_remote.py on orbenchtest. Uses integer interval primitives
and the unit ball polynomials from the independent round-13 checker.
"""
from check_window_dyadic import D, K, L, N, Q, Z, ef, ep, horner, ii, legendre, polys, scalar, sym


def evaluate(y):
    # d=e3, omega=-e3, r=9/4. After demodulation the incident field is i.
    x = scalar(Q(4, 9))
    F = ii-sum((horner(p, x) for p in polys[-1]), Z())
    M = legendre(y)[0]
    R = legendre((3*y*y-1)/2)[0]
    P = sum((horner(polys[0][l], x)*M[l]*(-1)**l for l in range(N)), Z())
    T = scalar(0)
    q = Z()
    C = scalar(1)
    for l in range(L):
        # A_l(1) = w_l Z_l(1) = 2l+1. The leading coefficient of
        # A_l(x)/(4*pi) is w_l/(4*pi), since z_ll=1.
        w = polys[0][l][-1]*(4*K)
        phase = [Z(1),ii,Z(-1),-ii][l%4]
        q -= phase*w*M[l]*C.inv()
        T += w.sq()*(1+2*R[l])/(12*(2*l+1)*C.sq())
        C *= (2*l+1)/K
    T += sym(ef)
    F, P, q = F.widen(ef), P.widen(ep), q.widen(ef)
    S = T*F.sq()-(Z(F.x,-F.y)*P*q).y
    assert F.sq().l>D and T.l*5>D
    print("latitude",y,"S lower,upper in units 1e-6",S.l*10**6//D,-(-S.h*10**6//D))
    return S


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("requires active assertions")
    assert evaluate(Q(-4,5)).h*10 < -D
    assert evaluate(Q(-1)).l*10 > D
    assert evaluate(Q(0)).l*10 > D
    print("PASS two distinct latitudes by continuity")
