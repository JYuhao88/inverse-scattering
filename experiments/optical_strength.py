"""Round 126, section 6. Optical strength and the angular density of v.

Independent rational certificate with dyadic boxes and integer square roots.
The angular moment intervals are the outputs in optical_incident.py.
"""
from fractions import Fraction as F
from math import isqrt

def check(test, name):
    if not test:
        raise ArithmeticError(name)
    print("verified", name, flush=True)

m, M = F(".6660"), F(".6661")
P, Q = F(".2446"), F(".0377")
a, s = F("1.61"), 1/F("3.958")
check(P/m < F(".368") and a/m < F("2.42"), "two ratios")
check((3*P**2+5*Q**2)/m**2+F(".013")**2 < F(".65")**2, "angular variance")
check(s < F(".253") and a*s/m < F(".611"), "source strength")

# For [u0,u1], [x0,x1], [z0,z1], all endpoints use scale n.
# Here z=min(t,rho), t=sqrt((1+2u)/3), rho=||v||_1^2 / ||v||_2^2.
# Products in both majorants are compared on scale n^2.
n = 1 << 24
def sqrt_up(p):
    return isqrt(p)+1

def certify(target, improved):
    counts = [0]*25
    def box(u, x, z, l, depth):
        U, X = u+l, x+l
        t = min(n, sqrt_up((n*n+2*n*U)//3))
        if improved and z > t:
            return
        Z = min(z+l,t) if improved else t
        diagonal = (368*n+632*Z)*X//1000 + 1
        first = diagonal - 2*u*x + 2*sqrt_up(U*(t-u)*(n*n-x*x))
        if first*1000 <= target*n*n:
            counts[depth] += 1
            return
        rate = 611*n
        if improved:
            rate = min(rate, (253*(3720*n-2395*z))//1000 + 1)
        second = diagonal + 2*sqrt_up(rate*U*X*n//1000)
        if second*1000 <= target*n*n:
            counts[depth] += 1
            return
        if l == 1:
            raise ArithmeticError((target, u/n, x/n, z/n))
        l //= 2
        for i in (u, u+l):
            for j in (x, x+l):
                for k in ((z,z+l) if improved else (0,)):
                    box(i, j, k, l, depth+1)
    box(0,0,0,n,0)
    print("verified", target, "/1000, boxes by depth", counts, flush=True)

certify(761, False)
certify(756, True)
check(a*(a*s*s+F(".756")*M*s) < (F(250,151)-F("1.047"))**2,
      "capacity > 151/250")
