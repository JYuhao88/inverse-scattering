"""Round 313. Simultaneously compare both directional operators to one deficit.
Arb for the compact radial/angle range, exact integers for the final 3D cover.
Angles use probability area. Inputs from rounds 126, 127, 312.
"""
from fractions import Fraction as Q
from math import isqrt
from flint import arb, ctx
from optical_spread import m, M, p, P, q, Q as Q2, a

ctx.prec = 128


def check(test, msg):
    if not test:
        raise ArithmeticError(msg)


def num(x):
    return arb(x.numerator) / x.denominator


tail = Q(".013")
check((a-m-3*p-5*q)**2 < 7*m*m*tail**2, "Legendre tail")
A = num(3*p/M).union(num(3*P/m))
B = num(5*q/M).union(num(5*Q2/m))
# For r >= 7 the modulus of phi_1 is <= 1/3.
j0 = Q(1,7)
j1 = (1+j0)/7
j2 = j0+3*j1/7
check((j0+5*Q2*j2/m)**2+(3*P*j1/m)**2 < (Q(1,3)-tail)**2, "r>=7")
check(Q(4,9) < Q(".17")+2*Q(".157"), "far remainder")
# For 0 <= r <= .25, 1 - Re(exp(-id.xi) phi_1) <= 2r^2.
check(Q(2,16) < Q(".17"), "near zero")
stats = [0]*19


def angular(r0, dr, t0, dt, cap, level=0):
    # All base points and side lengths are exact dyadics.
    r = r0+dr/2
    rad = r0.union(r0+dr)
    t = t0.union(t0+dt)
    j = r.sin()/r
    h = (j-r.cos())/r
    l = 3*h/r-j
    # |j_i'| <= 1, by the Legendre integral.
    step = (-dr/2).union(dr/2)
    j += step
    h += step
    l += step
    # Complete the square before adding the complex disc error.
    # |phi|^2 - Re(exp(-i r t) phi) = |phi - exp(i r t)/2|^2 - 1/4.
    re = j-B*l*(3*t*t-1)/2 - (rad*t).cos()/2
    im = A*h*t - (rad*t).sin()/2
    if (abs(re)**2+abs(im)**2) < ((num(cap+Q(1,4))).sqrt()-num(tail))**2:
        stats[level] += 1
        return
    check(level < 18, ("angular",r0,dr,t0,dt,cap))
    for i in (0,1):
        for j in (0,1):
            angular(r0+i*dr/2,dr/2,t0+j*dt/2,dt/2,cap,level+1)


for i in range(1,28):
    cap = Q(".17") if i < 13 else Q(".41")
    angular(arb(i)/4,arb(1)/4,arb(0),arb(1),cap)
check(sum(c*4**(18-i) for i,c in enumerate(stats)) == 27*4**18,"angular cover")
print("angular boxes by depth", stats, flush=True)


def up(p):
    return isqrt(p)+1


n = 1<<22
scale = n*n
counts = [0]*23
s = Q(".252")
base, target, capacity = Q("1.0232"), Q(".600"), Q(".616")
check((base+target)*capacity < 1, "capacity")
check(s*a < Q(".61")*m and P < Q(".368")*m, "ratios")


def scale_up(q):
    return 1+q.numerator*scale//q.denominator


principal = scale_up(a*a*s*s)
factor = scale_up(a*M*s)
extra = scale_up(Q(".046")*s)
bound = target.numerator*scale//target.denominator


def cover(u,x,d,side,depth):
    # d denotes the expected deficit, not the incident direction.
    U,X,D = u+side,x+side,d+side
    tau = min(n,up((scale+2*U*n)//3),up((U+2*D)*n+17*scale//100))
    Z = min(n,up((U+6*D)*n))
    first = -u*x+up(U*(tau-u)*(scale-x*x))
    # On [0,Z] split z into 16 fixed strata; only visit those needed.
    def enough(f):
        value = up(principal*scale+factor*max(0,f))+(extra*X//n+1)-d*n
        return value <= bound
    def stripe(lo,hi):
        diagonal = (368*n+632*hi)*X//1000+1
        # The .880 and 1.092 slopes are certified in optical_joint.py.
        q0 = min(2420*n,2500*n-880*lo,2600*n-1092*lo)
        second = up(252*q0*U*X*n//1000000)
        return enough(diagonal + 2*min(first,second))
    if stripe(0,Z) or all(stripe(i,min(i+n//16,Z)) for i in range(0,Z,n//16)):
        counts[depth] += 1
        return
    check(side>1, ("joint",u,x,d,side,n))
    half = side//2
    for i in (u,u+half):
        for j in (x,x+half):
            for l in (d,d+half):
                cover(i,j,l,half,depth+1)


cover(0,0,0,n,0)
check(sum(c*8**(22-i) for i,c in enumerate(counts)) == 8**22,"joint cover")
print("joint boxes by depth",counts, flush=True)
print("total",sum(counts),"energy <=",base+target,"capacity >",capacity)
