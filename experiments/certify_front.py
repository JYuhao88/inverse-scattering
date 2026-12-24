"""Check each stage geometry in the four 1442 jobs (decimal inputs, DevCloud)."""
from pathlib import Path
from flint import arb as A, acb as C, ctx
import json

ctx.prec = 160
n = 512
d = A.pi()/n
grid = [C(0,2*j*d).exp() for j in range(n)]
eps = A('0.0001')


def check(z):
    R, ell, base = z[:3]
    assert len(z) == 25 and ell>0 and base>0
    f = {1:C(base)}
    for m,a,b in zip(list(range(-5,0))+list(range(2,8)),z[3::2],z[4::2]):
        f[m] = C(a,b)*(-2*max(m-1,0)*ell).exp()
    curves = []
    slacks = []
    for t in [A(0),ell]:
        b = {m:u*(m*t).exp() for m,u in f.items()}
        s = [sum(abs(v)*abs(m)**j for m,v in b.items()) for j in range(3)]
        a = sum(abs(m*v)*(abs(m)-(1 if m>0 else -1))/2 for m,v in b.items())
        e = sum(abs(m*v)*(2*m*m-3*m+1)/6 for m,v in b.items())
        loss = 2*d*d*(a*a+s[1]*e)
        drift = d*sum(abs((m-1)*v) for m,v in b.items())
        y = [sum(v*w**m for m,v in b.items()) for w in grid]
        L = [sum(m*v*w**m for m,v in b.items()) for w in grid]
        wind = min((v*w.conjugate()).real.lower() for v,w in zip(y,grid))-drift
        gap = min(abs(v).lower() for v in L)**2
        for i in range(n):
            for j in range(i):
                gap = min(gap,(abs(y[i]-y[j])/abs(grid[i]-grid[j])).lower()**2)
        assert gap > loss
        slacks.extend([wind-eps,(gap-loss).sqrt()-A.pi()*eps/2,
                       R+min(v.real.lower() for v in y)-d*s[1]-eps])
        curves.append((y,s))
    err = d*d*sum(s[1]**2+(curves[0][1][0]+curves[1][1][0])*s[2] for y,s in curves)
    dist = min(abs(u-v).lower() for u in curves[0][0] for v in curves[1][0])**2-err
    assert dist>0
    slacks.append(dist.sqrt()-2*eps)
    assert all(x>A('.001') for x in slacks)
    print('remaining bounds',*(x.lower().str(8) for x in slacks),flush=True)


for src in sorted((Path(__file__).parent/'devcloud/front-1442').glob('*.txt')):
    lines = [row for row in src.read_text().splitlines() if row.startswith('point ')]
    assert len(lines)==4
    for j,row in enumerate(lines):
        print(src.name,j+1,flush=True)
        check(json.loads(row[6:],parse_float=A,parse_int=A)[0])
print('all stages verified',flush=True)
