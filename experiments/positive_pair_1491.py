"""Fit endpoint witnesses with a common multiplier on the curvature row.

For fit_pair(r,theta,k0,k1,...,rho=...), L1[:,4:]=rho*L0[:,4:].
Require rho>0 and use an exact positive ratio when quantizing the witnesses.
A single successful pair certifies the full k0..k1 interval by convexity.
Only numerical optimization, no interval claim.
"""
from positive_fit_1491 import *
from time import monotonic

def fit_pair(r,theta,k0=0.,k1=1.,rho=1.,degree=5,n=20,effort=1.):
    r,theta,k0,k1,rho=map(float,(r,theta,k0,k1,rho))
    if rho<=0: raise ValueError("positive ratio required")
    _,G0,C0,F0,x=raw(r,theta,k0,n,degree)
    _,G1,C1,F1,_=raw(r,theta,k1,n,degree)
    d=4+3*degree
    E=np.eye(2*d+2)
    U=np.vstack([E[:4],E[-2:],E[4:d]])
    V=np.vstack([E[d:d+4],rho*E[-2:],E[d+4:2*d]])
    F=np.array([U.T@F0,V.T@F1])
    G=np.array([U.T@G0@U,V.T@G1@V])
    C=np.array([U.T@C0,V.T@C1])
    j=F.shape[-1]
    H=(G+F@F.transpose(0,2,1)/j).mean(axis=0)
    H.flat[::H.shape[0]+1]+=1e-8
    R=np.linalg.inv(np.linalg.cholesky(H))
    G=R@G@R.T
    C=R@C
    F=R@F
    Ct=C.transpose(0,2,1)
    Ft=F.transpose(0,2,1)
    y=(Ct-x@Ft/j).mean(axis=0).ravel()
    def obj(y,rate):
        A=y.reshape(2,-1)
        Z=x+A@F
        P=A@G-Ct
        B=P@A.T-A@C
        z0,z1=Z[:,0],Z[:,1]
        e=B[:,0,1,None]+z0*z1
        f=B[:,0,0,None]+z0*z0
        g=B[:,1,1,None]+z1*z1
        t=(f+g)*.5+1.
        z=(f-g)*.5
        h=np.sqrt(z*z+e*e+1e-30)
        peak=np.max(t+h)
        up=np.exp(rate*(t+h-peak))
        dn=np.exp(rate*(t-h-peak))
        total=np.sum(up+dn)
        val=peak+np.log(total)/rate
        m=(up+dn)/total
        d=(up-dn)/total/h
        a=m+z*d
        b=e*d
        c=m-z*d
        grad=np.array([[a.sum(1),b.sum(1)],[b.sum(1),c.sum(1)]]).transpose(2,0,1)@P
        grad+=np.array([a*z0+b*z1,b*z0+c*z1]).transpose(1,0,2)@Ft
        return val,grad.sum(axis=0).ravel()
    for rate,steps in ((20.,20),(110.,33),(510.,60)):
        res=minimize(obj,y,args=(rate,),jac=True,method='L-BFGS-B',
                      options=dict(maxiter=max(1,int(effort*steps)),ftol=1e-9))
        y=res.x
        if res.fun<.67: break
    W=y.reshape(2,-1)@R
    def split(K):
        A=np.zeros((2,degree+1,3))
        A[:,1:]=K[:,6:].reshape(2,degree,3)
        return K[:,:6],A
    return split(W@U.T),split(W@V.T)

def probe(args):
    r,t,k0,k1,rho=args
    ab=fit_pair(r,t,k0,k1,rho=rho,n=21)
    return max(cost(r,t,k0,ab[0],n=41),cost(r,t,k1,ab[1],n=41))

if __name__=='__main__':
    with get_context('fork').Pool(10) as pool:
        for r in (6.43,6.8,7.6,9.):
            for k0,k1 in ((0.,1.),(0.,.5),(.5,1.)):
                start=monotonic()
                ratios=[.25,.5,1.,2.]
                arg=[(r,t/32,k0,k1,rho) for t in range(33) for rho in ratios]
                a=np.array(pool.map(probe,arg)).reshape(-1,len(ratios))
                print(r,k0,k1,round(monotonic()-start,2),np.round(a.max(axis=0),3),
                      "minimax",np.round(a.min(axis=1).max(),3),np.argmax(a.min(axis=1)),
                      "best",np.argmin(a,axis=1),flush=True)
