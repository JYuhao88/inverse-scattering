"""Exact Bernstein weights and Arb enclosures for the axial shape cost.
Floating search is not a dependency. Run on orbenchtest via run_remote.py.
"""
from certify_sphere_steer import A,Q,c,v,shape,ii
from math import comb
from fractions import Fraction as F

def bern(n,a,b):
    # coefficients of P_n on a+(b-a)[0,1], in the degree-n basis
    # expand Rodrigues in powers of t-1, then shift and convert.
    p=[F(comb(n,i)*comb(n+i,i),2**i) for i in range(n+1)]
    q=[(b-a)**i*sum(p[j]*comb(j,i)*(a-1)**(j-i) for j in range(i,n+1))
       for i in range(n+1)]
    return [sum(q[j]*F(comb(i,j),comb(n,j)) for j in range(i+1))
            for i in range(n+1)]

def elevate(coef,N):
    n=len(coef)-1
    return [sum(coef[j]*F(comb(n,j)*comb(N-n,k-j),comb(N,k))
                for j in range(max(0,k+n-N),min(k,n)+1)) for k in range(N+1)]

def check(n):
    terms={n:v[n]}
    for m,q in Q[n].items(): terms[m]=-ii*c*q*v[m]
    main=lambda x:x.imag if n%2 else x.real
    rem=lambda x:x.real if n%2 else x.imag
    p=main(sum(terms.values()))
    assert abs(p)>0
    err=sum(abs(rem(x)) for x in terms.values())/abs(p)
    cost=sum(abs(x) for x in shape(n).values())/abs(p)
    print("row",n,"cross",err.str(7),"shape",cost.str(7),flush=True)
    assert err<A('1e-35')
    assert cost<A('1e-12')
    assert all((m-n)%2==1 or m==n for m in terms)
    for a,b in [(F(i,20),F(i+1,20)) for i in range(-20,20)]:
        series={m:elevate(bern(m,a,b),n+3) for m in terms}
        values=[sum(main(x)*A(series[m][j].numerator)/series[m][j].denominator
                    for m,x in terms.items())/p for j in range(n+4)]
        bound=A('1.00000000000000000001') if max(abs(a),abs(b))==1 else A('.35')
        q=max(abs(z).upper() for z in values)
        print(n,str(a),str(b),q.str(8),flush=True)
        assert all(abs(z)<bound for z in values)
for n in (36,37): check(n)
