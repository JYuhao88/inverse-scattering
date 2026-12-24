"""Cover every nonzero azimuthal order at the certified seed.
First replay the two axial preconditioners. DevCloud only.
"""
from certify_sphere_steer import A, Ra, Rb, D, c, shape, norm, arb_mat, N, Q

K=54
for r in (Ra,Rb):
    for j in (K-1,K):
        assert A('.999')<r[j].real<A('1.30') and abs(r[j].imag)<A('1e-40')

def weighted(n,m):
    d={n:A(1)}
    base={}
    for j in range(1,4):
        g={}
        for l,w in d.items():
            if l>m:
                g[l-1]=g.get(l-1,A(0))+w/2
            g[l+1]=g.get(l+1,A(0))+w*(2*((l+1)**2-m*m))/((2*l+1)*(2*l+3))
        d=g
        if j==1: base={l:-3*w/2 for l,w in d.items()}
    return {l:base.get(l,A(0))+5*w/2 for l,w in d.items()}

def test_mode(m):
    for n in range(m,K+7):
        Q[n]=weighted(n,m)
    H,E=[],[]
    for j in range(m,K):
        n=j+3
        t=shape(n)
        assert (Q[n][j]-A(5)/16).contains(0)
        div=-c*D[j].real*5/16 if j>=16 else A(1)
        assert div>0
        H.append([t.get(i,A(0))/div for i in range(m,K)])
        E.append([t.get(i,A(0))/div for i in range(K,K+9)])
    I=arb_mat([[int(j==i) for i in range(m,K)] for j in range(m,K)])
    H,E=arb_mat(H),arb_mat(E)
    X=H.inv()
    q=norm(X*H-I)+norm(X*E)
    print(m,norm(X).str(6),q.str(6),flush=True)
    assert q<A('.5')
    return q

vals=[test_mode(m) for m in range(1,K)]
print("maximum",max(vals).str(8))
assert max(vals)<A('.5')
