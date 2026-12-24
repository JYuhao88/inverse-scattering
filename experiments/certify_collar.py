"""Interval exclusion in the complete axisymmetric Dirichlet chamber.
The exact inputs are the decimal Laurent/ell entries of 'point' in the receipts.
For the infinite-dimensional bound see spectrum-1439.md. DevCloud only.
"""
import os
for key in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[key] = "1"
from pathlib import Path
from math import comb
from flint import arb as A, acb as C, acb_poly, acb_mat, ctx
import numpy as np
import argparse

ctx.prec = 192
root = Path(__file__).parent / "devcloud/collar-1439"


def data(name, d, index):
    src, = root.glob("*"+name+".txt")
    row = [s for s in src.read_text().splitlines() if s.startswith("point ")][index]
    z = [A(a.strip()) for a in row[7:-1].split(",")[:4*d+1]]
    R, ell, base = z[:3]
    assert ell > 0 and base > 0
    modes = list(range(1-d, 0))+list(range(2, d+2))
    f = {1: C(base)}
    for m, a, b in zip(modes, z[3::2], z[4::2]):
        f[m] = C(a, b)*(-2*max(m-1, 0)*ell).exp()
    guard = base-sum(abs(m*f[m])*(max(m-1, 0)*ell).exp() for m in modes)
    size = sum(abs(v)*(max(m, 0)*ell).exp() for m, v in f.items())
    grad = sum(abs(m*v)*(max(m, 0)*ell).exp() for m, v in f.items())
    print(src.name, "guard", guard, "axis", R-size, "q", size/R, flush=True)
    assert R > size
    for radius in (A(0), 2*ell):
        b = {m: v*(m*radius).exp() for m, v in f.items()}
        n = 2048
        half = A.pi()/n
        loss = half*sum(abs(m*m*v) for m, v in b.items())*sum(abs(v) for v in b.values())
        drift = half*sum(abs((m-1)*v) for m, v in b.items())
        assert R > sum(abs(v) for v in b.values())
        lower, wind = [], []
        for j in range(n):
            w = C(0, 2*j*half).exp()
            values = [v*w**m for m, v in b.items()]
            val = sum(values)
            der = sum(m*v for m, v in zip(b, values))
            lower.append(((der*val.conjugate()).real-loss).lower())
            wind.append(((val*w.conjugate()).real-drift).lower())
        print("annulus", radius, "angular", min(lower), "winding", min(wind), flush=True)
        assert min(lower) > 0 and min(wind) > 0
    return R, ell, f, size/R, grad


def expand(f, power, d, R, T, M):
    # Sum of c_pq w^p bar(w)^q, retaining all angular differences <= 2M.
    U = acb_poly([f.get(j, C(0))/(2*R) for j in range(1-d, d+2)])
    L = acb_poly([j*f.get(j, C(0)) for j in range(1-d, d+2)])
    g = L**power
    arrays = []
    for i in range(T+1):
        arrays.append(dict(enumerate(g.coeffs(), (1-d)*(power+i))))
        g = g*U
    coeff = {}
    c = 1/(4*R**2)
    for n in range(T+1):
        a = c*power*(n+1)
        if power == 2:
            a += c*c*comb(n+3, 3)
        a *= (-1)**n
        if n == 0:
            a += 1
        for i in range(n+1):
            b = a*comb(n, i)
            y = arrays[n-i]
            lo, hi = min(y), max(y)
            for p, v in arrays[i].items():
                t = b*v
                for q in range(max(p-2*M, lo), min(p, hi)+1):
                    key = (p-q, p+q)
                    coeff[key] = coeff.get(key, C(0))+t*y[q].conjugate()
    return coeff


def tail(R, q, grad, T, power):
    c = 1/(4*R**2)
    n = T+1
    a = power*c*(n+1)
    if power == 2:
        a += c*c*comb(n+3, 3)
    ratio = q*(n+4)/(n+1)
    assert ratio < 1
    return grad**(2*power)*a*q**n/(1-ratio)


def potential(R, ell, f, q, grad, d, M, N, T, modes, power):
    err = tail(R, q, grad, T, power)
    print("power", power, "degree", T, "uniform error", err, flush=True)
    coeff = expand(f, power, d, R, T, M)
    integ = [[C(0) for _ in range(2*N+1)] for _ in range(2*M+1)]
    for (m, s), val in coeff.items():
        if s == 0:
            integ[m][0] += val
        else:
            t = s*ell
            E = t.exp()
            for k in range(2*N+1):
                integ[m][k] += val*t*((-1)**k*E-1)/(t*t+(k*A.pi())**2)
    def entry(n, a, k, b):
        r = integ[abs(a-b)]
        v = r[abs(n-k)]-r[n+k]
        if a < b:
            v = v.conjugate()
        e = A(0, 2*err.upper())
        return v+C(e, e)
    return acb_mat([[entry(*i, *j) for j in modes] for i in modes])


def inertia_test(B, negative):
    n = B.nrows()
    centre = np.array([[complex(B[i, j]) for j in range(n)] for i in range(n)])
    val, vec = np.linalg.eigh(centre)
    print("centre only", val[:4], flush=True)
    if negative:
        vec = vec[:, :2]
    else:
        vec = vec[:, 2:]
    U = acb_mat([[C(A(x.real.item()), A(x.imag.item())) for x in row] for row in vec])
    V = acb_mat([[U[i, j].conjugate() for i in range(n)] for j in range(U.ncols())])
    G = V*(B*U)
    sign = -1 if negative else 1
    bound = min((sign*G[i, i].real-sum(abs(G[i, j]) for j in range(G.ncols())
                                     if i != j)).lower() for i in range(G.ncols()))
    print("negative" if negative else "positive", G.ncols(), "directions, margin", bound,
          flush=True)
    return bound > 0


def run(name, d, index, M, N, T):
    R, ell, f, q, grad = data(name, d, index)
    modes = [(n, m) for n in range(1, N+1) for m in range(-M, M+1)]
    pi2 = (A.pi()/ell)**2
    high = min(((N+1)**2*pi2).lower(), (pi2+(M+1)**2).lower())
    upper = grad**2*(1+1/(4*(R-q*R)**2))
    gap = A("0.0000001")
    tau = (high-upper-gap).lower()
    print("M N", M, N, "Bmax", upper, "tau", tau, flush=True)
    assert tau > 0
    B, E = (potential(R, ell, f, q, grad, d, M, N, T, modes, i) for i in (1, 2))
    L = -B
    for j, (n, m) in enumerate(modes):
        L[j, j] += n*n*pi2+m*m+gap
    a = inertia_test(L, True)
    for j in range(len(modes)):
        L[j, j] -= 2*gap
    b = inertia_test(L-(E-B*B)*C(1/tau), False)
    print(name, index, "certified", a, b, "gap", gap, flush=True)
    return a and b


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("names", nargs="+")
    p.add_argument("--M", type=int, default=13)
    p.add_argument("--N", type=int, default=12)
    p.add_argument("--T", type=int, default=30)
    p.add_argument("--d", type=int, default=6)
    p.add_argument("--index", type=int, default=-1)
    par = p.parse_args()
    ok = [run(s, par.d, par.index, par.M, par.N, par.T) for s in par.names]
    if not all(ok):
        print("inconclusive")
