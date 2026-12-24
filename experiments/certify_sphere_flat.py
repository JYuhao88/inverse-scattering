"""Arb verification of full response columns on the selected latitude bases.
The 160-row inverse from 1417 is replayed. See control-1418.md for the tail.
"""
from certify_sphere_steer import A,arb_mat,N,beam,B,div,ii,Q,c,v,norm
from pathlib import Path
import json

g=beam(A(1)/2)
H=arb_mat([[g[n-1].imag,g[n-1].real]+[B[n].get(j,A(0))/div[n]
           for j in range(N-2)] for n in range(1,N+1)])
X=H.inv()
T=arb_mat(N,N+4)
for n in range(1,N+1):
    T[n-1,n]=v[n].imag/div[n]
    for m,y in Q[n].items():
        T[n-1,m]=-c*y*v[m].real/div[n]
Z=X*T
def solve(lo,hi,L,last,t):
    rows=[0,1]+list(range(L+2,last+3,2))
    assert len(rows)==len(t)
    t=[A(x) for x in t]
    assert all(x>=-1 and x<A('.951') for x in t)
    V=arb_mat(N+4,len(t)+1)
    for j,x in enumerate([A(1)]+t):
        V[0,j],V[1,j]=A(1),x
        for n in range(1,N+3):
            V[n+1,j]=((2*n+1)*x*V[n,j]-n*V[n-1,j])/(n+1)
    Y=Z*V
    U=arb_mat([[Y[r,i+1] for i in range(len(t))] for r in rows])
    rs=[max(abs(Y[r,j]).upper() for j in range(len(t)+1)) for r in rows]
    E=arb_mat([[Y[r,j+1]/rs[i] for j in range(len(t))] for i,r in enumerate(rows)])
    print("range", min(rs).str(5), max(rs).str(5),
        "width",max(E[i,j].rad().upper() for i in range(len(t)) for j in range(len(t))).str(6),flush=True)
    Zm=arb_mat([[E[i,j].mid() for j in range(len(t))] for i in range(len(t))]).inv()
    C=arb_mat([[Zm[i,j]/rs[j] for j in range(len(t))] for i in range(len(t))])
    I=arb_mat([[int(i==j) for j in rows] for i in rows])
    solve= -C*arb_mat([[Y[r,0]] for r in rows])
    total=sum(abs(solve[j,0]) for j in range(len(t)))
    W=Y*arb_mat([[A(1)]]+solve.tolist())
    f2=sum(abs(W[j,0]).upper()**2 for j in range(2,N)).sqrt()
    high=sum(abs(W[j,0])*(j-1)**2*A(2*j-3).sqrt() for j in range(18,N))
    p1=A(1)+sum(t[j]*solve[j,0] for j in range(len(t)))
    print("flat",lo,hi,L,last,"TV",total.str(10),"f2",f2.str(9),"high",high.str(7),
          "amp1",p1.str(10),"inv",norm(C).str(8),"def",norm(C*U-I).str(4),
          "size",norm(Y).str(8),flush=True)
    print("head",*(W[j,0].str(6) for j in range(2,11)),flush=True)
    print("controls",*[x[0].str(17) for x in solve.tolist()],flush=True)
    assert norm(Y)<A("1e20") and norm(C*U-I)<A("1e-30")
    assert all(abs(W[j,0])<A("1e-23") for j in rows)
    assert all(solve[j,0].is_finite() for j in range(len(t)))
    assert abs(W[159,0])<A("1e-12")
    assert (max(abs(Y[i,j]).upper() for i in (0,1) for j in range(len(t)+1))) < A('1e5')

path=Path(__file__).parent/'devcloud'/'control-1418'/'20261222T061805Z-f8330921.txt'
for line in path.read_text().splitlines():
    if line.startswith("cols "):
        lo,hi,L,last,keep,t=json.loads(line[5:],parse_float=str)
        if keep and lo=="-1.0":solve(lo,hi,L,last,t)
