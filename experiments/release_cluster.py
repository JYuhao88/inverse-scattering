"""Three-mode audit. Only the endpoint geometry is certified with Arb."""
from physical_release import (frame, read, report, marg, linalg, np, coordinates,
    SimpleNamespace, Path, json, pair, beams)
from cross_triple import chamber, vech
from flint import arb, acb, ctx
ctx.prec=144

def certify(tag,s):
    z=json.loads(s,parse_float=arb,parse_int=arb)
    d=(len(z)-1)//4
    m=list(range(1-d,0))+list(range(2,d+2))
    assert len(m)*2+3==len(z) and z[1]>0 and z[2]>0
    n=4096
    for t in (0,1):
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



def polish(z,p,axis=None,sigma=0.):
    for k in range(9):
        if marg(z)<.00025: raise ArithmeticError("rim")
        e,T,X,G,H,gap=chamber(z,p)
        f=np.diag(e)
        if axis is not None:
            a=X.T@axis
            a/=linalg.norm(a)
            f-=sigma*np.outer(a,a)
        A=frame(z)
        if linalg.norm(f)<7.e-10: return z
        z=z-A@linalg.lstsq(T@A,vech(f))[0]
    raise ArithmeticError("iterations")

def triple(z,p):
    e,T,X,G,H,gap=chamber(z,p)
    x,L,dx,dL=[v[0] for v in coordinates(z,[1],p.n)]
    S,J,q,dq,cS,cJ,tr=pair(x,L,dx,dL,p.steps)
    fw=abs(L)**(-.5)
    q=q*fw
    G=G*fw[:,None]
    c=linalg.pinv(G)@q
    r=G@c-q
    B=np.column_stack((c.real,c.imag))
    sig=linalg.svdvals(B)
    print("triple",p.base,*e,linalg.norm(r)/linalg.norm(q),sig[-1]/sig[0],
          gap,linalg.svdvals(T@frame(z))[-1],tr,flush=True)
    return X@linalg.null_space(B.T)[:,0]

def main():
    f=Path('experiments/devcloud/release-1458/20261223T001158Z-4484b76d.txt')
    seeds={row.split()[1]:row.split(' ',2)[2] for row in f.read_text().splitlines()
        if row.startswith('finepoint ')}
    for tag,s in seeds.items():
        certify('seed-'+tag,s)
        z=np.array(json.loads(s))
        p=SimpleNamespace(n=156,m=22,l=17,steps=264,first=2*int(tag[0])-1+int(tag[1]))
        triple(z,p)
        w=polish(z,p)
        print('triple-shift',tag,linalg.norm(linalg.solve(frame(z),w-z)),flush=True)
        axis=triple(w,p)
        print('three',tag,json.dumps(w.tolist()),flush=True)
        certify('three-'+tag,json.dumps(w.tolist()))
        for sign in [-1,1]:
            try:
                q=SimpleNamespace(**vars(p))
                q.first=p.base+int(sign<0)
                v=polish(w,q,axis,.015*sign)
                report('split-'+tag+'-'+str(sign),read(v,q))
                print('splitpoint',tag,sign,json.dumps(v.tolist()),flush=True)
                certify('split-'+tag+'-'+str(sign),json.dumps(v.tolist()))
            except ArithmeticError as e:
                print('skip',tag,sign,e,flush=True)
    print('complete')
if __name__=='__main__':
    main()
