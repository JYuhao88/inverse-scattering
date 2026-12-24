"""Exact rational cross-check. No Arb, no floats and no mesh sampling.

Convert the Maclaurin polynomial of the entire part to Bernstein form on
[0,32]. Subdivide by the midpoint algorithm in integer arithmetic, split at
all knots of the positive-definite caps, then add their quadratic polynomials.
"""
from fractions import Fraction as Q
from math import comb, factorial, lcm

def require(condition):
    if not condition:
        raise ArithmeticError("exact check failed")

a, phase = Q(3,5), Q(357,800)
caps = {Q(j,8): Q(v,100000) for j,v in enumerate(
        [1217,8248,3563,4611,5474,6005,301], start=5)}
caps[Q(1,2)] = Q(1229471,99000000)
waves = {Q(j,8):Q(v,100000) for j,v in
         [(10,38099),(11,26900),(14,12109),(17,8651),
          (18,588),(20,6292),(21,1548),(28,933)]}
require(min(caps.values())>0 and min(waves.values())>0)
require(sum(2*v/t for t,v in caps.items()) == (1+a*a)/2)
N, R = 350, 32
err = Q(1,10**12)
goal = (Q(4891,20000), Q(99,800), Q(153,1000))

def coefficient(j):
    c = (1,0,-1,0)[(j+1)%4]
    s = (0,1,0,-1)[(j+1)%4]
    # r^j in (e^(-ar)-cos(r)-phase*sin(r))/r + sum v sinc(wr)
    return ((-a)**(j+1) - c - phase*s + s*sum(v*w**j for w,v in waves.items()))/factorial(j+1)

# (N+1)st derivative bound via integral formulas.
der = (1+a**(N+2)+phase+sum(v*w**(N+1) for w,v in waves.items()))/(N+2)
for j in range(3):
    require(der*R**(N+1-j)/factorial(N+1-j)<err)
print("Taylor degree",N,"uniform errors <",err,flush=True)
scaled = [coefficient(i)*R**i/comb(N,i) for i in range(N+1)]
den = lcm(*(v.denominator for v in scaled))
y = [v.numerator*(den//v.denominator) for v in scaled]
initial = [sum(comb(j,i)*y[i] for i in range(j+1)) for j in range(N+1)]

def split(z):
    left, right = [], []
    for shift in range(N,-1,-1):
        left.append(z[0]<<shift)
        right.append(z[-1]<<shift)
        z = [v+w for v,w in zip(z,z[1:])]
    return left, right[::-1]

def enclosed(z,den,s,h):
    if any(s<t<s+h for t in caps):
        return False
    active = [(t,v) for t,v in caps.items() if t>=s+h]
    q0 = sum((v*(1-s/t)**2 for t,v in active),Q())
    q1 = sum((-2*v*(1-s/t)*h/t/N for t,v in active),Q())
    q2 = sum((v*(h/t)**2/(N*(N-1)) for t,v in active),Q())
    k = lcm(q0.denominator,q1.denominator,q2.denominator)
    b0,b1,b2 = (int(q*k)*den for q in (q0,q1,q2))
    c = [v*k+b0+j*(b1+(j-1)*b2) for j,v in enumerate(z)]
    factor = Q(1,den*k)
    for j in range(3):
        if max(map(abs,c))*factor+err >= goal[j]:
            return False
        c = [v-u for u,v in zip(c,c[1:])]
        factor *= (N-j)/h
    return True

def verify(z,den,s,h,depth):
    if enclosed(z,den,s,h):
        return 1,h,depth
    require(depth<18)
    p,q = split(z)
    n,u,i = verify(p,den<<N,s,h/2,depth+1)
    m,v,j = verify(q,den<<N,s+h/2,h/2,depth+1)
    return n+m,u+v,max(i,j)

n,width,depth = verify(initial,den,Q(0),Q(R),0)
require(width == R)
print("Bernstein leaf count, covered length, deepest split",n,width,depth)
# For r>=32, write the entire part as H/r, with the first three
# derivatives (starting at order zero) of H bounded by 7/2.
last = Q(0)
for i in range(3):
    require(a**i + 1 + phase + sum(v*w**(i-1) for w,v in waves.items()) < Q(7,2))
    last = (Q(7,2)+i*last)/R
    require(last<goal[i])
print("kernel profile and its first two derivatives enclosed")
C, S, M, B = Q(41,50),Q(129,100),Q(859,1000),Q(371,200)
def P(t):
    return C*(1+C*t+(C*t)**2/3)
require(P(a)<S)
r = Q(11662,10000)
require(1+a*a < r*r and P(r)<B)
t = Q(479,1000)
e0 = sum(t**i/factorial(i) for i in range(12))
e1 = e0+t**12/factorial(12)/(1-t/13)
require(t*e1<a*S and S*S/(2*a*e0)<M)
A, G, D = goal
l = Q(383,1000)
require(l>A*S and l>D*M and (l-A*S)*(l-D*M)>G*G*S*M)
require((1+phase**2)*B*(B+C)<((1-l)*Q(791,200))**2)
# Machin's identity and alternating arctangent bounds.
pi_low = 16*(Q(1,5)-Q(1,3*125)+Q(1,5*3125)-Q(1,7*78125))-Q(4,239)
require(Q(791,200)**3<2*pi_low**3)
print("PASS at k cap <=",C)
