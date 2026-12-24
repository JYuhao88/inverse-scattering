"""Projection with the full star test. Arb certificate for decimal geometry only."""
from cross_star import star, run
from cross_impedance import spectrum, scale, np, linalg, json
from pathlib import Path
from flint import arb, acb, ctx
ctx.prec=128


def correction(z,p):
    for _ in range(14):
        if z[1]<.18 or z[1]>2.7 or z[2]<.25 or min(star(z))<.04:
            raise ArithmeticError('star')
        e,T=spectrum(z,p,False)
        if linalg.norm(e)<3.e-9:
            return z
        s=scale(z)
        z=z-s*linalg.lstsq(T*s,e)[0]
    raise ArithmeticError('projection')


def certify(tag,s):
    z=json.loads(s,parse_float=arb,parse_int=arb)
    d=(len(z)-1)//4
    m=list(range(1-d,0))+list(range(2,d+2))
    assert len(m)*2+3==len(z) and z[1]>0 and z[2]>0
    n=1024
    for t in (0,2):
        b=[acb(z[i],z[i+1])*(z[1]*(t*(k-1)-2*max(k-1,0))).exp()
           for k,i in zip(m,range(3,len(z),2))]
        gap=z[2]-sum(abs(a) for a in b)
        rho=z[0]-(z[1]*t).exp()*(z[2]+sum(abs(a) for a in b))
        u=list(zip([1]+m,[acb(z[2])]+b))
        a0,a1,a2=[sum(abs(v)*abs(k-1)**j for k,v in u) for j in range(3)]
        e0,e1,e2=[sum(abs(v)*abs(k)*abs(k-1)**j for k,v in u) for j in range(3)]
        loss=(a2*e0+2*a1*e1+a0*e2)*(arb.pi()/n)**2/2
        val=[]
        for i in range(n):
            x=acb(0,2*i*arb.pi()/n).exp()
            cols=[(k,v*x**(k-1)) for k,v in u]
            f=sum(v for k,v in cols)
            g=sum(k*v for k,v in cols)
            val.append(((g*f.conjugate()).real-loss).lower())
        assert gap>0 and rho>0 and min(val)>0
        print('arb-geometry',tag,t,gap.lower(),rho.lower(),min(val),flush=True)


if __name__=='__main__':
    import cross_star
    cross_star.project=correction
    data=Path('experiments/devcloud/star-1449/20261222T204247Z-d43c1f1b.txt').read_text().splitlines()
    for line in data:
        if line.startswith('finepoint '):
            _,tag,s=line.split(' ',2)
            certify(tag,s)
    print('key tag err trace inner impedance ratio gap projection defect condS condJ shape rho jac grad R ell a')
    seeds={row.split()[1]:json.loads(row.split(' ',2)[2]) for row in data if row.startswith('point ')}
    def verify_report(*args,**kwargs):
        print(*args,**kwargs)
        if args[0]=='finepoint':
            certify('end-'+args[1],args[2])
    cross_star.print=verify_report
    for tag in ['61a','50b']:
        try:
            run(tag,np.array(seeds[tag]))
        except (ArithmeticError,ValueError) as ex:
            print('aborted',tag,ex,flush=True)
    print('done')
