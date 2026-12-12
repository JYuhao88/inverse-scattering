"""Exact rational check for the single-box inner polar certificate."""
from fractions import Fraction as Q


class Box:
    def __init__(self, a, b=None):
        self.a = Q(a)
        self.b = Q(a if b is None else b)
        assert self.a <= self.b

    def __add__(self, b):
        b = box(b)
        return Box(self.a+b.a, self.b+b.b)

    __radd__ = __add__

    def __neg__(self):
        return Box(-self.b, -self.a)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __mul__(self, b):
        b = box(b)
        vals = [x*y for x in (self.a,self.b) for y in (b.a,b.b)]
        return Box(min(vals), max(vals))

    __rmul__ = __mul__

    def square(self):
        return Box(0 if self.a <= 0 <= self.b else min(self.a**2,self.b**2),
                   max(self.a**2,self.b**2))

    def inv(self):
        assert self.a > 0
        return Box(1/self.b,1/self.a)

    def __truediv__(self, b):
        return self * box(b).inv()

    def __rtruediv__(self, b):
        return self.inv() * b


def box(a):
    return a if isinstance(a, Box) else Box(a)


def atan_inv(n):
    def term(j):
        return Q((-1)**j, (2*j+1)*n**(2*j+1))
    z = sum(term(j) for j in range(26))
    return Box(z,z+term(26))


K = Box(Q(31415926535897932384626433832794,10**31),
        Q(31415926535897932384626433832796,10**31))
pi_box = 16*atan_inv(5)-4*atan_inv(239)
assert K.a < pi_box.a <= pi_box.b < K.b
m = 22
u = Q(1)
total = 0
for l in range(m):
    total += (2*l+1)*(u+u*u)*2**(l+5)
    if l in (5,10,15,21):
        print("D partial", l, int(total)+1)
        assert total < {5:36200,10:41500,15:41900,21:42000}[l]
    u *= Q(22,7*(2*l+1))
assert 2*45*u*2**27 < Q(2,10**6)
assert 10*(42000*Q(3,8)**25+Q(2,10**6)) < Q(4,10**5)

d = [(Box(0),Box(1)), (Box(1),1/K)]
cols = []
vs = []
k2 = K.square()
for l in range(m):
    if l >= 2:
        d.append(tuple(((2*l-1)/K)*d[-1][j]-d[-2][j] for j in range(2)))
    x,y = d[l]
    mag = x.square()+y.square()
    a,b = x,-y
    for _ in range(l+1):
        a,b = -b,a
    a,b = -(2*l+1)*a,-(2*l+1)*b
    cols.append([z/mag for z in (a,b,(-1)**l*a,(-1)**l*b,Box(Q(2*l+1,4)))])
    v = {i:Box(0) for i in (-2,-1,0)}
    v[1] = Box(1)
    for n in range(26):
        v[n+2] = ((l*(l+1)-k2-n*(n-1))*v[n]-2*n*(n+1)*v[n+1]
                  -2*k2*v[n-1]-k2*v[n-2])/((n+1)*(n+2))
    vs.append(v)

table = [
    [18264,18106,99506,-72105,-6492],
    [-4181,-1843,-10614,-5478,-6541],
    [249,858,479,212,1198],
    [-41,-276,-236,300,-191],
    [0,58,45,-62,42],
    [3,-12,-4,13,-9],
    [-1,2,0,-3,2],
    [0,0,0,1,0],
] + [[0]*5]*17
normal = [5844,-3538,-17476,66035,30455]
for j in range(-1,25):
    targets = table[j] if j >= 0 else normal
    for i,z in enumerate(targets):
        value = 10000*sum(cols[l][i]*(1 if j < 0 else vs[l][j+3]*Q(3,20)**j)
                          for l in range(m))
        assert z-1 < value.a <= value.b < z+1, (i,j)
    print("checked row",j,targets)
print("PASS exact interval table and Cauchy majorants")
