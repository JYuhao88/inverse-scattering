"""Check the two rows with M=2 by the signed source and imaginary projection."""
from pathlib import Path
import json
import numpy as np
from math import comb
from flint import arb as A, acb as C, ctx
ctx.prec = 200
data, = (Path(__file__).parent/"devcloud/corner-1445").glob("*.txt")


def verify(z):
    assert len(z)==25 and all(v==0 for i,v in enumerate(z) if i not in (0,1,2,9,10,11,12))
    R,a,b=z[0],z[2],z[1].exp()
    d,c=C(z[11],z[12]),C(z[9],z[10])
    assert b>1 and a>abs(d)+2*abs(c) and R>a*b+abs(d)+abs(c)
    p=[c,a+d,C(2*R),a+d.conjugate(),c.conjugate()]
    for guess in sorted(np.roots([complex(t) for t in p[::-1]]),key=lambda t:-abs(t)):
        if abs(guess)<1: continue
        u=C(float(guess.real),float(guess.imag))
        r=A(2)**-28
        shift=[sum(p[l]*comb(l,j)*u**(l-j) for l in range(j,5)) for j in range(5)]
        if not (abs(shift[1])*r>abs(shift[0])+sum(abs(shift[i])*r**i for i in range(2,5))):continue
        v=u+C(A(0,r),A(0,r))
        T=abs(v)
        if not T>1: continue
        lam=v/T
        df=a*lam-d/lam/T**2-2*c/lam**2/T**3
        dg=-a/lam/T**2+d.conjugate()*lam+2*c.conjugate()*lam**2*T
        if not (abs(dg)>abs(df)>0 and a*abs(lam.imag)>abs(d)):continue
        for j in range(21,61):
            h=A(j)/10
            if not R-a*abs(lam.real)*h-abs(d)-abs(c)>0:continue
            if not b*abs(lam.imag)>1:continue
            if not a*abs(lam.imag)*(h-b)>2*(abs(d)+abs(c)):continue
            return [float(T),float(lam.real),float(lam.imag),float(h),float(abs(df/dg))]


passed=0
for row in data.read_text().splitlines():
    if row.startswith(('fine 0 ','coarse 0 ')):
        mesh,j,body=row.split(' ',2)
        ans=verify(json.loads(body,parse_int=A,parse_float=A))
        print(mesh,j,ans)
        passed+=int(ans is not None)
print('checked',passed,'of 2')
