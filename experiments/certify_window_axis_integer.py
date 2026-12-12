"""Integer certificate: the two polar Jacobian signs for r>=23/20.

Uses only Python integers and FLINT integer polynomials. Degree and
coefficient blocks are fixed. No floating point or interval library.
"""
from fractions import Fraction as Q
from math import factorial
from flint import fmpz_poly as Poly

D = 10**100
K = int("314159265358979323846264338327950288419716939937510"
        "58209749445923078164062862089986280348253421170679")
N, L = 510, 31
b = Q(20, 23)
x = Poly([0, 1])


def check(test, label):
    if not test:
        raise ArithmeticError(label)


def arctan_box(n):
    a = sum(Q((-1)**j, (2*j+1)*n**(2*j+1)) for j in range(81))
    return a-Q(1, 163*n**163), a


def constants():
    l, u = arctan_box(5)
    a, c = arctan_box(239)
    check(K < D*(16*l-4*c) < D*(16*u-4*a) < K+1, "pi")
    t = Q(22, 7)/b
    check(sum(t**j/factorial(j) for j in range(31)) + 2*t**31/factorial(31) < 38,
          "exponential")
    rp = b*Q((N+2)**3,(N+1)**3)
    ep = 130*(N+1)**3*b**N/(1-rp)
    cn = Q(factorial(2*L),2**L*factorial(L))*Q(7,22)**L
    ef = 120*(L+1)**3/cn
    check(0 < rp < 1 and ep < Q(16,10**21), "tail P")
    check(4*Q((L+2)**3,(L+1)**3*(2*L+1)) < Q(1,8) and ef < Q(7,10**21),
          "tail F")
    print("pi*10^100 between K and K+1, tails P<16e-21 F<7e-21")


def times_i(a, b, n):
    return ((a,b), (-b,a), (-a,-b), (b,-a))[n%4]


def tables(s):
    # P,Aeta,B,Beta all scaled by D. Exact integer recurrence.
    ar, ai, er, ei = [[0]*N for _ in range(4)]
    br, bi, fr, fi = [[0]*L for _ in range(4)]
    odd = 1
    for l in range(N):
        w = [0]*(l+1)
        w[l] = D
        for m in range(l,0,-1):
            w[m-1] = (w[m]*2*m*K)//(D*(l+m)*(l-m+1))
        z = [times_i(w[m],0,m-l) for m in range(l+1)]
        h, g = map(sum,zip(*z))
        h2 = h*h+g*g
        check(h2*4>D*D, "denominator")
        mu = l*(l+1)//2
        if l < L:
            # j_l(pi) from the real part of h_l at pi, with rounded inputs
            jnum = -odd*(D**l)*g
            jden = K**(l+1)
        for m,(a,c) in enumerate(z):
            real = D*(2*l+1)*(a*h+c*g)
            imag = D*(2*l+1)*(c*h-a*g)
            u, v = real//h2, imag//h2
            ar[m] += u
            ai[m] += v
            er[m] += mu*u
            ei[m] += mu*v
            if l<L:
                u, v = times_i(real,imag,s*l)
                u, v = u*jnum//(h2*jden), v*jnum//(h2*jden)
                br[m] += u
                bi[m] += v
                fr[m] += mu*u
                fi[m] += mu*v
        odd *= 2*l+1
    return [(Poly(a),Poly(b)) for a,b in ((ar,ai),(er,ei),(br,bi),(fr,fi))]


def add(a,b):
    return a[0]+b[0], a[1]+b[1]


def mul(a,b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def scale(a,n):
    return a[0]*n, a[1]*n


def bar(a):
    return a[0], -a[1]


def deriv(a):
    return a[0].derivative(), a[1].derivative()


def ip(a):
    return -a[1], a[0]


def proof_polynomials(s):
    A, E, B, F = tables(s)
    # U,V,U0,V0 are all scaled by D^2.
    U = scale(add(A,scale(deriv(A),x)), -D)
    V = add(scale(ip(A),s*K),scale(E,-x*D))
    U0 = scale(add(mul(B,deriv(A)), scale(mul(A,deriv(B)),-1)), x*x)
    T0 = add(mul(B,E), scale(mul(A,F),-1))
    V0 = scale(T0,x*x)
    Q0 = add(mul(U,bar(V)),mul(U0,bar(V0)))
    R0 = add(mul(U,bar(V0)),scale(mul(V,bar(U0)),-1))
    if s==1:
        return [Q0[1]-R0[1]]
    Q0 = add(Q0,scale(ip(mul(A,bar(E))),-2*K*D))
    R0 = add(R0,scale(ip(mul(A,bar(T0))),2*K*x))
    minus = -Q0[1]
    T = (minus-D**4)**2 - mul(R0,bar(R0))[0]
    return [minus,T]


def certificate(p, name, scale, lower):
    # Recurrence for S_j = sum_{i<=j} p_i (20/23)^i / scale
    prod20 = 1
    num, den = 0, scale
    print(name,"degree",p.degree())
    lo, hi = None,None
    start = 0
    for j,a in enumerate(p.coeffs()):
        if j > 0:
            num *= 23
            den *= 23
            prod20 *= 20
        num += int(a)*prod20
        check(num > lower*den,(name,j,"Abel prefix"))
        f = num//den
        lo = f if lo is None else min(lo,f)
        hi = f if hi is None else max(hi,f)
        if j in (0,4,9,19,39,59,79,99,119,149,199,249,299,399,509,799,999,1499,p.degree()):
            print(name,start,j,lo,hi)
            lo,hi=None,None
            start=j+1


if __name__=="__main__":
    constants()
    positive, = proof_polynomials(1)
    negative, square = proof_polynomials(-1)
    certificate(positive,"D+",D**4,140)
    certificate(negative,"D-",D**4,360)
    certificate(square,"T",D**8,130000)
    print("PASS integer Abel certificate for the two polar Jacobians")
