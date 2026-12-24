"""Validate single-frequency dual bounds for every admitted direction.
Arb proof uses only the raw trial coefficients in the synchronized receipt.
"""
from certify_sphere_steer import A, Q, c, v, shape, ii
from pathlib import Path
import json
path=Path(__file__).parent/'devcloud'/'control-1418'/'20261222T061349Z-88cb0a6e.txt'
data={}
for line in path.read_text().splitlines():
    if line.startswith("raw "):
        lo,q,m,r,n,x=json.loads(line[4:],parse_float=str)
        data.setdefault((str(lo),str(q)),[]).append((m,r,n,x))

def make(r,n,x):
    f=[A(0)]*(n[-1]+4)
    err=A(0)
    cost=A(0)
    for j,lam in zip(n,x):
        if str(lam)=="0.0":continue
        terms={k:-ii*c*w*v[k] for k,w in Q[j].items()}
        terms[j]=v[j]
        col=(lambda z:z.real) if r else (lambda z:z.imag)
        cr=(lambda z:z.imag) if r else (lambda z:z.real)
        scale=A(lam)/col(sum(terms.values()))
        cost+=abs(scale)*sum(abs(a) for a in shape(j).values())
        for k,y in terms.items():
            f[k]+=scale*col(y)
            err+=abs(scale*cr(y))
    return f,err,cost

def verify(lo,q,rows):
    L=4800
    lo,q=A(lo),A(q)
    columns=[make(r,n,x) for m,r,n,x in rows]
    hi=max(len(f) for f,e,cost in columns)-1
    vmax=[A(0)]*len(rows)
    for i in range(L+1):
        t=((q+lo)+(q-lo)*(i*A.pi()/L).cos())/2
        W=[A(1),t]
        for j in range(1,hi):
            W.append(((2*j+1)*t*W[-1]-j*W[-2])/(j+1))
        for j,(f,e,cost) in enumerate(columns):
            y=abs(sum(s*u for s,u in zip(W,f))).upper()
            assert y.is_finite()
            vmax[j]=max(y,vmax[j])
    for j,(f,e,cost) in enumerate(columns):
        m,r,n,x=rows[j]
        fac=1/(1-4*hi**2*A.pi()**2/(8*L*L))
        peak=sum(f)
        p=peak/((vmax[j]*fac+e))
        d=cost/((vmax[j]*fac+e))
        print("dualcert",lo.str(5),q.str(5),m,r,"peak",p.str(12),
              "price",d.str(12),"cross",e.str(6),"gain",(p-A(m)*d).str(10),flush=True)
        assert e<A("1e-7")*(vmax[j]*fac+e) and peak>0 and vmax[j]*fac+e>A('.001')
assert len(data)==3 and all(len(r)==8 for r in data.values())
for (lo,q),rows in data.items():verify(lo,q,rows)
