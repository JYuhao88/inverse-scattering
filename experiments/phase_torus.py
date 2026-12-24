"""Projected unit-budget separation on physical wall columns (floating only).
Run with experiments/run_remote.py. The interval and PDE checks are separate.
"""
from transfer_torus import (np, la, SimpleNamespace, row, seed, adjust, eblock,
                            coordinates, guard, normalized_layer, incident, opt)
from scipy.spatial import ConvexHull, QhullError


def point(t):
    z=seed(*t[:2])
    if len(t)>2:
        z[[3,4,7,8,9,10,11,12]]=t[2:]
    return z


def analyse(z,p,full=True):
    sig,err=adjust(z,p)
    b,T,G,_,F,val,_=eblock(z,p,True)
    (x,y),(a,b),_,_=coordinates(z,[0.,1.],p.n)
    # Laurent quotient controls injectivity; positive radius on both
    # actual curves follows from the triangle inequality for the outer.
    j=np.array([-3,-2,1,2,3])
    clearance=z[0]-np.exp(z[1])*(z[2]+abs(z[3::2]+1j*z[4::2])@np.exp(-z[1]*abs(j)))
    if guard(z,z[1])[0]<=.025 or clearance<.04 or sig<.002 or not .1<z[1]<1.7:
        raise ArithmeticError("unsafe")
    S=normalized_layer(y,y,p.steps,abs(b))
    # Real chamber pressure columns, normalised by their outer area norm.
    C=la.inv(la.cholesky(G.T@(G/abs(b)[:,None])/p.n))
    H=S@(G@C)/incident(y)[:,None]
    def metrics(h):
        f=np.c_[h.real,-h.imag]
        U,D,_=la.svd(f,full_matrices=False)
        L=U*np.sqrt(len(U))
        projected=U@U.sum(axis=0)
        projected=1.-projected
        def radius(A):
            return -np.max(ConvexHull(A).equations[:,-1])
        return [D[-1]/D[0],np.mean(projected),min(projected),
                radius(L),radius(f)*np.sqrt(len(U))/D[0]]
    data=[guard(z,z[1])[0],clearance,sig,err,*metrics(H)]
    if not full:
        return np.array(data)
    # Inner and outer wall values, computed using the same outer density.
    W=normalized_layer(x,y,p.steps)[0]
    h=W@(G@C)/incident(x)[:,None]
    j=normalized_layer(x,x,p.steps,abs(a))
    compare=(j@(F@C)/incident(x)[:,None])
    diff=la.norm(h-compare)/la.norm(h)
    q=la.solve(S,incident(y))/np.sqrt(abs(b))
    D=G/np.sqrt(abs(b))[:,None]
    err=la.norm(q-D@la.lstsq(D,q)[0])/la.norm(q)
    return np.array([*data,*metrics(np.vstack((H,h))),diff,err, np.linalg.cond(S)])


def level(l,n):
    return SimpleNamespace(n=n,l=l,m=l,steps=n+48)


def detail(t):
    row("parameters",*t)
    for l,n in [(7,56),(11,96),(15,144)]:
        z=point(t)
        try:
            data=analyse(z,level(l,n))
            row("check",l,n,z[1],*z[5:7],*data)
        except (ValueError,ArithmeticError,la.LinAlgError,QhullError) as ex:
            print("skip",l,n,str(ex)[:60],flush=True)


def search(a,R,limit):
    p=level(6,48)
    best=1.e10
    keep=None
    count=0
    def f(t):
        nonlocal best,keep,count
        count+=1
        if abs(t[0]-a)>1.2 or abs(t[1]-R)>3 or t[1]-t[0]<3.2 or t[0]<.78:
            return 2.
        z=point(t)
        try:
            data=analyse(z,p,False)
        except (ValueError,ArithmeticError,la.LinAlgError,QhullError):
            return 2.
        if data[1]<.12 or data[0]<.09 or data[2]<.03:
            return 1.
        # A negative hull radius admits a strictly one-sided projection.
        value=data[7]
        if value<best:
            best=value
            keep=t.copy()
            row("gain",count,*data)
        return value
    t=np.array([a,R,.02,.1,.04,.29,.01,.05,.04,.04])
    init=np.vstack([t,t+np.diag([.23,.35,.17,.14,.23,.2,.19,.26,.12,.13])])
    opt.minimize(f,t,method="Nelder-Mead",
                 options=dict(initial_simplex=init,maxfev=limit,fatol=1.e-7))
    if keep is not None:
        detail(keep)
    else:
        print("no retained geometry",a,R,flush=True)


if __name__=="__main__":
    print("check L N ell cr ci guard clearance sig clusterErr outer(Smin/Smax projection2 minWeight whitenedRadius physicalRadius) both(same) layerDiff purePressure condO",flush=True)
    for a,R in [(1.,5.),(2.8,7.),(5.,10.),(8.,14.),(4.,22.)]:
        detail([a,R])
    for a,R in [(2.,6.6),(3.,9.),(5.5,12.),(7.,19.)]:
        search(a,R,180)
