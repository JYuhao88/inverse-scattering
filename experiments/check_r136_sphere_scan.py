"""Floating reconnaissance of the normalized continued ball trace, not a proof."""
import numpy as np
from scipy.optimize import brentq, root
from scipy.special import spherical_jn as j, spherical_yn as y
from numpy.polynomial.legendre import legval

R = brentq(lambda r:j(1, r), 4., 5.)
B = brentq(lambda r:j(2, r), 5., 6.)
l = np.arange(46)
js, ys = j(l, R), y(l, R)


def coeff(b):
    h = j(l,b)+1j*y(l,b)
    weight = (2*l+1)*1j**l
    if abs(b-R)<1e-10:
        return weight/ (1j*R**2*h)
    return weight*(js-j(l,b)*(js+1j*ys)/h)/(R-b)


def fun(z):
    b, u = z
    val = legval(u,coeff(b))
    return (val.real,val.imag)


def main():
    print("R, B",R,B)
    bs = np.linspace(R,B,801)
    ts = np.linspace(-1.,1.,2401)
    v = legval(ts,np.array([coeff(b) for b in bs]).T)
    am, tm = np.unravel_index(np.abs(v).argmin(),v.shape)
    print("grid min",abs(v[am,tm]),bs[am],ts[tm])
    def changing(s):
        s = (s>=0).astype(int)
        m = s[1:,1:]+s[:-1,1:]+s[1:,:-1]+s[:-1,:-1]
        return (m>0)&(m<4)
    cells=np.nonzero(changing(v.real)&changing(v.imag))
    sols=[]
    for i,h in zip(*cells):
        res = root(fun, (bs[i],ts[h]),tol=1e-12)
        b,u=res.x
        if R<=b<=B and abs(u)<=1 and np.linalg.norm(res.fun)<1e-10:
            if not any(np.linalg.norm(res.x-z)<1e-7 for z in sols):
                print("root",repr(b),repr(u),res.fun)
                sols.append(res.x)
    print("candidate cells",len(cells[0]),"roots",len(sols))
    for b in (R,B):
        vals=np.abs(legval(ts,coeff(b)))
        h=vals.argmin()
        print("boundary",b,ts[h],vals[h])


if __name__ == "__main__":
    main()
