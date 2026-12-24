"""Uniform interval exclusion for an infinite-dimensional neighborhood.
All polynomials and path boxes after root seeding use Arb.
"""
from pathlib import Path
import json
from math import comb
import numpy as np
from flint import arb as A, acb as C, ctx
ctx.prec=180

def geometry(payload):
    z=json.loads(payload,parse_int=A,parse_float=A)
    d=(len(z)-1)//4
    assert 4*d+1==len(z)
    modes=[1]+list(range(1-d,0))+list(range(2,d+2))
    b=z[1].exp()
    assert b>1
    g=dict(zip(modes,[C(z[2])]+[C(z[i],z[i+1]) for i in range(3,len(z),2)]))
    c={m:t*b**(-2*max(m-1,0)) for m,t in g.items()}
    h={m:t*b**m for m,t in c.items()}
    h[0]=C(z[0])
    p=[h.get(m,C(0))+h.get(-m,C(0)).conjugate() for m in range(-d-1,d+2)]
    return z[0],d,b,c,h,p

def roots(p,b,tol):
    guesses=np.roots([complex(t) for t in p[::-1]])
    for t in guesses:
        if not 1.<abs(t)<float(b): continue
        u=C(float(t.real),float(t.imag))
        rp=tol/64
        q=[sum(p[k]*comb(k,j)*u**(k-j) for k in range(j,len(p))) for j in range(len(p))]
        if not abs(q[1])*rp>abs(q[0])+2*tol*(abs(u)+rp)**((len(p)-1)//2)+sum(abs(a)*rp**j for j,a in enumerate(q) if j>=2):
            continue
        z=u+C(A(0,rp),A(0,rp))
        if abs(u)-rp>1 and abs(u)+rp<b-tol and abs(z)>1 and abs(z)<b-tol: yield z

def run(name,payload,tol):
    R,d,b,c,h,p=geometry(payload)
    def df(z): return sum(m*a*z**(m-1) for m,a in h.items() if m)
    def dg(z): return sum(-m*a.conjugate()*z**(-m-1) for m,a in h.items() if m)
    def F(z): return sum(a*z**m for m,a in h.items())
    D=sum(abs(a) for a in c.values())
    N=2048
    length=sum(abs(a)*abs(m) for m,a in c.items())*A.pi()/N
    assert R>D
    circ=None
    def check(x):
        nonlocal circ
        if abs(x)>D+2*tol: return True
        if circ is None:
            circ=[sum(a*u**m for m,a in c.items()) for u in
                  [(C(0,2*i*A.pi()/N)).exp() for i in range(N)]]
        return all(abs(x-y)>length+2*tol for y in circ)
    count=0
    def clear(z,i=0):
        nonlocal count
        count+=1
        w=F(z)
        return check(w-R) and check(-(w+R).conjugate())
    def path(a,b,dep):
        if count>5000: return False
        mid=(a+b)/2
        # axis-aligned box around the straight segment, including endpoint radii
        z=mid+C(A(0,abs((b-a).real)/2),A(0,abs((b-a).imag)/2))
        if clear(z): return True
        if not dep: return False
        return path(a,mid,dep-1) and path(mid,b,dep-1)
    sel=[]
    for z in roots(p,b,tol):
        a1,a2=abs(df(z)),abs(dg(z))
        if not (a1>a2+2*tol and a2>tol): continue
        lam=z/abs(z)
        wv=complex(z)
        vals=np.linspace(wv/abs(wv),wv,200)
        Y=sum(complex(a)*vals**m for m,a in h.items())
        gap=float(np.min(np.minimum(abs(Y-float(R)),abs(Y+float(R)))))
        sel.append((gap,z,lam,a1,a2))
    print('roots',name,len(sel),float(b),float(D),flush=True)
    for gap,z,lam,a1,a2 in sorted(sel,key=lambda x:-x[0]):
        count=0
        if path(lam,z,16):
            print('verified',name,float(tol),count,z.real,z.imag,abs(z),a1,a2,flush=True)
            return True
    print('unknown',name,flush=True)
    return False

def main():
    root=Path("experiments/devcloud/joint-1459")
    cases={}
    for f in sorted(root.glob("*.txt")):
        rows=f.read_text().splitlines()
        for row in rows:
            if row.startswith("finepoint ") and ("joint_rim" in rows[3] or "joint_budget" in rows[3]):
                _,name,body=row.split(' ',2)
                if sum(s.startswith("arb-geometry "+name+" ") for s in rows)==2:
                    cases[name]=body
    for f in sorted(root.glob("axis1.dat")):
        for row in f.read_text().splitlines():
            _,name,body=row.split(' ',2)
            assert name not in cases or cases[name]==body
            cases[name]=body
    n=0
    for name,body in cases.items():
        for m in [2,3,4,5,6]:
            if run(name,body,A(10)**(-m)):
                n+=1
                break
    assert len(cases)>0
    print("complete",n,"of",len(cases),flush=True)
if __name__=='__main__': main()
