"""Arb enclosure of the crossing derivative at variable radius and of pole forcing.
Run via run_remote.py. Imports and reruns the unmodified 1413 enclosure."""
from flint import arb, acb
from certify_rank_chain import root as s, hankel, a, b
if not __debug__:
    raise RuntimeError('assertions required')
N=18
box=lambda r: acb(arb(0,r),arb(0,r))
den=1+s*s
al=(1-s*s)/den
ga=2*s/den
bp=a*a.bessel_j(0)**2/(b*b.bessel_j(0)**2)
assert 0<bp<2
print("next radius derivative",bp)
T=[]; D=[]; P=[]
for j in range(N+2):
    n=2*j
    x=hankel(a,n)
    y=hankel(b,n)
    dx=n/a*x-hankel(a,n+1)
    dy=n/b*y-hankel(b,n+1)
    T.append(y/x)
    D.append((bp*dy-dx*T[-1])/x)
    P.append(y.real-T[-1]*x.real)
assert T[0].imag<0 and all(v.imag>0 for v in T[1:])
def row(t,k):
    return acb(t[k].imag+t[k+1].imag,-al*(t[k+1].real-t[k].real))
# y_k equals minus the ratio of successive positive odd kernel components.
y=[None]*(N+2)
y[N+1]=box(1)
for k in range(N,0,-1):
    pole=row(T,k)-ga*T[k+1].imag*y[k+1]
    assert abs(pole)>0
    y[k]=ga*T[k].imag/pole
r=[acb(1)]
for k in range(1,N+1):
    r.append(-r[-1]*y[k])
w=row(T,0)+ga*T[1].imag*r[1]
c=ga*T[0].imag
assert abs(w)>0 and c<0
print("T0",T[0],"row",w,c,"tail",abs(r[-1]))
# At n>=36 the two-step ratio of |T_n| is < 1/2 by Hankel recurrence.
for n in (36,37):
    assert (2*n/b+1)/(2*n/a-1)<arb('0.7')
# |D_j| <= (3+2j) for j <= N, and <=(3+2j)*2^(-(j-N)) for j>=N.
# Bound diagonal k>=N+1 and both cross terms k>=N by 1000 |r_N|^2.
dw=sum(row(D,k)*r[k]**2 for k in range(N+1))
dw+=2*ga*sum(D[k+1].imag*r[k]*r[k+1] for k in range(N))
dw+=box(1000*abs(r[N])**2)
dc=ga*D[0].imag
fa=2*((w.conjugate()*dw).real-c*dc)
print('drow',dw,'det radius derivative',fa)
assert abs(fa)>0
# p=exp(i y). Its disk response has identical opposite even Fourier coefficients.
# Absolute bound 2 per coefficient by |J|<=1 and |T|<=1.
# Use geometric decay of J_n from its series beyond 2N.
m=2*N
factor=arb(1)
for j in range(1,m+1):
    factor*=b/(2*j)
assert b*b/(4*(m+1))<1 and b/(2*(m+1))<arb('0.1')
# Alternating series gives |J_n|<= (b/2)^n/n! for n>=m.
def pole_test(phase):
    f=[phase*p for p in P]
    g=[(f[k+1]+s*f[k]-f[k].conjugate()-s*f[k+1].conjugate())/acb(0,den)
       for k in range(N+1)]
    z=sum(r[k]*g[k] for k in range(N+1))+box(16*factor*abs(r[N]))
    obstruction=w.conjugate()*z-c*z.conjugate()
    print('phase',phase,'scalar',z,'obstruction',obstruction)
    return abs(obstruction)
aa=pole_test(acb(1))
bb=pole_test(acb(0,1))
assert aa>0 or bb>0
print('certified saddle transversality')
