"""Floating continuation on the projected doublet. Only final geometry uses Arb."""
from cross_finish import correction,certify
from cross_star import star
from cross_impedance import (np, modes, grids, evaluate, report, check,
                             json, scale, linalg)
from scipy.optimize import minimize
from pathlib import Path


def grid(z):
    m=modes(z)
    k=np.r_[1,m]
    a=np.arange(256)*2j*np.pi/256
    b=z[3::2]+1j*z[4::2]
    angles=[]
    for t in [0,2]:
        e=np.r_[z[2],b*np.exp(z[1]*(t*(m-1)-2*np.maximum(m-1,0)))]
        f=np.exp(a[:,None]*(k-1)[None,:])
        angles.extend(((f@e).conj()*(f@(k*e))).real)
    return np.array(angles)


def direction(y,z,rad,wide):
    v,M,N=y[:3]
    s=scale(z)
    m=modes(z)
    d=np.r_[1.,1.,1.,np.repeat(np.exp(np.maximum(m-2,0)*z[1]),2)]
    if wide:
        d[3:][np.repeat(abs(m)>7,2)]*=.12
    T=(N/s[:,None])*d[:,None]
    _,R=linalg.qr(T,mode='economic')
    H=linalg.solve_triangular(R.T,N.T,lower=True).T
    B=linalg.solve_triangular(R.T,M.T,lower=True).T
    U=grid(z)
    h=1.e-5
    J=np.stack([(grid(z+h*u)-grid(z-h*u))/(2*h) for u in H.T],axis=1)
    V=U-.105
    # Linear constraints, retaining only rows that can be active in the trust ball.
    ii=V<=rad*linalg.norm(J,axis=1)
    V,J=V[ii],J[ii]
    n=B.shape[1]
    C=B.T@B+.000035*np.eye(n)
    g=B.T@v
    fac=.15/max(.005,linalg.norm(g))
    con=[dict(type="ineq",fun=lambda x:rad**2-x@x,jac=lambda x:-2*x)]
    if len(V)>0:
        con.append(dict(type="ineq",fun=lambda x:V+J@x,jac=lambda x:J))
    ans=minimize(lambda x:fac*(.5*x@C@x+g@x),np.zeros(n),
                 jac=lambda x:fac*(C@x+g),constraints=con,method="SLSQP",
                 options=dict(ftol=1.e-11,maxiter=150))
    u=ans.x
    if (not ans.success or -g@u<=0):
        return None
    return H@u,-g@u,linalg.norm(g),linalg.norm(u),int(((V+J@u)<1.e-5).sum())


def run(tag,z,wide):
    p,q=grids(2*int(tag[0])-1+int(tag[1]))
    z=correction(z,p)
    y=evaluate(z,p)
    report('start',tag,y)
    rad=1.75
    for j in range(32):
        a=direction(y,z,rad,wide)
        if a is None:
            print('qpfail',tag,j,rad,*star(z),flush=True)
            break
        u,pred,grad,size,active=a
        for h in 2.**(-np.arange(9)):
            if min(star(z+h*u))<.04:
                continue
            try:
                w=correction(z+h*u,p)
                yy=evaluate(w,p)
            except (ArithmeticError,ValueError):
                continue
            frac=(y[3][0]**2-yy[3][0]**2)/(2*pred*h)
            if yy[3][4]>.04 and yy[3][5]>.00015 and frac>.04:
                z,y=w,yy
                report('iter',tag,y)
                print('step',tag,j+1,h,pred,grad,frac,rad,size,active,*star(z),flush=True)
                if h<=.25:
                    rad=max(.25,.65*rad)
                elif h==1. and frac>.6:
                    rad=min(2.4,1.35*rad)
                break
        else:
            print('stopped',tag,j,pred,grad,*star(z),flush=True)
            break
    print('point',tag,json.dumps(z.tolist()),flush=True)
    print('diff',tag,check(z,p,y))
    report('frozen',tag,evaluate(z,q))
    w=correction(z,q)
    print('shift',tag,linalg.norm(w-z),*star(w),flush=True)
    report('refine',tag,evaluate(w,q))
    log=json.dumps(w.tolist())
    print('finepoint',tag,log,flush=True)
    certify(tag,log)


if __name__=='__main__':
    print('key tag err trace inner impedance ratio gap projection defect condS condJ shape rho jac grad R ell a')
    data=Path('experiments/devcloud/finish-1449/20261222T204510Z-d720862a.txt').read_text().splitlines()
    seeds={row.split()[1]:json.loads(row.split(' ',2)[2]) for row in data if row.startswith('point ')}
    for w in [False,True]:
        for tag in ['61a','50b']:
            try:
                run(tag+str(int(w)),np.array(seeds[tag]),w)
            except (ArithmeticError,ValueError) as ex:
                print('aborted',tag,ex,flush=True)
    print('done')
