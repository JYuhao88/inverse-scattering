"""Independent dyadic certificate for the resonant window exterior.

Only the Python standard library.  All intervals have integer endpoints
in units of 2**(-192).  The adjacent proof gives the analytic tails.
A row of the certificate records the exact closed box and the bounds used.
"""
import csv
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial, isqrt
import sys

D = 1 << 192


class I:
    """Closed real enclosure. Multiplication and inversion round outwards."""
    __slots__ = ("l", "h")

    def __init__(self, l, h):
        assert type(l) is int and type(h) is int and l <= h
        self.l, self.h = l, h

    def __add__(self, other):
        y = scalar(other)
        return I(self.l + y.l, self.h + y.h)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.h, -self.l)

    def __sub__(self, y):
        return self + (-y)

    def __rsub__(self, y):
        return -self + y

    def __mul__(self, other):
        y = scalar(other)
        p = (self.l*y.l, self.l*y.h, self.h*y.l, self.h*y.h)
        return I(min(p)//D, -(-max(p)//D))

    __rmul__ = __mul__

    def inv(self):
        assert self.l > 0
        return I(D*D//self.h, -(-D*D//self.l))

    def __truediv__(self, y):
        return self * scalar(y).inv()

    def __rtruediv__(self, y):
        return self.inv() * y

    def sq(self):
        a, b = self.l**2, self.h**2
        return I(0 if self.l <= 0 <= self.h else min(a,b)//D, -(-max(a,b)//D))

    def sqrt(self):
        assert self.l >= 0
        return I(isqrt(self.l*D), isqrt(self.h*D)+1)


def scalar(t):
    if isinstance(t,I):
        return t
    if type(t) is int:
        return I(t*D,t*D)
    assert isinstance(t,Q)
    return I(t.numerator*D//t.denominator, -(-t.numerator*D//t.denominator))


def sym(t):
    b = scalar(t).h
    return I(-b,b)


class Z:
    __slots__ = ("x","y")

    def __init__(self,x=0,y=0):
        self.x, self.y = scalar(x), scalar(y)

    def __add__(self, v):
        if isinstance(v,Z):
            return Z(self.x+v.x,self.y+v.y)
        return Z(self.x+v,self.y)

    __radd__ = __add__

    def __neg__(self):
        return Z(-self.x,-self.y)

    def __sub__(self, v):
        return self + (-v)

    def __mul__(self, v):
        if isinstance(v,Z):
            return Z(self.x*v.x-self.y*v.y,self.y*v.x+self.x*v.y)
        return Z(self.x*v,self.y*v)

    __rmul__ = __mul__

    def sq(self):
        return self.x.sq()+self.y.sq()

    def __abs__(self):
        return self.sq().sqrt()

    def inv(self):
        return Z(self.x,-self.y) * self.sq().inv()

    def widen(self,t):
        return self+Z(sym(t),sym(t))


def atan_inv(n):
    a = sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(52))
    return scalar(a)+I(0,scalar(Q(1,105*n**105)).h)


K = 16*atan_inv(5)-4*atan_inv(239)
assert 3*D < K.l and 7*K.h < 22*D
# exp(2*pi) < exp(44/7) < 537 (geometric series after degree 60).
r0 = Q(44,7)
assert sum(r0**j/factorial(j) for j in range(61))+2*r0**61/factorial(61) < 537
ii = Z(0,1)
N, L = 44,24
ep = scalar(Q(1200*(N+1),2**N))/(4*K)
assert 537*(2*N+4) < 1200*(N+1)
q = {s:Z() for s in (1,-1)}
T = scalar(0)
polys = {s:[] for s in (1,0,-1)}
C = scalar(1)
for l in range(N):
    z = [Z(1)]*(l+1)
    for j in range(l,0,-1):
        z[j-1] = z[j]*(-ii)*(K*Q(2*j,(l+j)*(l-j+1)))
    z1 = sum(z,Z())
    w = z1.inv()*(2*l+1)
    p = [Z()]+[w*a for a in z]
    polys[0].append([a*(4*K).inv() for a in p])
    if l<L:
        T += (2*l+1)/(4*C.sq()*z1.sq())
        jval = -C*z1.y/K
        for sign in (1,-1):
            phase = [Z(1),ii,Z(-1),-ii][(l*sign)%4]
            q[sign] -= phase*w*C.inv()
            polys[sign].append([a*phase*jval for a in p])
        C *= (2*l+1)/K
assert C.l > D and 8*4*(L+2)<(2*L+1)*(L+1)
ef = 1000*(L+1)/C
T += sym(ef)
for sign in (1,-1):
    q[sign] = q[sign].widen(ef)
assert T.l > 3*D


def horner(p,x):
    out = p[-1]
    for a in reversed(p[:-1]):
        out = out*x+a
    return out


abscoef = {b:[[abs(a) for a in p] for p in polys[b]] for b in polys}


@lru_cache(maxsize=2048)
def legendre(center):
    y = scalar(center)
    h, d = [scalar(1),y], [scalar(0),scalar(1)]
    for l in range(1,N-1):
        h.append(((2*l+1)*y*h[l]-l*h[l-1])/(l+1))
        d.append(((2*l+1)*(h[l]+y*d[l])-l*d[l-1])/(l+1))
    return h,d


@lru_cache(maxsize=1500)
def radial(b,center,half):
    x,dx = scalar(center),scalar(half)
    a,da = [],[]
    err0,err1,err2 = scalar(0),scalar(0),scalar(0)
    for l,p in enumerate(polys[b]):
        u = horner(p,x)
        v = horner([p[j]*j for j in range(1,len(p))],x)
        a.append(u)
        da.append(v)
        if l>0:
            err0 += horner([abscoef[b][l][j]*(j*(j-1)) for j in range(2,len(p))],x+dx)
        err1 += abs(v)*(l*(l+1)//2)
        err2 += abs(u)*((l-1)*l*(l+1)*(l+2)//8)
    return a,da,err0*dx.sq()/2+(ef if b else ep),err1*dx,err2/2


def channel(b,x,dx,y,dy):
    a,da,u,v,w = radial(b,x,dx)
    val,der = legendre(y)
    # Taylor first in x at the true angle, then in angle at x center.
    f = sum((a[l]*val[l] for l in range(len(a))), Z())
    fx = sum((da[l]*val[l] for l in range(len(a))), Z())
    fy = sum((a[l]*der[l] for l in range(len(a))), Z())
    return (f+fx*sym(dx)+fy*sym(dy)).widen(u+(v+w*dy)*dy)


def phase_box(s,x,dx,y,dy):
    # Use exp(i pi t) at the center.  Reduce t by an even integer.
    t = (s*y-1)/x
    a = ii*(K*(t-2*((t+1)//2)))
    v = Z(1)
    for j in range(64,0,-1):
        v = Z(1)+a*v*Q(1,j)
    error = K*((dy+abs(t)*dx)/(x-dx))+Q(4**65,factorial(65))
    return (-v).widen(error)


def far_upper(b):
    return sum((horner(p,scalar(Q(1,16))) for p in abscoef[b]),scalar(0))+(ef if b else ep)


def run(out):
    out.writerow(["sigma","x_min","x_max","eta_min","eta_max","test",
                  "lower_floor_1e6","T_lower_D","delta_norm2_lower_D","C_norm2_upper_D"])
    for s in (1,-1):
        f = 1-far_upper(s)
        g = T*f-abs(q[s])*far_upper(0)
        h = (f*g).l
        assert f.l>0 and g.l>0 and h*10>D
        print("far",s,"floor 1e6",h*10**6//D)
        out.writerow([s,0,"1/16",-1,1,"far",h*10**6//D,"","",""])
        # Check strict lower bounds > 1/10, with a 1/1000 safety margin.
        cells = [(Q(1,16),Q(1,2),Q(-1),Q(1),0)]
        area,low,count = Q(0),D*10,0
        while cells:
            xl,xr,yl,yr,j = cells.pop()
            x,dx,y,dy = (xl+xr)/2,(xr-xl)/2,(yl+yr)/2,(yr-yl)/2
            col = channel(0,x,dx,y,dy)
            ball = channel(s,x,dx,y,dy)
            center = -ii*col*q[s]*(2*T).inv()
            offset = center+ball
            for tag in ("unit","phase"):
                if tag=="unit":
                    t = 1-abs(offset)
                    if t.l<=0:
                        continue
                    size = t.sq()
                else:
                    size = (phase_box(s,x,dx,y,dy)-offset).sq()
                gap = center.sq()
                h = T.l*(size.l-gap.h)//D
                if 1000*h > 101*D:
                    area += (xr-xl)*(yr-yl)
                    low = min(low,h)
                    count += 1
                    out.writerow([s,xl,xr,yl,yr,tag,h*10**6//D,T.l,size.l,gap.h])
                    break
            else:
                assert j<14,(xl,xr,yl,yr)
                cells.extend((l,r,a,b,j+1) for l,r in ((xl,x),(x,xr)) for a,b in ((yl,y),(y,yr)))
        assert area==Q(7,8)
        print("bounded",s,"floor 1e6",low*10**6//D,"boxes",count,"area",area)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Assertion checking must be enabled")
    with open(sys.argv[1],"w",newline="") as file:
        run(csv.writer(file,lineterminator="\n"))
    print("PASS independent dyadic cover")
