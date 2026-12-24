"""Enclose a meridian spectral obstruction for the exact decimal Laurent maps.

Run only via experiments/run_remote.py. Floating eigenvectors select two
dyadic trial functions. All decisive inequalities are recomputed in Arb.
"""
import argparse
import json
from pathlib import Path
import numpy as np
from scipy import special, linalg
from flint import arb, acb, arb_mat, ctx

ROOT = Path(__file__).resolve().parent/"devcloud"/"joint-1407"
ctx.prec = 160
PI = arb.pi()
BITS = 40


def example(run, index):
    file, = ROOT.glob("*-"+run+".txt")
    rows = [s[len("endpoint "):] for s in file.read_text().splitlines()
            if s.startswith("endpoint ")]
    d = json.loads(rows[index], parse_float=str)
    z = list(map(arb, d["z"]))
    ell = arb(d["ell"])
    degree = len(z)//4
    assert len(z) == 4*degree+1 and z[2]>0 and ell>0
    j = list(range(-degree, -1))+list(range(1, degree+1))
    f = {0: acb(z[0], z[1]), 1: acb(z[2])}
    for k, u, v in zip(j, z[3::2], z[4::2], strict=True):
        f[1+k] = acb(u, v)*(-2*ell*max(k, 0)).exp()
    return f, ell


def envelope(f, low, high):
    c = [(abs(i), abs(a)*((low if i<0 else high)*i).exp())
         for i, a in f.items() if i]
    return sum(y for i,y in c), sum(i*y for i,y in c)


def geometry(f, ell):
    rho = f[0].real-envelope(f, arb(0), 2*ell)[0]
    lower = f[1].real-sum(abs(i)*abs(a)*(2*ell*max(i-1, 0)).exp()
                           for i,a in f.items() if i not in (0,1))
    print("injectivity", lower, "double rho", rho)
    assert lower>0 and rho>0


def lower_four(f, ell, L=20):
    # Radial majorant P=sum c_i e^(i u), where i is an integer index.
    rho = f[0].real-envelope(f, arb(0), ell)[0]
    assert rho>0
    C = 1+1/(4*rho**2)
    c = {}
    for i,a in f.items():
        for j,b in f.items():
            if i*j:
                c[i+j] = c.get(i+j, arb(0))+C*abs(i*j)*abs(a)*abs(b)
    top = sum(a*(max(i, 0)*ell).exp() for i,a in c.items())
    radial2 = (2*PI/ell)**2-top
    assert radial2>0
    def moment(m):
        ans = arb(0)
        for i,a in c.items():
            if i == 0:
                ans += a*int(m==0)
            else:
                t = i*ell
                ans += a*t*((-1)**m*t.exp()-1)/(t*t+(m*PI)**2)
        return ans
    v = [moment(m) for m in range(2*L+1)]
    tail = ((L+1)*PI/ell)**2+4-top
    assert tail>0
    penalty = top**2/tail
    a = [[((i*PI/ell)**2+4-penalty if i==j else 0)-v[abs(i-j)]+v[i+j]
           for j in range(1,L+1)] for i in range(1,L+1)]
    print("upper P", top, "radial 2 lower", radial2, "penalty", penalty)
    for k in range(L):
        pivot = a[k][k]
        if k == 0 or k == L-1:
            print("LDL", k+1, pivot)
        assert pivot>0, (k, pivot)
        for i in range(k+1,L):
            h = a[i][k]/pivot
            for j in range(k+1,L):
                a[i][j] -= h*a[k][j]
    print("fourth strictly positive")


def trials(f, ell, L, M):
    # No numerical premise: this can return any two real dyadic arrays.
    x, w = special.roots_legendre(40)
    e = float(ell)
    t = 2*np.pi*np.arange(80)/80
    n = np.arange(1,L+1)
    m = np.arange(1,M+1)
    ph = t[:, None]*m
    angular = np.column_stack([np.ones(len(t)), np.sqrt(2)*np.cos(ph),
                               np.sqrt(2)*np.sin(ph)])
    A = np.diag(((np.pi*n[:, None]/e)**2+np.r_[0,m,m]**2).ravel())
    for s,v in zip((1+x)/2,w):
        W = np.exp(e*s+1j*t)
        R = sum(complex(a)*W**i for i,a in f.items()).real
        D = sum(i*complex(a)*W**i for i,a in f.items())
        B = abs(D)**2*(1+.25/R**2)
        H = angular.T@(B[:, None]*angular)/len(t)
        r = np.sin(n*np.pi*s)
        A -= v*np.kron(np.outer(r,r),H)
    val, col = linalg.eigh(A, subset_by_index=(0,1))
    print("heuristic eigenvalues", val)
    return [np.rint(col[:,i].reshape(L,-1)*2**BITS).astype(np.int64)
            for i in range(2)]


def upper_two(f, ell, L=14, M=12, N=128, K=160):
    c = trials(f, ell, L, M)
    assert all(np.max(abs(x)) < 2**(BITS+1) for x in c)
    assert all(-2**(BITS+1)<int(v)<2**(BITS+1) for a in c for v in a.flat)
    # Potential integral with normalized measures dx/2 and dtheta/(2*pi).
    # The radial complex x disk has radius 2. Angular strip test keeps x real.
    def bound(low, high, amp):
        a, b = envelope(f, low, high)
        rho = f[0].real-a
        assert rho>0, rho
        return b**2*(1+1/(4*rho**2))*(4*L*(2*M+1)*amp.exp())**2
    mr = bound(-ell/2, 3*ell/2, L*PI)
    delta = arb("0.45")
    ma = bound(-delta, ell+delta, M*delta)
    error = 4*mr/(arb(2)**(2*N)) + 2*ma/((delta*K).exp()-1)
    print("quadrature entry error", error)
    assert error<arb("1e-10")
    g = [arb.legendre_p_root(N, j, weight=True) for j in range(N)]
    x = [(1+s)/2 for s,wt in g]
    h = [wt/(2*K) for s,wt in g]
    rt = arb(2).sqrt()
    rad = arb_mat([[rt*(j*PI*s).sin() for j in range(1,L+1)] for s in x])
    angle = [2*PI*i/K for i in range(K)]
    ang = arb_mat([[arb(1)]*K]+[[rt*(j*t).cos() for t in angle] for j in range(1,M+1)]
                  +[[rt*(j*t).sin() for t in angle] for j in range(1,M+1)])
    A = [rad*arb_mat([[arb(int(u))/(2**BITS) for u in row] for row in a])*ang for a in c]
    m = list(f)
    X = arb_mat([[(s*ell*i).exp() for i in m] for s in x])
    def coeff(j):
        z = [(acb(0, t*j).exp()*f[j]) for t in angle]
        return [a.real for a in z], [j*a.real for a in z], [j*a.imag for a in z]
    R, D, E = [X*arb_mat(list(col)) for col in zip(*[coeff(j) for j in m])]

    V = [[h[i]*(D[i,j]**2+E[i,j]**2)*(1+1/(4*R[i,j]**2))
          for j in range(K)] for i in range(N)]
    def form(a,b):
        kform = sum(int(c[a][i,j])*int(c[b][i,j])*
                    (((i+1)*PI/ell)**2 + freq**2)
                    for i in range(L) for j,freq in enumerate(
                        [0]+list(range(1,M+1))*2))/(arb(2)**(2*BITS))
        pot = sum(V[i][j]*A[a][i,j]*A[b][i,j] for i in range(N) for j in range(K))
        return kform-pot+arb(0,error)
    p,q,r = form(0,0),form(0,1),form(1,1)
    print("forms", p, q, r, "det", p*r-q*q)
    assert p<0 and p*r-q*q>0
    print("second strictly negative")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("suffix")
    ap.add_argument("indices", nargs="+", type=int)
    args = ap.parse_args()
    for idx in args.indices:
        print("record", args.suffix, idx)
        f, ell = example(args.suffix, idx)
        geometry(f, ell)
        lower_four(f, ell)
        upper_two(f, ell)
        print("certified nullity at most one")
