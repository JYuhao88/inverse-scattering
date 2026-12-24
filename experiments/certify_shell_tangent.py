"""First angular derivatives of moving beams at the two poles.
Infinite error estimates in mobile-1438.md. DevCloud via run_remote only.
"""
from certify_shell_antipode import m as correction
from certify_sphere_steer import Q,D,c,v,A,C,ii,N,arb_mat,shape,norm

# m=1, unweighted real orthonormal spherical harmonics.
def alpha(j):
    return (A(j*j-1)/(4*j*j-1)).sqrt()

def row(n):
    d={n:A(1)}
    for k in (1,2,3):
        out={}
        for j,x in d.items():
            for i in (j-1,j+1):
                if i>0:
                    out[i]=out.get(i,A(0))+x*alpha(max(i,j))
        d=out
        if k==1:
            p={i:-3*x/2 for i,x in d.items()}
    return {i:p.get(i,A(0))+5*x/2 for i,x in d.items()}

for n in range(1,N+4):
    Q[n]=row(n)
# Pole derivative in a positive horizontal coordinate, so (-1)^(n-1) at south.
def column(s):
    u=[x*(A(n*(n+1))/2).sqrt()*(1 if s==1 or n%2==1 else -1)
       for n,x in enumerate(v)]
    return [u[n]-ii*c*sum(q*u[i] for i,q in Q[n].items()) for n in range(1,N+1)]
p,q=column(1),column(-1)
rows=[]
for n in range(1,N+1):
    scale=-c*D[n-3].real*Q[n][n-3] if n>=20 else A(1)
    assert scale>0
    r=shape(n)
    t=[p[n-1].imag,p[n-1].real,q[n-1].imag,q[n-1].real]
    rows.append([x/scale for x in t+[r.get(j,A(0)) for j in range(1,N+7)]])
H=arb_mat([r[:3]+r[4:N+1] for r in rows])
E=arb_mat([r[N+1:] for r in rows])
Y=arb_mat([[-r[3]] for r in rows])
X=H.inv()
I=arb_mat([[int(i==j) for j in range(N)] for i in range(N)])
err=norm(X*H-I)
spill=norm(X*E)
print("m1, unweighted inverse",norm(X).str(8),"defect",err.str(8),"spill",spill.str(8))
assert E.ncols()==9 and err+spill<A(".25")
V=X*Y
defect=norm(X*(H*V-Y))
print("finite solution",norm(V).str(8),"defect",defect.str(8))
assert norm(V)<A('1e20') and defect<A('1e-30')
u=[V[i,0]+A(0,A('1e-11')) for i in range(3)]+[A(1)]
print("null vector",*(x.str(15) for x in u))
h=correction*arb_mat([[u[0]],[u[1]]])
det=h[0,0]*u[3]-h[1,0]*u[2]
print("phase obstruction",det.str(10))
assert not det.contains(0)
