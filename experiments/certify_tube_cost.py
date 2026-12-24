"""Two independent interval calculations for the distant circular tubes.
The finite latitude rows alone do not certify the full nonlinear problem.
"""
from flint import arb as A,ctx
from math import comb,prod
ctx.prec=640

def root(f,a,b,n):
    l,r=A(a),A(b)
    sl=1 if f(l)>0 else -1
    assert l<r and sl*f(l)>0 and sl*f(r)<0
    for _ in range(n):
        c=(l+r)/2
        t=sl*f(c)
        if t>0:l=c
        else:
            assert t<0
            r=c
    return (l+r)/2+A(0,(r-l)/2)
a,b=[root(lambda x:x.bessel_j(1),k,k+1,475) for k in (3,7)]
assert a>A('3.8') and b<A('7.1')
v=a*a.bessel_j(0)**2/(b*b.bessel_j(0)**2)
C=(b-a*v)/(8*(1+v))
print('a b Bprime C',*[z.str(22) for z in (a,b,v,C)],flush=True)
assert C>0
def endpoint(R,t):
    k=(1+1/(4*(A(R)+t*b)**2)).sqrt()
    def det(q):
        i=k*(a+q/R**2)
        o=k*(b-q/R**2)
        return i.bessel_j(1)*o.bessel_y(1)-i.bessel_y(1)*o.bessel_j(1)
    return root(det,0,1,125)
for R in [32,64,256,1024,4096,131072,1048576]:
    lo,hi=endpoint(R,1),endpoint(R,-1)
    assert 0<lo<C<hi<1
    print('R',R,'R^2 d bounds',lo.str(16),hi.str(16),flush=True)

R=131072
K=(1+A(1)/(4*R**2)).sqrt()
def j(z):return z.bessel_j(0)
def jp(z):return j(z)/2-z*z.bessel_j(1)
def packet(t,h):
    pi=A.pi()
    shift=A(3 if h else 1)/4
    center=R*(1-t*t).sqrt()
    idx=int(round(float(center/pi-shift)))
    # Only the initial bracketing choice uses a float.
    c=pi*(idx+shift)
    z=root(j if h else jp,c-A(1)/8,c+A(1)/8,335)
    s=(1-(z/R)**2).sqrt()
    assert A(1)/20<s<A(19)/20
    assert abs(s-t)<A('0.0004')
    q=jp(z)/R if h else j(z)
    assert abs(q)*A(R).sqrt()>A('0.2')
    return s,q
def arcsine(l):return A(0) if l%2 else A(comb(l,l//2))/(2**l)
def rhs(l,h):
    if h:return K**(l+1)*(arcsine(l)-arcsine(l+2))-A(1)/(2*R)
    return K**l*arcsine(l+1)-1

def solve(n,h):
    data=[packet(A(1)/2+A(449)/1000*(A.pi()*i/n).cos(),h) for i in range(n+1)]
    x,q=zip(*data)
    assert all(x[k]-x[k+1]>A('0.0001') for k in range(n))
    p=[A(1)]
    for t in x:p=[v-t*u for v,u in zip([A(0)]+p,p+[A(0)])]
    r=[rhs(l,h) for l in range(n+1)]
    w=[]
    for i,t in enumerate(x):
        c=[p[-1]]
        for u in reversed(p[1:-1]):c.append(u+t*c[-1])
        den=prod(t-s for l,s in enumerate(x) if l!=i)
        w.append(sum(u*v for u,v in zip(reversed(c),r))/(den*q[i]))
    for l in range(n+1):
        err=sum(u*v*t**l for u,v,t in zip(w,q,x))-r[l]
        assert err.contains(0) and abs(err)<A('1e-28')
    return sum(map(abs,w))
for n in [8,16,24,32,40,48]:
    a0,a1=solve(n,0),solve(n,1)
    m=a0+a1
    print('N',n,'TV C S',a0.str(12),a1.str(12),'rate',((m/A(R).sqrt()).log()/n).str(12),flush=True)
