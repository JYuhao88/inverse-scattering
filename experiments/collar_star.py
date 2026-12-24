"""Retest the same released-modulus continuation using starlike boundary circles.
Exploratory float diagnostics only. DevCloud snapshot required.
"""
import collar_joint as cj
import argparse
import numpy as np
from functools import lru_cache
from joint_torus import guard as original_guard


@lru_cache(None)
def geometry_grid(d):
    n = 1024
    mode = np.r_[1, np.arange(1-d, 0), np.arange(2, d+2)]
    return mode, np.exp((2j*np.pi/n)*np.arange(n)[:, None]*mode)


def starlike(z, ell):
    if z[2] <= 0:
        return -1., -1.
    m, E = geometry_grid(len(z)//4)
    delta = np.pi/len(E)
    c = np.r_[z[2], z[3::2]+1j*z[4::2]]
    origin_gaps = []
    lower = []
    upper = []
    for t in (0., 2.):
        b = c*np.exp((t*m-2*np.maximum(m-1, 0))*ell)
        f, L = E@b, E@(b*m)
        first = np.sum(abs(b*m))
        # Angular derivative of Re(L conj(f)); the L conj(L) term is imaginary.
        margin = delta*np.sum(abs(b*m*m))*np.sum(abs(b))
        origin_gaps.append((np.min((L*f.conj()).real)-margin)/np.sum(abs(b)))
        lower.append(np.min(abs(f))-delta*first)
        upper.append(np.max(abs(f))+delta*first)
        # remove the dominant winding and bound the Lipschitz constant
        g = f*E[:, 0].conj()
        if np.min(g.real)-delta*np.sum(abs((m-1)*b)) <= 0:
            return -1., -1.
    return min(*origin_gaps, lower[1]-upper[0]), z[0]-upper[1]


def report(tag, a):
    cj_report(tag, a)
    if tag == "refined":
        z, ell, _ = cj.unpack(a.x, par)
        print("old_guard", *original_guard(z, ell))


if __name__ == "__main__":
    cj_report = cj.report
    cj.report = report
    cj.guard = starlike
    parser = argparse.ArgumentParser()
    for name, val in dict(n=72, steps=88, m=9, d=6, count=80, degree=48, R=22., limit=160).items():
        parser.add_argument("--"+name, type=type(val), default=val)
    par = parser.parse_args()
    cj.run(par)
