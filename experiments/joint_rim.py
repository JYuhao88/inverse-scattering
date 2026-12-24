"""Follow the rim endpoint through increasing chamber resolution, using a
constrained normal correction. Only the shape is interval-checked.
"""
from joint_budget import (np, frame, linalg, SimpleNamespace, guards, marg,
    chamber, read, report, certify, json, Path, optimize)
from cross_triple import vech

def corr(z,p):
    for k in range(12):
        e,T,*_,gap=chamber(z,p)
        A=frame(z)
        B=T@A
        f=vech(np.diag(e))
        s=linalg.svdvals(B)
        d=linalg.lstsq(B,-f)[0]
        print('project',p.n,k,linalg.norm(e),gap,s[-1],marg(z),
              linalg.norm(d),marg(z+A@d),flush=True)
        if linalg.norm(e)<8.e-10: return z
        h,H=guards(z,1024)
        i=h<.4
        L=H[i]@A
        if marg(z+A@d)<.004 or np.min(h[i]+L@d)<.0045:
            eq=optimize.LinearConstraint(B,-f,-f)
            con=optimize.LinearConstraint(L,.006-h[i],np.inf)
            op=optimize.minimize(lambda x:x@x/2,d,method='SLSQP',
                jac=lambda x:x,constraints=[eq,con],
                options={'ftol':1.e-12,'maxiter':200})
            if not op.success: raise ArithmeticError(op.message)
            d=op.x
            print('constrained',linalg.norm(d),marg(z+A@d),flush=True)
        for alpha in 2.**(-np.arange(13)):
            w=z+alpha*(A@d)
            if marg(w)>min(.003,.7*marg(z)):
                z=w
                break
        else: raise ArithmeticError("guard")
    raise ArithmeticError("convergence")

def run():
    f=Path('experiments/devcloud/joint-1459/seed-61a.dat').read_text()
    z0=np.array(json.loads(f.split(' ',2)[2]))
    z=z0
    for n,m,l,r in [(208,27,20,334),(240,31,22,380),(272,35,25,428)]:
        p=SimpleNamespace(first=11,base=11,n=n,m=m,l=l,steps=r,nb=80)
        z=corr(z,p)
        print('shift',n,linalg.norm(np.linalg.solve(frame(z0),z-z0)),flush=True)
        report("fine-%d"%n,read(z,p,0.))
        s=json.dumps(z.tolist())
        print('finepoint',n,s,flush=True)
        try: certify(str(n),s)
        except AssertionError: print("unverified",n,flush=True)
    print('complete')
if __name__=='__main__': run()
