"""Single-obstacle kR <= 5/2 proof, finite interval part of the jet test.

Run on orbenchtest with python-flint, using experiments/run_remote.py.
No point samples enter certification. Subdivision covers the whole rectangle.
The analytical estimates and the physical implications are in round-twenty-one-double.md.
"""
from collections import Counter
from functools import lru_cache
from flint import acb, arb, ctx, fmpq as Q

ctx.prec = 640
I = acb(0, 1)
a = Q(5, 2)
alpha = a
b = Q(449, 100)
N = 48
err = Q(1, 10**9)
eps = arb(0, err)
epc = acb(eps, eps)


def demand(test, label):
    if not test:
        raise ArithmeticError(label)


def coefficients():
    # Near a, j_l is positive for l >= 1 by alternating series.
    A = arb(a)
    j = [A.sin()/A, (A.sin()/A-A.cos())/A]
    y = [-A.cos()/A, (-A.cos()/A-A.sin())/A]
    for l in range(1, N-1):
        j.append((2*l+1)*j[-1]/A-j[-2])
        y.append((2*l+1)*y[-1]/A-y[-2])
    demand(y[0] > 0 and y[1] < 0 and y[2] < 0 and y[1]/y[2] < Q(1, 2), "Neumann base")
    demand(5/a-Q(1, 2)>1 and 7/a-1>1, "Neumann induction")
    demand(a*a<10 and A < arb.pi(), "Bessel base")
    demand(arb(b).sin()-arb(b)*arb(b).cos()>0 and arb.pi()<arb(b)<arb.pi()*3/2,
           "second ball eigenvalue")
    c = []
    for l in range(N):
        demand(j[l]>0 and alpha*j[l]-y[l]>0, "sign at "+str(l))
        c.append((2*l+1)*j[l]/(alpha*j[l]-y[l]))
    # For l>=N, j_l(a) <= a^l/(2l+1)!!, |a h_l| >= (2l-1)!! / a^l.
    R = Q(1)
    for l in range(N):
        R *= a*a/((2*l+1)*(2*l+3))
    demand(a*R<Q(1, 2) and a*a < (2*N+1)**2, "small regular solution")
    demand((2*arb(b)).exp()<8200 and b<N, "Hankel majorant")
    # c_l S_l^2 L_l^2 with S_l=sum of absolute terms of T_l(1/b),
    # L_l=l(l+1); S_l>=1, |D_l|<=b*l*S_l, |P'_l|<=L_l/2.
    first = 2*a*8200*(a/b)**(2*N)*(N*(N+1))**2
    ratio = (a/b)**2*Q((N+2)**2, N**2)
    demand(ratio<1 and first/(1-ratio)<err, "uniform tails")
    print("degrees 0..", N-1, "tail bound", arb(first/(1-ratio)).str(10))
    return c


C = coefficients()
E = (sum(C)+eps)*(1+alpha**2)/4
f = acb(-1, arb(alpha))/2


def interval(bounds):
    lo, hi = bounds
    return arb((lo+hi)/2, (hi-lo)/2)


def split(bounds):
    lo, hi = bounds
    return (lo, (lo+hi)/2), ((lo+hi)/2, hi)


def square(z):
    return z.real**2 + z.imag**2


def realprod(z, w):
    return z.real*w.real + z.imag*w.imag


@lru_cache(maxsize=2000)
def radial(bounds):
    r = interval(bounds)
    t = 1/r
    T, D = [acb(1), 1+I*t], [acb(0), -I]
    for l in range(1, N-1):
        T.append(T[-2]+I*(2*l+1)*t*T[-1])
        D.append(D[-2]+I*(2*l+1)*(t*D[-1]-T[-2]))
    S, U, UU, M, MM, H = eps, eps, eps, epc, eps, eps
    q, j, p = [], [], []
    for l, (c, z, w) in enumerate(zip(C,T,D)):
        L = l*(l+1)
        v = c*square(z)
        d = c*w*z.conjugate()
        S += v
        U += L*v
        UU += L*L*v
        M += d
        MM += c*square(w)
        H += L*d.real
        q.append(c*z)
        j.append(L*c*z)
        p.append(c*w)
    if not (S>0 and U>0):
        return None
    rho, tau = U/S, M/S
    return r, S, U, rho, tau, UU-rho*U, H-rho*M.real, MM-square(M)/S, q,j,p


@lru_cache(maxsize=3000)
def angular(bounds):
    u = interval(bounds)
    m = arb(sum(bounds)/2)
    w = arb(0, (bounds[1]-bounds[0])/2)
    P, D = [arb(1),m], [arb(0),arb(1)]
    for l in range(1,N-1):
        D.append(((2*l+1)*(P[-1]+m*D[-1])-l*D[-2])/(l+1))
        P.append(((2*l+1)*m*P[-1]-l*P[-2])/(l+1))
    for l in range(N):
        L = l*(l+1)//2
        P[l] += L*w
        D[l] += L*(L-1)//2*w
    return u, P, D


def pair(x, y):
    return sum(a*b for a,b in zip(x,y))+epc


def test(rb, ub):
    data=radial(rb)
    if data is None:
        return None
    r,S,U,rho,tau,A,B,D,q,j,p=data
    u,P,dP=angular(ub)
    Z=(-I*r*(1-u)).exp()
    V=r*Z+f*pair(q,P)
    rest=E-square(V)/S
    if rest<0:
        return "value"
    T=I*r**2*Z+f*pair(q,dP)
    rest -= 2*(1-u)*(1+u)*square(T)/U
    if rest<0:
        return "tangent"
    X=(r**2*(r*(1-u)*(1+u)+2*I*u))*Z+f*pair(j,P)-rho*V
    Y=r**2*(1-I*r*(1-u))*Z+f*pair(p,P)-tau*V
    p0=square(X)-rest*A
    p2=square(Y)-rest*D
    if p0>0 and p2>0:
        p1=realprod(X,Y)-rest*B
        if p1>=0:
            return "linear"
        if p0*p2>p1**2:
            return "quadratic"
    return None


def certify():
    S=radial((b,b))[1]
    demand(4*E*S<144, "exclude r >= 12")
    print("E", E.str(12), "S(b)", S.str(12), "4 E S(b)", (4*E*S).str(12), flush=True)
    stack = [((b,Q(12)),(Q(-1),Q(1)),0)]
    successes = Counter()
    while stack:
        rb,ub,depth=stack.pop()
        label=test(rb,ub)
        if label:
            successes[(depth,label)] += 1
            continue
        demand(depth<19, ("unresolved",rb,ub))
        for x in split(rb):
            for y in split(ub):
                stack.append((x,y,depth+1))
    for k,v in sorted(successes.items()):
        print(k,v)
    demand(sum(n*Q(1,4**d) for (d,label),n in successes.items())==1,"coverage")
    print("All", sum(successes.values()), "boxes certified.")


if __name__=="__main__":
    certify()
