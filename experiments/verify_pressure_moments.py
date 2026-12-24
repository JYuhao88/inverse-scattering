from math import factorial as F, prod, comb

def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    return r
def product(P):
    m=[1]
    for p in P: m=mul(m,p)
    return m
def minus(p):
    return [x*(-1)**i for i,x in enumerate(p)]
def T(p):
    return [p[2*i+1]*(-1)**i for i in range(len(p)//2)]
def oddfac(n):
    return prod(range(1,2*n+2,2))
D=[[F(l+r)//(F(l-r)*F(r)*2**r) for r in range(l+1)] for l in range(9)]
H=[]
for n in range(9):
    a=[0]*(1+n*(n+1)//2)
    for l in range(n+1):
        g=product(D[:l]+D[l+1:n+1])
        w=(-1)**l*(2*l+1)*comb(2*n+1,n-l)
        for r,u in enumerate(g):
            a[r]+=w*u
    assert not any(a[:n]) and a[n]==oddfac(n)
    H.append(a)
L=[product([minus(H[n]),minus(D[n+1]),H[n+1]]) for n in range(8)]
L.append([-v for v in mul(minus(product(D)),H[8])])
for i,g in enumerate(L):
    t=T(g)
    m=i if i<8 else 4
    assert not any(t[:m]) and t[m] != 0
    t=t[m:]
    if i==8:
        assert len(t)==32
        t=[sum(t[r]*comb(31-r,u)*36**(31-r-u) for r in range(32-u)) for u in range(32)]
    print(i,len(t),min(t))
    assert min(t)>0
