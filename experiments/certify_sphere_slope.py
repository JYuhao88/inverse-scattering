"""Certified derivative at zero: one latitude at 1/2 correcting the pole.
Re-executes axial interval tests and checks the south pole. DevCloud only.
"""
from certify_sphere_steer import A,arb_mat,N,beam,B,div,norm,test
test(A(-1))
g=beam(A(1)/2)
p=beam(A(1))
H=arb_mat([[g[n-1].imag,g[n-1].real]+[B[n].get(j,A(0))/div[n]
            for j in range(N-2)] for n in range(1,N+1)])
X=H.inv()
Y=arb_mat([[t.imag,t.real] for t in p])
V=X*Y
assert norm(V)<A('1e35')
assert norm(X*(H*V-Y))<A("1e-30")
print("finite inverse solution norm",norm(V).str(10), "defect",norm(X*(H*V-Y)).str(6))
# Signs: K f + M_half u = M_pole z, so actual w=-u.
m=arb_mat([[-V[i,j]+A(0,A('1e-17')) for j in range(2)] for i in range(2)])
for i in range(2):
    print("w row",i,*(m[i,j].str(16) for j in range(2)))
print("det",m.det().str(12))
assert not m.det().contains(0)
for j in range(2):
    print("inner shape",j,"max abs",max(abs(V[i,j]).upper() for i in range(2,N)).str(12),
          "low",*(V[i,j].str(8) for i in range(2,7)))
    assert any(abs(V[i,j])>A(1) for i in range(2,N))
