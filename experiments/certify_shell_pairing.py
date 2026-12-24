"""Arb enclosure of the latitude exclusion in paired angular sectors.
Run via experiments/run_remote.py. Bounds verified on full intervals of t.
"""
from flint import arb as A, acb as C, ctx

ctx.prec = 160
a = A('0.70480470525923024') + A(0, A('1e-16'))
b = a+2*A.pi()
tau = a/b

def R3(x):
    u = C(x.cos(), x.sin())
    v = u*C(1, -x)
    for j in (1,2):
        u,v=v,v-x*x*u/(4*j*j-1)
    return v

c = (tau**(-3)/(R3(b)/R3(a)).real)
assert A(-43)<c<A(-42)
r = (3*(tau-c)/(5*(tau**3-c))).sqrt()
assert A('.77')<r<A('.79')
s = (1/tau-tau)/2
print("a b c tau r",a,b,c,tau,r,flush=True)
n=5
def zero():
    return [A(0) for j in range(n)]
def add(*v):
    return [sum(row) for row in zip(*v)]
def sc(x,v):
    return [x*y for y in v]
def z(v):
    return add(sc(r,v),[A(0)]+v[:-1])
def diff(v):
    return [(j+1)*v[j+1] for j in range(n-1)]+[A(0)]
def poly(v):
    return sc(A(1)/2,add(sc(5,z(z(z(v)))),sc(-3,z(v))))
Z=zero()
one=[A(1)]+Z[1:]
L=add(sc(5*(tau**3-c)/2,z(z(z(one)))),sc(-3*(tau-c)/2,z(one)))
assert L[0].contains(0) and L[1]>1
def div(v):
    # solve coefficients in L*y=v, degrees 1..4. Constant is tested separately.
    out=zero()
    for j in range(1,n):
        out[j-1]=(v[j]-sum(L[k]*out[j-k] for k in range(2,j+1)))/L[1]
    return out
def cert(t):
    h=b*t
    ell=-tau*(b*b-a*a)/4+s*b*b*(1-t*t)/2
    def X(Y):
        v,w,y=Y
        return (sc(tau,z(v)),
                add(sc(tau,z(w)),sc(s,diff(v))),
                add(sc(tau,z(y)),sc(s,diff(w)),sc(ell,z(v)),
                    sc(-3*s/2,add(z(diff(diff(v))),diff(v)))))
    def P12(v):
        Y=(v,Z,Z)
        W=X(Y)
        T=X(X(W))
        return [sc(A(1)/2,add(sc(5,T[j]),sc(-3,W[j]))) for j in (1,2)]
    # leading null vector A=sin(hr)/h*cos(hz), B=P(tau*r)*cos(hr)*sin(hz)/h.
    cos=(h*r).cos()
    sinch=(h*r).sin()/h if not h.contains(0) else r+A(0,(h*h*r**3/6).abs_upper())
    co=[cos]
    si=[sinch]
    for j in range(1,n):
        co.append(-h*h*si[-1]/j)
        si.append(co[-2]/j)
    q=(5*(tau*r)**3-3*tau*r)/2
    V=add(sc(q*cos,si),sc(-c*sinch,poly(co)))
    assert V[0].contains(0)
    y0=div(V)
    v,w=P12(y0)
    y1=div(sc(-1,v))
    return v[0],P12(y1)[0][0]+w[0]
def check(a,b,n=0):
    m=(a+b)/2
    J=A(m)+A(0,(b-a)/2)
    x,y=cert(J)
    if not x.contains(0):
        return (1,0,n,x.abs_lower())
    if not y.contains(0):
        return (0,1,n,y.abs_lower())
    assert n<36,(a,b,x,y)
    i,j,p,s1=check(a,m,n+1)
    k,l,q,s2=check(m,b,n+1)
    return i+k,j+l,max(p,q),min(s1,s2)
print("samples",[(x,tuple(v.str(6) for v in cert(A(x)/10))) for x in range(11)],flush=True)
print("full cover by first,second,maxdepth,minmargin",check(0.,1.),flush=True)
