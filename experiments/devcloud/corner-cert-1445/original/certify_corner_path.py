"""Decimal rows; NumPy suggests disks and directions, Arb checks every inequality."""
from pathlib import Path
import json
import numpy as np
from math import comb
from flint import arb as A, acb as C, ctx
ctx.prec = 200
data, = (Path(__file__).parent/"devcloud/corner-1445").glob("*.txt")


def verify(z):
    assert len(z)==25 and all(v==0 for i,v in enumerate(z) if i not in (0,1,2,7,8,9,10,11,12))
    R,a,b = z[0],z[2],z[1].exp()
    c = [C(0),C(z[11],z[12]),C(z[9],z[10]),C(z[7],z[8])]
    M = 2 if c[3]==0 else 3
    assert b>1 and a>sum(i*abs(k) for i,k in enumerate(c)) and R>a*b+sum(map(abs,c))
    p = [C(0) for i in range(2*M+1)]
    p[M]=C(2*R)
    for j in range(1,M+1):
        p[M-j]=c[j]+(a if j==1 else 0)
        p[M+j]=p[M-j].conjugate()
    roots = np.roots([complex(t) for t in p[::-1]])
    for guess in sorted(roots,key=lambda x:-x.real/abs(x)):
        if abs(guess)<1: continue
        u=C(float(guess.real),float(guess.imag))
        # Rouche on disk with radius 2^-28
        r=A(2)**-28
        shift=[sum(p[l]*comb(l,j)*u**(l-j) for l in range(j,2*M+1)) for j in range(2*M+1)]
        if not (abs(shift[1])*r > abs(shift[0])+sum(abs(shift[i])*r**i for i in range(2,2*M+1))): continue
        e=A(0,r)
        v=u+C(e,e)
        T=abs(v)
        if not T>1: continue
        lam=v/T
        if not (R+a*lam.real*(b*b*T if lam.real<0 else 1)-sum(map(abs,c))>0): continue
        df=a*lam-sum(j*c[j]/lam**j/T**(j+1) for j in range(1,M+1))
        dg=-a/lam/T**2+sum(j*c[j].conjugate()*lam**j*T**(j-1) for j in range(1,M+1))
        if not (abs(dg)>abs(df)>0): continue
        # (f(t)+g(t))*t^M/(T-t)
        q=[C(0) for _ in range(2*M)]
        for i in range(2*M-1,-1,-1):
            q[i]=(q[i+1]*T if i<2*M-1 else 0)-p[i+1]*lam**(i+1-M)
        for ang in [0]+list(range(-178,181,2)):
            w=complex(np.exp(-1j*np.pi*ang/180))
            w=C(float(w.real),float(w.imag))
            if not (a*(w*lam).real>abs(w)*sum(j*abs(t) for j,t in enumerate(c))):continue
            # coefficients of (1+x)^(2M-1) q((1+Tx)/(1+x))
            n=len(q)-1
            y=[(w*v).real for v in q]
            cert=[sum(y[j]*comb(j,l)*comb(n-j,h-l)*T**l
                   for j in range(n+1) for l in range(max(0,h-n+j),min(j,h)+1)) for h in range(n+1)]
            if all(t>0 for t in cert):
                return [float(T),float(lam.real),float(lam.imag),ang,float(abs(df/dg))]
    return None


passed=0
for row in data.read_text().splitlines():
    if row.startswith(('fine ','coarse ')):
        mesh,j,body=row.split(' ',2)
        ans=verify(json.loads(body,parse_int=A,parse_float=A))
        print(mesh,j,ans)
        passed+=int(ans is not None)
print('checked',passed,'of 15')
