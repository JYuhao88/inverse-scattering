"""Audit every stored radial pair in the two continuation runs.
Exact decimal coefficient interpretation. Lower bound on all polar angles.
"""
from pathlib import Path
from flint import arb as A,ctx
import json
ctx.prec=160
T=Path(__file__).parent/'devcloud'/'control-1418'
N=512
m=31
def grid():
    for j in range(N+1):
        t=(j*A.pi()/N).cos()
        P=[A(1),t]
        for n in range(1,m-1):
            P.append(((2*n+1)*t*P[n]-n*P[n-1])/(n+1))
        yield P
G=list(grid())
def lower(x):
    # |d/dtheta P_n(cos theta)| <= n, from the positive cosine expansion.
    y=[v*A(2*n+1).sqrt() for n,v in enumerate(x)]
    E=sum(n*abs(t) for n,t in enumerate(y))*A.pi()/(2*N)
    z=[sum(i*p for i,p in zip(y,P)).lower() for P in G]
    assert all(b.is_finite() for b in z)
    return min(z)-E
for f in ("20261222T062622Z-df07e80a","20261222T062851Z-ab6e1c05"):
    data=[]
    for line in (T/(f+'.txt')).read_text().splitlines():
        if not line.startswith(('point ','last ')):continue
        r,lo,p,j,u,x=json.loads(line.split(' ',1)[1],parse_float=str)
        assert p==7 and r<=m
        x=list(map(A,x))
        a=x[1:1+p]+[A(0)]*(r-p)
        b=x[1+p:1+p+r]
        a[0]+=A(".70480470525923024")
        b[0]+=A("6.987990012438817")
        z=lower(a)
        g=lower([w-v for v,w in zip(a,b)])
        data.append((z.lower(),g.lower()))
        if line.startswith('last '):
            print("all saved",f,r,lo,len(data),min(q[0] for q in data).str(8),min(q[1] for q in data).str(8),flush=True)
            assert all(a>0 and b>0 for a,b in data)
            data=[]
    assert not data
