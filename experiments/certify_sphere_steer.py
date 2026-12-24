"""Interval preconditioner for a two-mode spherical shell, k=1, L=3.
See notes/reassessment-149/sphere-1417.md for the infinite-tail proof.
DevCloud via experiments/run_remote.py only.
"""
from flint import arb as A, acb as C, arb_mat, ctx
from math import prod

ctx.prec=600
N=160
M=N+12
ii=C(0,1)

def normalized(x,m):
    # R_n=i h_n^(1)(x) x^(n+1)/(2n-1)!!
    g=C(x.cos(),x.sin())
    r=[g,g*(1-ii*x)]
    for j in range(1,m):
        r.append(r[-1]-r[-2]*x*x/(4*j*j-1))
    return r

def phase(x):
    return (normalized(x+2*A.pi(),3)[3]/normalized(x,3)[3]).imag

l,h=A(7)/10,A(71)/100
sg=1 if phase(l)>0 else -1
assert sg*phase(l)>0 and sg*phase(h)<0
for j in range(410):
    t=(l+h)/2
    if sg*phase(t)>0:
        l=t
    else:
        assert sg*phase(t)<0
        h=t
a=(l+h)/2+A(0,(h-l)/2)
b=a+2*A.pi()
tau=a/b
assert a>A('.70') and b<7 and A('.10')<tau<A('.101')
Ra,Rb=normalized(a,M),normalized(b,M)
for r in [Ra,Rb]:
    for j in (N-3,N-2):
        assert 1-A('.001')<r[j].real<A('1.10') and abs(r[j].imag)<A('1e-50')
D=[tau**(j+1)*Rb[j]/Ra[j] for j in range(M)]
for j in (0,3):
    assert D[j].imag.contains(0)
    D[j]=C(D[j].real,0)
c=tau/D[3].real
assert -43<c<-42
print("a",a.str(25),"b",b.str(25),"c",c.str(25),flush=True)

def jn(x,n):
    # absolutely summable series, next ratio < 1/2 after 100 terms
    t=x**n/prod(range(1,2*n+2,2))
    s=t
    for j in range(1,125):
        t=-t*x*x/(2*j*(2*n+2*j+1))
        s+=t
    return s+A(0,abs(t))

def row(n):
    v={n:A(1)}
    coeff={}
    for j in range(1,4):
        w={}
        for l,z in v.items():
            for m in (l-1,l+1):
                if m<0: continue
                w[m]=w.get(m,A(0))+z*max(l,m)/A((2*l+1)*(2*m+1)).sqrt()
        v=w
        if j==1: coeff={m:-3*u/2 for m,u in v.items()}
    return {m:coeff.get(m,A(0))+5*u/2 for m,u in v.items()}

Q=[row(n) for n in range(M)]
v=[ii**(n%4)*A(2*n+1).sqrt()*(jn(b,n)-D[n]*jn(a,n)) for n in range(M)]
for n in (0,3):
    assert v[n].contains(0)
    v[n]=C(0)
def shape(n):
    # Im[(Id - i*c Q)*D*(Id+i Q)]
    d={n:D[n].imag}
    for m,t in Q[n].items():
        d[m]=d.get(m,A(0))+t*(D[n].real-c*D[m].real)
        for j,s in Q[m].items():
            d[j]=d.get(j,A(0))+c*t*D[m].imag*s
    return d

div=[-c*Q[n][n-3]*D[n-3].real if n>=20 else A(1) for n in range(N+1)]
assert all(x>0 for x in div)
B=[shape(n) for n in range(N+1)]
assert all(x.contains(0) for x in B[0].values())
def beam(t):
    p=[A(1),t]
    for n in range(1,M-1):
        p.append(((2*n+1)*t*p[-1]-n*p[-2])/(n+1))
    V=[x*y for x,y in zip(v,p)]
    return [(V[n]-ii*c*sum(q*V[m] for m,q in Q[n].items()))/div[n]
            for n in range(1,N+1)]
def norm(T):
    values=[sum(abs(T[i,j]) for j in range(T.ncols())).upper()
               for i in range(T.nrows())]
    assert all(u.is_finite() for u in values)
    return max(values)
def test(t):
    g=beam(t)
    P=arb_mat([[g[n-1].imag,g[n-1].real]+[B[n].get(j,A(0))/div[n]
            for j in range(N+7)] for n in range(1,N+1)])
    H=arb_mat([[P[i,j] for j in range(N)] for i in range(N)])
    X=H.inv()
    I=arb_mat([[A(int(i==j)) for j in range(N)] for i in range(N)])
    E=arb_mat([[P[i,j] for j in range(N,N+9)] for i in range(N)])
    err=norm(X*H-I)
    spill=norm(X*E)
    print("t",t,"inverse bound",norm(X).str(6),"defect",err.str(6),
          "tail feedback",spill.str(6),flush=True)
    assert err+spill<A('.25')
test(A(1))
test(A(1)/2)
print("both real pairs certified on finite rows, N",N)
