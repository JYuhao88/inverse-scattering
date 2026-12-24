"""Arb certificate of the equatorial shell, pressure jet and one vortex.
See notes/reassessment-149/equator-1419.md, and ring-1419.md.
"""
from flint import arb as A, arb_mat as Mat, arb_poly as Poly, ctx
from math import comb, factorial
from fractions import Fraction as Fr
ctx.prec=560
def radii(x):
    l=2*A.pi()+x
    p=l/x.tan()-1
    a=2*p/((l*l+4*p).sqrt()+l)
    return a,a+l
def sph(x,N=10):
    j=[x.sin()/x]
    y=[-x.cos()/x]
    j.append((j[0]+y[0]*x)/x)
    y.append((y[0]-j[0]*x)/x)
    for n in range(1,N):
        for d in (j,y): d.append((2*n+1)*d[n]/x-d[n-1])
    jd=[-j[1]]+[j[n-1]-(n+1)*j[n]/x for n in range(1,N+1)]
    yd=[-y[1]]+[y[n-1]-(n+1)*y[n]/x for n in range(1,N+1)]
    return j,y,jd,yd
def phase(x):
    a,b=radii(x)
    ja,ya,_,_=sph(a,5)
    jb,yb,_,_=sph(b,5)
    return yb[5]*ja[5]-jb[5]*ya[5]
l,r=A(231)/1000,A(232)/1000
sg=1 if phase(l)>0 else -1
assert sg*phase(l)>0 and sg*phase(r)<0
for _ in range(380):
    x=(l+r)/2
    if sg*phase(x)>0:l=x
    else:
        assert sg*phase(x)<0
        r=x
x=(l+r)/2+A(0,(r-l)/2)
a,b=radii(x)
J,Y,Jd,Yd=zip(sph(a),sph(b))
m=[a*a*(J[0][n]*Yd[1][n]-Y[0][n]*Jd[1][n]) for n in range(11)]
print('root',x.str(22),a.str(22),b.str(22),m[1].str(17),m[5].str(17),flush=True)
assert 2<a<3 and 9<b<10 and b-a<7
assert A('.3')<m[1]<A('.33') and -3<m[5]<-2
def det(n):
    return J[0][n]*Y[1][n]-J[1][n]*Y[0][n]
for n in range(11):
    if n in (1,5):assert det(n).contains(0)
    else:assert abs(det(n))>A('1e-6')
def q(t):
    return A(t.numerator)/t.denominator
def leg(j):
    p=[Fr(0)]*(j+1)
    for k in range(j//2+1):
        p[j-2*k]=Fr((-1)**k*comb(j,k)*comb(2*j-2*k,j),2**j)
    return p
def mix(j,n):
    v=[Fr(0)]*(j+n+1)
    for i,r in enumerate(leg(j)):
        for k,s in enumerate(leg(n)):v[i+k]+=r*s
    z=[]
    for l in range(j+n,-1,-1):
        w=leg(l)
        t=v[l]/w[-1]
        if t:z.append((l,q(t)))
        for i,g in enumerate(w):v[i]-=g*t
    assert all(t==0 for t in v)
    return z
def coeff(j,k,n):
    d={}
    for l,p in mix(j,n):
        assert l%2==0
        z=-p*(m[n] if k else 1)/((-1)**k*det(l))
        d[l]=z*Y[1-k][l],-z*J[1-k][l]
    return d
def jac(j,k,n,i):
    return sum((u*Jd[i][l]+v*Yd[i][l])*q(leg(l)[0]) for l,(u,v) in coeff(j,k,n).items())
cols=[(j,k) for j in [1,3,5] for k in (0,1)]
rows=[(n,i) for i in (0,1) for n in (1,5)]
M=Mat([[jac(j,k,n,i) for j,k in cols[:4]] for n,i in rows])
P=Mat([[jac(5,0,n,i)] for n,i in rows])
z=-M.inv()*P
speed=[z[j,0] for j in range(4)]+[A(1)]
print('det',M.det().str(21),'speed',*[v.str(15) for v in speed],flush=True)
assert A('.0607')<M.det()<A('.0608')
assert all(abs(v)<2 for v in speed)
def traces(n):
    out=[[A(0),A(0)] for i in range(11)]
    for (j,k),s in zip(cols,speed):
        for l,(u,v) in coeff(j,k,n).items():
            p=s*q(leg(l)[0])
            out[l][0]+=p*u
            out[l][1]+=p*v
    assert all(abs(v)<A('1e8') for w in out for v in w)
    return out
TR={n:traces(n) for n in [1,5]}
# Taylor first terms for G=(radius)^17*Im(w*conj(D)), starting at either end.
N=210
E=A('1e-48')
def series(d):
    r0=[a,b][d]
    k=[b-a,a-b][d]
    r=Poly([r0,k])
    s=Poly([r0.sin()*(k**i)*(-1)**(i//2)/factorial(i) if i%2==0
            else r0.cos()*(k**i)*(-1)**(i//2)/factorial(i) for i in range(N+1)])
    c=Poly([r0.cos()*(k**i)*(-1)**(i//2)/factorial(i) if i%2==0
            else -r0.sin()*(k**i)*(-1)**(i//2)/factorial(i) for i in range(N+1)])
    j=[s,s-r*c]
    y=[-c,-c-r*s]
    for n in range(1,10):
        for g in [j,y]:g.append((2*n+1)*g[n]-r*r*g[n-1])
    def D(n):
        assert abs(J[0][n])+abs(Y[0][n])<1000
        return (y[n]*J[0][n]-j[n]*Y[0][n])*a*a*r**(5-n)
    def W(n):
        return sum(((j[l]*u+y[l]*v)*r**(10-l)
                    for l,(u,v) in enumerate(TR[n])),Poly([0]))
    G=W(5)*D(1)-W(1)*D(5)*(A(15)/8)
    assert all(G[i].contains(0) for i in range(4))
    return [G[i+4] for i in range(N-3)]
def bern(Q):
    n=len(Q)-1
    return [sum(Q[k]*comb(i,k)/(comb(n,k)*2**k) for k in range(i+1)) for i in range(n+1)]
def count(L,x=Fr(0),y=Fr(1,2),level=0):
    assert level<32
    if all(t>E for t in L):return 0
    if all(t< -E for t in L):return 0
    a1=L[0]; b1=L[-1]
    sign=1 if a1< -E else -1
    if sign*a1< -E and sign*b1>E and all(sign*(v-u)>E for u,v in zip(L,L[1:])):
        print('cross',x,y,sign,flush=True)
        return 1
    f=[L[0]];g=[L[-1]]
    while len(L)>1:
        L=[(u+v)/2 for u,v in zip(L,L[1:])]
        f.append(L[0]);g.append(L[-1])
    mid=(x+y)/2
    return count(f,x,mid,level+1)+count(g[::-1],mid,y,level+1)
for d in (0,1):
    L=bern(series(d))
    print('half',d,'endpoint',L[0].str(20),'mid',L[-1].str(20),flush=True)
    assert ((-1)**d)*L[0]< -E
    assert count(L)==1-d
print('one interior simple crossing, fourth order at both ends',flush=True)
