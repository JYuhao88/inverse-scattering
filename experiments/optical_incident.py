"""Round 126. Certified incident-direction comparison, run on DevCloud."""
from fractions import Fraction as F
from flint import arb, ctx
from optical_spread import check, m, M, p, P, q, Q, a, s, h

ctx.prec = 128

def number(r):
    return arb(r.numerator) / r.denominator

def enclosure(x, y):
    return number(x).union(number(y))

# Outside degrees zero through two, the L2 norm of w/m is at most tail.
tail = F(13, 1000)
check((a-m-3*p-5*q)**2 < 7*m*m*tail**2, "angular residual after degree two")
check(P/m < F(3, 8), "relative first eigenvalue")
# Half the weighted second moment of the incident-direction difference.
z = ((1+2*Q/m)/3 + 1-2*p/M)/2
check(z < F(".319") and (1-q/M)/6 < z, "incident-direction variance majorant")
check(F(".235")*(1-F(1,24))**2 > 2*z/3 and
      F(1,3)-F(2,45)/4 > 2*z/3, "near zero through 1/2")
j0 = F(1,7)
j1 = (1+j0)/7
j2 = j0+3*j1/7
check((j0+5*Q*j2/m)**2+(3*P*j1/m)**2 < (F(1,3)-tail)**2,
      "far zone from 7")

c1 = enclosure(3*p/M, 3*P/m)
c2 = enclosure(5*q/M, 5*Q/m)
counts = [0]*21
def bands(t0, dt, u0, du, depth=0):
    # t0 and u0 are left endpoints. j_l(t) and its derivative are
    # bounded by one, by the Legendre integral.
    r = t0 + dt/2
    t = t0.union(t0+dt)
    u = u0.union(u0+du)
    b0 = r.sin()/r
    b1 = (b0-r.cos())/r
    b2 = 3*b1/r-b0
    delta = (-dt/2).union(dt/2)
    b0 += delta
    b1 += delta
    b2 += delta
    # The projected plane wave in degrees >= 3 is at most both 1 and t^3/6.
    err = number(tail)
    if t**3 < 6:
        err *= t**3/6
    error = (-err).union(err)
    re = b0 - c2*b2*(3*u*u-1)/2 + error
    im = c1*b1*u + error
    loss = 2*(1 - re*(t*u).cos()-im*(t*u).sin())/3
    if 1-b0*b0 > loss and 1-re*re-im*im > loss:
        counts[depth] += 1
        return
    if depth >= 20:
        raise ArithmeticError((t, u, re, im, loss))
    dt /= 2
    du /= 2
    for i in (0, 1):
        for j in (0, 1):
            bands(t0+i*dt, dt, u0+j*du, du, depth+1)

for i in range(1, 14):
    bands(arb(i)/2, arb(1)/2, arb(0), arb(1))
print("verified t in [1/2,7], angle cosine in [0,1], boxes by depth", counts)

# u=B/m in [0,1], t=sqrt((1+2u)/3), b=(3+5t)/8.
# Bound max(0,b-2u)^2 + 4u(t-u).
def scalar(n):
    for i in range(n):
        u = arb(i).union(arb(i+1))/n
        t = ((1+2*u)/3).sqrt()
        v = (3+5*t)/8 - 2*u
        positive = arb(0) if v < 0 else v.union(arb(0))
        if not positive*positive+4*u*(t-u) < arb(16)/25:
            return False
    return True

check(scalar(4096), "incident tradeoff < 4/5")
check(a*(a*s*s+F(4,5)*M*s) < (F(5,3)-h)**2, "capacity > 3/5")
