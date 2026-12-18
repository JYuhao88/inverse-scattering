"""Exact rational checks of (5)–(12) of the confocal angular spectrum note."""
import sympy as sp

R = sp.Rational
s, z = sp.symbols('s z')
u0, v0 = R(3,4), R(3,5)
a0, m0 = 1/(1+u0), (1+v0)/(1+u0)
h = R(27,55)
S, T = u0+v0, u0*v0
branches = {1:(s,-10,R(34,5)), 3:(s**3-h*s,-54,R(144,5))}
coeff = []
for j in (1,2):
    sj, tj = sp.symbols('sj tj')
    newS, newT = S+sj*z**j, T+tj*z**j
    P = (s+1)*(s**2-newS*s+newT)
    D = 2*P.diff(s)+4*(s**2-newS*s+newT)
    unknowns, system, pending = [sj,tj], [], {}
    for n,(f,B,C) in branches.items():
        bb, cc = sp.symbols(f'b{n} c{n}')
        ff = {i:sp.Symbol(f'y{n}_{i}') for i in range(1,n+j+1) if i != n}
        unknowns.extend([bb,cc,*ff.values()])
        df = sum(y*s**i for i,y in ff.items())  # f(0,z) = 0 and [s^n] f = 1
        f, B, C = f+df*z**j, B+bb*z**j, C+cc*z**j
        pending[n] = (f,B,C)
        expr = (4*P*f.diff(s,2)+D*f.diff(s)+(z*s**2+B*s+C)*f).expand()
        assert all(expr.coeff(z,r)==0 for r in range(j))
        system.extend(sp.Poly(expr.coeff(z,j),s).all_coeffs())
    result = sp.solve(system,unknowns,dict=True)
    assert len(result)==1 and len(result[0])==len(unknowns)
    ans = result[0]
    S, T = newS.subs(ans), newT.subs(ans)
    branches = {n:tuple(x.subs(ans) for x in data) for n,data in pending.items()}
    coeff.append((ans[sj],ans[tj]))
print("S,T", S,T)
print("polynomials",branches)
assert coeff[0]==(R(9,136),R(113,2040))
assert R(107,10000)<coeff[1][0]<R(108,10000)
assert 6*coeff[1][1]-2*coeff[1][0]==R(1147,45900)
assert branches[1][0].coeff(z,2).expand()==s**3/792-s**2/9720
U = (S+sp.sqrt(S**2-4*T)).series(z,0,3).removeO().expand()/2
V = S-U
a = (1/(1+U)).series(z,0,3).removeO()
m = ((1+V)/(1+U)).series(z,0,3).removeO()
assert m.coeff(z,1)>0
p = a.coeff(z,1)/m.coeff(z,1)
pp = 2*(a.coeff(z,2)-p*m.coeff(z,2))/m.coeff(z,1)**2
print("p, dp/dm",p,pp)
assert p==R(235,1496) and R(3,5)<pp<R(13,10)
a,m,p,c,q,r=sp.symbols("a m p c q r")
def G(x):
    return x*(1-x)
A,B=q**2/(2*G(c)),-1/(2*G(m))
H=-A*G(r)/(c-r)-B*G(r)/(m-r)
alpha=(q-(A-B)*G(m))/(c-m)-2*B*(2*m-1)
qp=alpha*q+(q-(A-B)*G(c))/(m-c)
L=(q/(c-r)-1/(m-r))/2
Sr=-1/(2*(c-r))-(1-2*r)/(2*G(r))+1/(2*(m-r))
assert sp.expand(sp.together(L.diff(m)+q*L.diff(c)+qp*L.diff(q)+L**2-alpha*L-H.diff(r)-Sr*H).as_numer_denom()[0])==0
K=p*(2*m-1)/G(m)-G(a)/(2*G(m)*(m-a))+p/(m-a)-(2*a-1)*p**2/(2*G(a))-p**2/(2*(m-a))
rhs=K-p*(1-q)**2/(2*(c-m))+q**2*(G(a)/(c-a)-p*(c+m-1))/(2*G(c))-p*q/(c-a)+p**2/(2*(c-a))
assert sp.expand(sp.together((alpha*p-H-2*p*L-p**2*Sr).subs(r,a)-rhs).as_numer_denom()[0])==0
assert sp.expand(K.subs({a:a0,m:m0}))==R(1295,96)*p-R(875,192)-R(7,4)*p**2
print("Rational identities (6) and (7) passed")

