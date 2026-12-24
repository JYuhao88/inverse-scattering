"""Arb certificate for two complex zero traces on the 1410 meridian maps.
Run through experiments/run_remote.py. No floating point proof decisions.
"""
from pathlib import Path
import json
import hashlib
import flint
from flint import arb, acb, ctx

ROOT = Path(__file__).resolve().parent/'devcloud'/'whole-1410'
ctx.prec = 192
pi = arb.pi()


def data():
    for suffix in ['17a2f34f','44ddb4e4']:
        file,=ROOT.glob('*-'+suffix+'.txt')
        rows=[]
        for line in file.read_text().splitlines():
            if line.startswith('point '):
                rows.append(json.loads(line[6:],parse_float=str)['z'])
        assert len(rows)==(12 if suffix=='17a2f34f' else 3)
        print('input',file.name,hashlib.sha256(file.read_bytes()).hexdigest())
        for i,z in enumerate(rows[3::4] if len(rows)==12 else rows):
            yield suffix,i,z


def chart(z,eps):
    R,ell,a,*vals=[arb(v)+arb(0,eps) for v in z]
    assert len(vals)==18 and ell>0 and a>0
    f={0:acb(R),1:acb(a)}
    for j,r,t in zip([-5,-4,-3,-2,1,2,3,4,5],vals[::2],vals[1::2],strict=True):
        f[j+1]=acb(r,t)*(-ell*max(j,0)).exp()
    return R,ell,f


def certify_geometry(ell,f):
    for t in (arb(0),ell):
        a={j:c*(j*t).exp() for j,c in f.items() if j}
        assert a[1].real>sum(abs(c) for j,c in a.items() if j!=1), 'center'
        count=0
        stack=[(0,1)]
        while stack:
            i,n=stack.pop()
            theta=pi*arb(2*i+1,1)/n
            vals=[(j,c*acb(0,j*theta).exp()) for j,c in a.items()]
            X=sum(u for j,u in vals)
            Y=sum(j*u for j,u in vals)
            if (X.conjugate()*Y).real>arb('0.05') and f[0].real+X.real>1:
                count+=1
                continue
            assert n<16384, ('star or axis',t,i,n)
            stack.extend([(2*i,2*n),(2*i+1,2*n)])
        print('angle leaves',count)


def positive(coeffs,tag):
    assert min(coeffs)>=0
    hi=max(coeffs)
    stack=[(0,1)]
    leaves=0
    while stack:
        i,n=stack.pop()
        x=arb(2*i+1,1)/(2*n)
        p=arb(0)
        for j in range(hi,-1,-1):
            p=p*x+coeffs.get(j,0)
        if p>0:
            leaves+=1
            continue
        assert n<65536,(tag,i,n,p)
        stack.extend([(2*i,2*n),(2*i+1,2*n)])
    return leaves


def test(ell,f,j):
    assert f[6].real>0
    phi=(-f[6].arg()+2*j*pi)/6+arb(0,'0.001')
    a={l:c*acb(0,l*phi).exp() for l,c in f.items()}
    assert a[6].real>0
    # 1/v in [0,1] for v>=1, inv=exp(ell)/v in [0,1] for v>=exp(ell).
    re={6-l:c.real for l,c in a.items()}
    n0=positive(re,'positive rho')
    support=sum(abs(c) for l,c in f.items() if l)
    rot=acb(0,-phi).exp()
    sep={6-l:(c*rot).real*(l*ell).exp() for l,c in a.items() if l}
    sep[6]=-support
    n1=positive(sep,'outside')
    # For all 1<=t<=v, lower bound Re g(t) by keeping the negative
    # growing terms as powers of v, the negative decaying ones at t=1.
    s=re.copy()
    for l,c in a.items():
        u=c.real
        h=6+min(0,l)
        s[h]=s.get(h,0)+(u if l==0 else (u-abs(u))/2)
    n2=positive(s,'Goursat')
    print('angle',phi,'leaves',n0,n1,n2)


def main():
    if not __debug__:
        raise RuntimeError('assertions required')
    print('python-flint',flint.__version__,'prec',ctx.prec)
    total=0
    for key,i,z in data():
        print('map',key,i)
        R,ell,f=chart(z,'0.0001')
        try:
            certify_geometry(ell,f)
        except AssertionError as err:
            print('geometry fail',err)
            continue
        for j in (0,1,-1):
            try:
                test(ell,f,j)
                print('proved',key,i,j)
                total+=1
                break
            except AssertionError as err:
                print('ray rejected',j,err)
    print('proved count',total)
    assert total==6


if __name__=='__main__':
    main()
