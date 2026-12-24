"""Rigorous interval certificate of the auxiliary 3D Yukawa kernel.
Uses uniform third derivatives on every piece plus analytic bounds at infinity.
All input coefficients are exact rationals. No floating-point values enter.
"""
from fractions import Fraction as F
from flint import arb, ctx

ctx.prec = 128


def num(t):
    t = F(t)
    return arb(t.numerator) / t.denominator


def check(prop, message):
    if not prop:
        raise ArithmeticError(message)


nu, alpha = F(3, 5), F(357, 800)
L = [F(i, 8) for i in range(4, 12)]
a = [F(i, 100000) for i in (0, 1217, 8248, 3563, 4611, 5474, 6005, 301)]
a[0] = L[0]*((1+nu*nu)/4 - sum(b/l for b,l in zip(a,L)))
omega = [F(i, 8) for i in (10,11,14,17,18,20,21,28)]
p = [F(i, 100000) for i in (38099,26900,12109,8651,588,6292,1548,933)]
check(all(b > 0 for b in a+p), "weights")
check(sum(2*b/l for b,l in zip(a,L)) == (1+nu*nu)/2, "derivative at zero")
print("nu, alpha, a0", nu, alpha, a[0])
T = (nu**4 + 1 + alpha + sum(b*w**3 for b,w in zip(p,omega))) / 4
M = 1024
R = 40
h = F(1, 2*M)
mx = [arb(0) for _ in range(3)]
check(all((l*M).denominator == 1 for l in L), "knots aligned")
q, z = num(nu), num(alpha)
sincs = [(num(w), num(b/w)) for w,b in zip(omega,p)]
caps = [(num(l),num(b)) for l,b in zip(L,a)]
for j in range(R*M):
    r = arb(2*j+1)/(2*M)
    ex = (-q*r).exp()
    co, si = r.cos(), r.sin()
    g = ex-co-z*si
    gp = -q*ex+si-z*co
    gpp = q*q*ex+co+z*si
    for w,b in sincs:
        wr = w*r
        bs = b*wr.sin()
        g += bs
        gp += b*w*wr.cos()
        gpp -= bs*w*w
    f = g/r
    fp = (gp-f)/r
    fpp = (gpp-2*fp)/r
    for l,b in caps:
        if r < l:
            u = 1-r/l
            f += b*u*u
            fp -= 2*b*u/l
            fpp += 2*b/(l*l)
        else:
            check(r>l, "ambiguous piece")
    for i,v in enumerate((f,fp,fpp)):
        if not (abs(v) <= mx[i]):
            mx[i] = abs(v).upper()
print("midpoint maxima", *(str(u) for u in mx))
print("third derivative bound", T, num(T))
for i in (2,1,0):
    mx[i] += num(h)*(num(T) if i == 2 else mx[i+1])
print("whole compact interval", *(str(u) for u in mx))
tail = []
for i in range(3):
    b = nu**i+1+alpha+sum(v*w**(i-1) for v,w in zip(p,omega))
    tail.append((b+(i*tail[-1] if i else 0))/R)
print("tail maxima bounded by", *(str(num(u)) for u in tail))
A,B,D = F(24455,100000),F(12375,100000),F(153,1000)
for i,u in enumerate((A,B,D)):
    check(mx[i] < num(u) and tail[i] < u, f"bound {i}")
print("A,B,D",A,B,D)
c = F(41,50)
S,M2,P = F(129,100),F(859,1000),F(1855,1000)
check(c*(1+nu*c+nu*nu*c*c/3) < S, "Yukawa mass")
t = num(F(479,1000))
check(t*t.exp() < num(nu*S), "inverse argument")
check(num(S*S/(2*nu))*(-t).exp() < num(M2), "Yukawa square integral")
b = (1+q*q).sqrt()
check(num(c)*(1+b*num(c)+(b*num(c))**2/3) < num(P), "incident mass")
loss = F(383,1000)
det = (loss-A*S)*(loss-D*M2)-B*B*S*M2
check(loss > A*S and loss > D*M2 and det > 0, "matrix")
upper2 = (1+alpha**2)*P*(P+c)/(1-loss)**2
check(upper2 < F(791,200)**2, "filled set capacity")
check(num(F(791,200))**3 < 2*arb.pi()**3, "volume comparison")
print("S,M2,P,loss", S,M2,P,loss)
print("determinant", det, num(det))
print("squared upper bound",upper2,num(upper2))
print("capacity at most",num(upper2).sqrt(),"< 791/200 < pi*2^(1/3)")
print("PASS")
