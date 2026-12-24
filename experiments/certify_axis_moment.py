"""Arb, radial enclosures and the polar-section moment test. DevCloud only."""
from flint import arb as A, acb as C, ctx
from pathlib import Path
import json
ctx.prec=192
N=2048
xs=[(A.pi()*i/N).cos() for i in range(N+1)]


def radial(a,x):
    f,g=A(1),x
    out=a[0]+a[1]*A(3).sqrt()*g
    for n in range(2,len(a)):
        f,g=g,((2*n-1)*x*g-(n-1)*f)/n
        out += A(2*n+1).sqrt()*a[n]*g
    return out


def range_bound(a):
    b=[radial(a,x) for x in xs]
    L=sum(abs(u)*A(2*n+1).sqrt()*n*n for n,u in enumerate(a))
    err=L*(A.pi()/N)**2/8
    return (min(x.lower() for x in b)-err).lower(),(max(x.upper() for x in b)+err).upper()


def check(z):
    assert len(z)==17
    a,b=z[:9],[z[9],A(0)]+z[10:]
    i,h=range_bound(a)
    l,H=range_bound(b)
    delta,_=range_bound([u-v for u,v in zip(b,a)])
    print("geometry",*(x.str(8) for x in (i,h,l,H,delta)),flush=True)
    assert i>A('.30') and delta>A('.6')
    if h>=l:
        print("no full circle")
        return
    # exact trigonometric integration via roots of unity. Degree <=9*n.
    for n in range(2,120):
        J=10*n
        total=A(0)
        for j in range(J//2+1):
            ang=A(2*j)*A.pi()/J
            total+=(1 if j in (0,J//2) else 2)*radial(b,ang.cos())**n*(n*ang).cos()
        y=abs(total/J).lower()
        if y>h**n*(2*n*(H/h).log()+1):
            print("violated",n,y.str(10),(h**n*(2*n*(H/h).log()+1)).str(10))
            break
    else:
        print("no violation")

for p in sorted((Path(__file__).parent/"devcloud/axis-1443").glob('*.txt')):
    print(p.name,flush=True)
    for line in p.read_text().splitlines():
        if line.startswith('center '):
            check(json.loads(line[7:],parse_float=A,parse_int=A))
print("finished",flush=True)
