"""Short rectangular Bernstein certificate for the soft unit ball at k=pi.

Only exact rationals for the polynomial control points. Dyadic enclosures
from check_window_dyadic verify the 20 rounded complex input coefficients.
The adjacent proof gives the infinite-series tail and the trigonometry.
"""
from fractions import Fraction as Q
from math import comb, factorial
from check_window_dyadic import D, polys


def power(i, m, t, a, b):
    """Control t of u**i in the degree m Bernstein basis on [a,b]."""
    return sum(comb(i,j)*a**(i-j)*(b-a)**j*Q(comb(t,j),comb(m,j))
               for j in range(i+1))


def scan(a,b,c,d,tag,coeff):
    radial = [[[sum(z[k]*power(i+1,6,t,a,b) for i,z in enumerate(p))
                for k in (0,1)] for p in coeff] for t in range(7)]
    rows = []
    for n in range(6):
        p = [power(i,5,n,c,d) for i in range(6)]
        leg = [sum(Q((-1)**j * comb(l,j)*comb(2*l-2*j,l), 2**l)*p[l-2*j]
                   for j in range(l//2+1)) for l in range(6)]
        row = []
        for t in range(7):
            u,v = (sum(z[k]*val for z,val in zip(radial[t],leg))/100000 for k in (0,1))
            if tag=="abs":
                h = (1-Q(19,100))**2-u*u-v*v
            elif tag=="cos":
                h = 1-31*(1-2*p[1]+p[2])+u-Q(19,100)
            elif tag=="sin":
                h = v-8*(1-p[1])-Q(19,100)
            row.append(h*10000//1)
        rows.append(row)
    print(a,b,c,d,tag)
    for row in rows:
        print(*row)
    return min(map(min,rows))


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("requires assertions")
    fac = factorial
    sigma = sum(Q(fac(6+p)*fac(2*p),fac(6-p)*fac(p)**2*12**(2*p)) for p in range(7))
    print("sigma6(6)",sigma)
    coeff = [[]]
    for l,p in enumerate(polys[1][1:6],1):
        row = []
        for z in p[1:]:
            z0,z1 = z.x.l*100000//D,z.y.l*100000//D
            assert z.x.h*100000<(z0+1)*D and z.y.h*100000<(z1+1)*D
            row.append((z0,z1))
        coeff.append(row)
        print(l,row)
    x0,x1=Q(2,5),Q(101,200)
    limits = []
    for c,d in [(Q(-1),Q(0)),(Q(0),Q(47,50)),(Q(47,50),Q(1))]:
        limits.append(scan(Q(0),x1 if d<1 else x0,c,d,"abs",coeff))
    limits.append(scan(x0,x1,Q(47,50),Q(49,50),"cos",coeff))
    limits.append(scan(x0,x1,Q(49,50),Q(1),"sin",coeff))
    print("minima",limits)
    assert min(limits)>0 and sigma<Q(25,4)
    print("PASS")
