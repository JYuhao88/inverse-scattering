"""Round 127. Integer checks for the cosine-shell overlap and optical loss."""
from fractions import Fraction as F
from itertools import accumulate
from math import factorial, isqrt, lcm
from optical_capacity import N, U, sn, primitive, require

R = [r*N//10 for r in range(3,20,2)]
weights = [3843,6165,7898,9252,10319,11097,10359,8146,93877]
common = lcm(*R)
b = [q*N*(common//r) for q,r in zip(weights,R)]
zlo = sum(c*sn[r][0] for c, r in zip(b, R))
zhi = sum(c*sn[r][1] for c, r in zip(b, R))
require(N==10000 and U==10**16 and zlo>0, "integer units")
require(weights[-1]*common*U*1000 > 938*zhi and
        weights[-2]*common*U*1000 > 81*zhi, "shell weights")
# (10 * radius, 1000 * cosine cutoff, 1000 * mass retained).
shells = [(19,215,938),(17,75,81)]
require(F(4,5)*sum(F(w,1000) for _,_,w in shells)<1, "gain Lipschitz bound")

def minus_cos_lower(n):
    num = den = p = 1
    for j in range(2, 50, 2):
        f = N*N*j*(j-1)
        p *= -n*n
        num = f*num+p
        den *= f
    require(U*n**49 <= factorial(49)*N**49, "Taylor")
    return -(num*U//den)-2

def table(level):
    # Lines under the concave min(A*r,-cos r) on [pi/2,3*pi/2].
    # Both end ramps are strictly inside that interval.
    f = [0]*(6*N+1)
    for i in range(15710,47121):
        f[i] = max(0,min(minus_cos_lower(i), U*i*level//(1000*N)))
    return [0]+list(accumulate(f[i-1]+f[i] for i in range(1,len(f))))

prims = [table(k) for _,k,_ in shells]
def gain(n):
    # Lower bound on delta(t), in units 1/U, for [n/N,(n+1)/N].
    total = 0
    for (r,k,wt), values in zip(shells,prims):
        j = r*N//10
        if n:
            g = (values[j+n] - values[abs(j-n)])*N//(4*j*n)
        else:
            g = min(U*k//1000,minus_cos_lower(j)*N//j)
        total += wt*(g-U*k//2000)
    return total//1000 - U//N

def radial(n):
    if n < 100:
        return 1047*U//1000
    value = 2*zhi
    for r,c in zip(R,b):
        v = primitive[n+r][1]-primitive[abs(n-r)][0]
        if n < r:
            v -= 2*sn[r-n][0]
        value += c*v
    require(value>=0, "radial numerator")
    return N*U*value//(2*zlo*n)+1

def combined():
    vals = [radial(i) for i in range(4*N+1)]
    for n in range(4*N):
        # Interpolate t*C(t); second derivative at most 10 on open cells.
        c = min(1047*U//1000,max(vals[n],vals[n+1])+5*U//(N*max(1,n))+1)
        sinc = (sn[n][0]*N//n if n else U)-U//N
        yield c - 46*sinc//1000 + 2*max(46*U//1000-gain(n),0), n

peak, loc = max(combined())
print("on [0,4] adjusted kernel <=", F(peak,U), "at cell", loc, flush=True)
require(peak*10000<=10232*U, "adjusted kernel")
tail = (1+F("1.61")+F(".046"))/4 + 2*F(".046")
tail += sum(F(w*k,10**6) for _,k,w in shells)
require(tail < F("1.0232"), "t >= 4")

n = 1<<20
def box(u,x,l,depth=0):
    # Endpoints in units 1/n. f bounds F(u,x) in units 1/n^2.
    V, X = u+l,x+l
    t = min(n,isqrt((n*n+2*n*V)//3)+1)
    diagonal = (368*n+632*t)*X//1000+1
    first = diagonal-2*u*x+2*isqrt(V*(t-u)*(n*n-x*x))+2
    f = max(0,min(756*n*n//1000+1, first))
    # Square of 0.616 - 0.046*0.253*X/n, times 10^14 n^2.
    if (16100*(16100*253**2*n*n+6661*253*1000*f)
            <= (616000*n-46*253*X)**2*100):
        return 1, depth
    require(l>1, ("strength",u,x))
    l //= 2
    sons = [box(i,j,l,depth+1) for i in (u,u+l) for j in (x,x+l)]
    return sum(v for v,_ in sons), max(k for _,k in sons)

print("strength <= 0.616, boxes and maximum depth",box(0,0,n))
require(F("1.0232")+F(".616")<F(100,61), "capacity")
print("capacity > 61/100")
