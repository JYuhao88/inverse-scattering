"""Floating search with projected spectral constraints, for remote runs."""
from cross_impedance import (np, linalg, modes, grids, project, evaluate, report, base,
                             check, json, scale)


def guard(z):
    m=modes(z)
    b=np.abs(z[3::2]+1j*z[4::2])
    return np.array([z[2]-abs(m)@b,z[0]-np.exp(2*z[1])*(z[2]+b[m>0].sum())-b[m<0].sum()])


def stepdir(y,z):
    v,M,N=y[:3]
    s=scale(z)
    m=modes(z)
    T=(N/s[:,None])*np.r_[1.,1.,1.,np.repeat(np.exp(np.maximum(m-2,0)*z[1]),2)][:,None]
    # Work in a rescaled tangent frame to penalize growth at the auxiliary wall.
    Q,R=linalg.qr(T,mode='economic')
    B=linalg.solve_triangular(R.T,M.T,lower=True).T
    mu=.00012
    u=-linalg.solve(B.T@B+mu*np.eye(B.shape[1]),B.T@v,assume_a='pos')
    u/=max(1.,linalg.norm(u)/1.35)
    return N@linalg.solve_triangular(R,u),-(B@u)@v,linalg.norm(B.T@v)


def run(tag,R,phi):
    m,side=int(tag[0]),int(tag[1])
    p,q=grids(2*m-1+side)
    z=project(base(m,R,phi),p)
    y=evaluate(z,p)
    report('start',tag,y)
    print('guard',tag,*guard(z),flush=True)
    if min(guard(z))<.02:
        return
    for j in range(18):
        a,pred,grad=stepdir(y,z)
        for h in 2.**(-np.arange(12)):
            if min(guard(z+h*a))<.02:
                continue
            try:
                w=project(z+h*a,p)
                if min(guard(w))<.02:
                    continue
                yy=evaluate(w,p)
            except (ArithmeticError,ValueError):
                continue
            if yy[3][4]>.04 and yy[3][5]>.00015 and (
                    y[3][0]**2-yy[3][0]**2>.08*pred*h):
                z,y=w,yy
                report('iter',tag,y)
                print('step',tag,j+1,h,pred,grad,*guard(z),flush=True)
                break
        else:
            print('stopped',tag,j,pred,grad,*guard(z))
            break
    print('point',tag,json.dumps(z.tolist()),flush=True)
    print('diff',tag,check(z,p,y))
    report('frozen',tag,evaluate(z,q))
    w=project(z,q)
    print('shift',tag,linalg.norm(w-z),*guard(w),flush=True)
    report('refine',tag,evaluate(w,q))
    print('finepoint',tag,json.dumps(w.tolist()),flush=True)


if __name__=='__main__':
    print('key tag err trace inner impedance ratio gap projection defect condS condJ shape rho jac grad R ell a')
    for args in [('51a',42.,2.67),('61a',42.,.37),('41a',56.,.37),('50b',55.,.37)]:
        try:
            run(*args)
        except (ArithmeticError,ValueError) as e:
            print('aborted',args,e,flush=True)
    print('done')
