"""Check the finite singular indicial table on the same certified analytic boxes."""
import certify_moved_axis as base
from flint import arb as A, acb as C, ctx
import json


def check(z, data):
    ctx.prec=192
    n=(len(z)-1)//4+1
    modes=list(range(2-n,0))+list(range(2,n+1))
    R,a,b=z[0],z[2],z[1].exp()
    rad=base.ETA
    Q=b*b*A(1,A(1)/10**8)
    co={0:C(R),1:C(a)}
    co.update({m:C(z[h],z[h+1])*b**(-2*max(0,m-1)) for m,h in zip(modes,range(3,len(z),2))})
    high=R+sum(abs(c)*Q.sqrt()**m for m,c in co.items() if m)+rad
    assert high<80
    # data reports exactly the two binary64 coordinates supplied to acb.
    u=C(data[0],data[1])
    v=u+C(A(0,rad),A(0,rad))
    # x'/y' on the ray is v F'(v) / (v d/dv [F^*(1/v)]).
    err=abs(v)*10*rad
    e=C(A(0,err),A(0,err))
    zeta=(sum(m*c*v**m for m,c in co.items())+e)/(
        sum(-m*c.conjugate()*v**(-m) for m,c in co.items())+e)
    assert abs(zeta)<A(1)/4
    bad=[]
    low=A(1)
    for m in range(1,97):
        for j in range(2*m):
            # degree j, a_0=1, recurrence in powers of x/y
            s=C(1)
            for l in range(j-1,-1,-1):
                s=1-s*zeta*((j-l)*(2*l+1-2*m))/((l+1)*(2*j-2*l-1-2*m))
            margin=abs(s).lower()
            if not margin>0:
                # Centered Taylor coefficients avoid cancellation from repeated interval inputs.
                u=C(zeta.real.mid(),zeta.imag.mid())
                h=abs(zeta-u).upper()
                c=[C(1)]
                for l in range(j-1,-1,-1):
                    a=-A((j-l)*(2*l+1-2*m))/((l+1)*(2*j-2*l-1-2*m))
                    c=[C(1)+a*u*c[0]]+[a*(c[i-1]+u*c[i]) for i in range(1,len(c))]+[a*c[-1]]
                margin=(abs(c[0])-sum(abs(c[i])*h**i for i in range(1,len(c)))).lower()
                print('centered',m,j,margin)
            if not margin>0:
                bad.append((m,j))
            elif margin<low:
                low=margin
    print('modes',high,zeta,'low',low,'failures',len(bad),bad[:4])
    return not bad


if __name__=='__main__':
    passed=[]
    for tag,body in base.rows():
        def hooked(*args):
            if args[0]=='success':
                witness.append(args[2:])
            print(*args)
        witness=[]
        base.print=hooked
        assert base.test(tag,body) and len(witness)==1
        passed.append(check(json.loads(body,parse_int=A,parse_float=A),witness[0]))
    print('all angular modes',sum(passed),'of',len(passed))
    assert len(passed)==13 and all(passed)
