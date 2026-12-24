"""Rigorous finite moment solutions at the 1+5 shell; outer residual is an upper bound.
Run in the synchronized Linux workspace. The imported certificate encloses the radii.
"""
from certify_equator_ring import A, a,b,J,Y,leg,q
from math import prod

def mul(t,w):
    return [x-t*y for x,y in zip([A(0)]+w,w+[A(0)])]

def evaluate(n):
    # lambda = g(s) ds minus the prescribed north atom. Match degrees 0,...,n.
    u=A(4)/5
    nodes=[u*(A.pi()*j/n).cos() for j in range(n+1)]
    C=a*a
    h1=[3*C*J[0][1]/2,3*C*Y[0][1]/2]
    h5=[-11*C*Y[0][5]/2,11*C*J[0][5]/2]
    def moment(l,k):
        return sum(q(c)*2/(k+j+1) for j,c in enumerate(leg(l)) if not (k+j)%2)
    rhs=[[h1[i]*moment(1,k)+h5[i]*moment(5,k)-int(i==0)
          for k in range(n+1)] for i in (0,1)]
    w=[A(1)]
    for t in nodes:w=mul(t,w)
    weights=[]
    for j,t in enumerate(nodes):
        bwd=[w[-1]]
        for x in reversed(w[1:-1]):
            bwd.append(x+t*bwd[-1])
        den=prod(t-r for l,r in enumerate(nodes) if l!=j)
        weights.append([sum(x*y for x,y in zip(reversed(bwd),r))/den for r in rhs])
    m=sum((x*x+y*y).sqrt() for x,y in weights)
    L=A(2)**n/2+A(1)/(2**(n+1))
    # Independent enclosure of the weighted monomial residuals.
    for k in range(n+1):
        for i in (0,1):
            E=sum(z[i]*t**k for z,t in zip(weights,nodes))-rhs[i][k]
            assert E.contains(0) and abs(E)<A('1e-26')
    # |j_l(r)| <= r^l/(2l+1)!! . The full trace multiplier has modulus at most twice this bound for r=b.
    M=1+m+2*sum(map(abs,h1+h5))
    e=2*M*b**(n+1)/prod(range(1,2*n+2,2))/(1-b/(2*n+3))
    assert m>L
    print('N',n,'TV',m.str(13),'ratio', (m/L).str(12),'upper',e.str(8),flush=True)
for n in [16,32,48,64,80,96]:
    evaluate(n)
