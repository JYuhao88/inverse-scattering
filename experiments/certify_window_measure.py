"""Interval certificate for axial incidence and arbitrary probability measure.

Use via experiments/run_remote.py on orbenchtest, with python-flint and NumPy.
Floating eigendecompositions propose Gram factors only. Acceptance uses Arb
enclosures and exact bounded integer products.
"""
import os
os.environ["OPENBLAS_NUM_THREADS"] = "1"
os.environ["OMP_NUM_THREADS"] = "1"

from collections import Counter
from functools import lru_cache
from math import comb
from flint import acb, acb_poly, acb_mat, arb, arb_mat, ctx, fmpq as Q
import numpy as np

ctx.prec = 192
K, I = arb.pi(), acb(0, 1)
N, L, J, M = 44, 24, 96, 25
D = J//2+1
B = 1 << 22
assert J > 2*M+N-1 and 2*M >= N-1
assert (2*K).exp() < 537 and (1+Q(1,N+1))**3 / 2 < Q(3,5)


def lift():
    a = [M+1-abs(j) for j in range(-M,M+1)]
    c = [sum(x*y for x,y in zip(a,a[m:])) for m in range(N)]
    # Exact positive trigonometric-kernel lift for all low moments.
    tr = [[(2*K*(j*m)/J).cos()*c[0]/c[m] for j in range(D)] for m in range(N)]
    return [[sum(comb(2*i,i)*comb(2*l-2*i,l-i)*tr[abs(2*i-l)][j]
                 for i in range(l+1))/4**l for j in range(D)] for l in range(N)]


def prepare():
    rows = lift()
    C = arb(1)
    T = []
    q = [acb(0)]*D
    A, plane = [], []
    for l in range(N):
        z = [acb(1)]*(l+1)
        for m in range(l,0,-1):
            z[m-1] = z[m]*(-I)*(2*m)*K/((l+m)*(l-m+1))
        z1 = sum(z)
        w = (2*l+1)/z1
        a = acb_poly([acb(0)]+[w*v for v in z])
        A.append(a*(1/(4*K)))
        if l<L:
            phase = I**l
            plane.append(a*phase*(-C*z1.imag/K))
            q = [u-phase*w*v/C for u,v in zip(q,rows[l])]
            T.append([v*(2*l+1)/(4*C*C*abs(z1)**2) for v in rows[l]])
            C *= (2*l+1)/K
    assert C>1 and (1+Q(1,L+1))**3 * 4/(2*L+1)<Q(1,8)
    ef = 1000*(L+1)**3/C
    ep = arb(1500*(N+1)**3*Q(1,2)**N)/(4*K)
    eps = acb(arb(0,1),arb(0,1))
    result = {}
    for s in (1,-1):
        def bundle(lap):
            return [sum((A[l]*(rows[l][j]*s**l*(-l*(l+1) if lap else 1))
                         for l in range(N)),acb_poly([])) for j in range(D)]
        p = bundle(False)
        plap = bundle(True)
        b = sum((a*(s**l) for l,a in enumerate(plane)),acb_poly([]))
        blap = sum((a*(s**l*l*(l+1)) for l,a in enumerate(plane)),acb_poly([]))
        result[s] = (p,plap,[u.derivative() for u in p],b,blap,b.derivative())
    return (arb_mat(rows[:L]).transpose()*arb_mat(T),
            acb_mat([[u+eps*ef for u in q]]),eps*ef,eps*ep,result)


T, q, ef, ep, polys = prepare()


@lru_cache(None)
def shifted(s,i):
    p,pl,px,b,bl,bx = polys[s]
    center = arb(Q(2*i+1,32))
    v = acb_poly([center,1])
    return ([a(v) for a in p],[a(v) for a in pl],[a(v) for a in px],
            b(v),bl(v),bx(v),center)


def outer(a,b):
    return a.transpose()*b


def matrix(s,i,x):
    p,pl,px,b,bl,bx,center = shifted(s,i)
    u = x-center
    P = acb_mat([[a(u)+ep for a in p]])
    B0 = b(u)+ef
    if i<3:
        lower = 1-abs(B0)
        if not lower>0:
            return None
        G = T*lower-(outer(P,P.conjugate()).real*50+
                     outer(q,q.conjugate()).real*arb(Q(1,50)))*arb(Q(1,2))
    else:
        a = -(I*K*(s-1)/x).exp() if s==-1 else acb(-1)
        F = a-B0
        G = T*abs(F)**2-outer(P,q*F.conjugate()).imag
        if (s==1 and i>=6) or (s==-1 and i>=4):
            Fl = -2*I*K*s*a/x+bl(u)+ef
            Fr = I*K*(s-1)*a+x*x*bx(u)+ef
            Pl = acb_mat([[a(u)+ep for a in pl]])
            Pr = acb_mat([[-x*x*a(u)+ep for a in px]])
            W = P*Fl-Pl*F
            V = P*Fr-Pr*F
            H = outer(W,V.conjugate())
            G -= (H.real if s==-1 else H.imag)*arb(Q(1,5))
    return (G+G.transpose())*arb(Q(1,2))


def certificate(A):
    if A is None:
        return None
    # Strict comparisons finally checked with integer products in int64.
    entries = A.entries()
    lo = np.array([int((z.lower()*B).floor().unique_fmpz()) for z in entries],
                  dtype=np.int64).reshape(D,D)
    assert int(lo.min())>-(1<<36) and int(lo.max())<1<<36
    if lo.diagonal().min()<B//1024:
        return None
    Y = lo/B-1/1024
    X = Y.copy()
    for step in range(24):
        e,v = np.linalg.eigh(X)
        U = v[:,e>0]*np.sqrt(e[e>0])
        Z = U@U.T
        if np.min(Y-Z)>-0.0005:
            R = np.rint(U*B).astype(np.int64)
            assert int(R.min(initial=0))>-(1<<26) and int(R.max(initial=0))<1<<26
            # D*2^52 < 2^58. Products and subtractions cannot overflow.
            gap = int(np.min(lo*B-R@R.T))
            if gap*4096>B*B:
                return step+1,gap
        X += np.minimum(2*Z-X,Y)-Z
    return None


def main():
    for s in (1,-1):
        for i in reversed(range(8)):
            queue = [(Q(2*i+1,32),Q(1,32),0)]
            count = Counter()
            smallest = 1<<70
            iterations = 0
            while queue:
                x,h,j = queue.pop()
                c = certificate(matrix(s,i,arb(x,h)))
                if c is None:
                    assert j<18,(s,i,x,h)
                    queue.extend((x+v*h/2,h/2,j+1) for v in (-1,1))
                    continue
                count[j] += 1
                smallest = min(c[1],smallest)
                iterations = max(iterations,c[0])
            assert sum(n*2**(18-j) for j,n in count.items())==2**18
            print("sign index leaves depth max_iter floor_gap_1e6",s,i,sum(count.values()),
                  max(count),iterations,smallest*10**6//B**2,flush=True)
    print("PASS all axial positive measures and both signs",flush=True)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("requires active assertions")
    main()
