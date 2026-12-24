"""Numerical search for dual polynomials. No certification."""
from pole_contact_1491 import *
from scipy.special import eval_legendre, eval_jacobi
from numpy.polynomial.legendre import legvander
def dual(r,theta,k,phi,degree=5,points=51,sep=True,rate=0.0):
    z,s=np.cos(theta*np.pi),np.sin(theta*np.pi)
    e=np.exp(-1j*phi)
    u,p,_,_=system('ball',r,theta,4)
    U=np.array([u[0],u[1],(1-k)*u[2]+k*u[3]])
    t=np.cos(np.arange(points)*np.pi/(points-1))
    y=np.sin(np.arange(points)*np.pi/(points-1))
    if sep:
        v=np.r_[t,np.zeros(2*points)]
        w=np.r_[np.zeros(points),t,t]
        Y=np.r_[np.zeros(points),y,-y]
        c1=np.r_[np.ones(points),np.zeros(2*points)]
        c2=1-c1
    else:
        w,Y,_=grid(points)
        c1=c2=np.ones_like(w)
        v=z*w+s*Y
    q=legval(v,qc)*c1
    coeff=m*h(r)/ha
    P=np.array([c2*legval(w,coeff),Y/r*legval(w,legder(coeff)),
               c2*legval(w,(1-k)*L/r**2*coeff+k*m*h(r,True)/ha)])
    idx=np.arange(degree+1)
    F=legvander(v,degree)*c1[:,None]
    G=legvander(w,degree)*c2[:,None]
    D=np.array([Y*legval(w,legder(np.eye(degree+1)[i])) for i in idx[1:]]).T
    x=eval_legendre(idx,z)
    xp=(idx[1:]+1)/2*eval_jacobi(idx[1:]-1,1,1,z)
    inv=1/Bc[idx]
    Cross=np.diag(x*inv)
    T=np.zeros((degree+1,degree))
    T[1:]=np.diag(s*xp*inv[1:])
    A=np.block([[np.diag(inv),Cross,T],[Cross,np.diag(inv),0*T],[T.T,0*T.T,np.diag(L[idx[1:]]*.5*inv[1:])]])
    C=np.column_stack([F,G,D])
    ev,R=np.linalg.eigh(A)
    C=C@(R/np.sqrt(np.maximum(ev,1e-7)))
    d=len(ev)
    # 2g+Im(e q)+lambda P >= 0; payoff lambda Re(eU) - norm(g)^2
    M=np.column_stack((2*C,P.real.T,P.imag.T))
    rhs=-(e*q).imag
    c=np.r_[np.zeros(d),(e*U).real,(e*U).imag]
    reg=np.r_[np.ones(d),np.full(6,rate)]
    if rate==0: reg[-6:]=.002
    res=minimize(lambda a: (reg*a)@a-c@a,np.zeros(len(c)),jac=lambda a: 2*reg*a-c,
             method='SLSQP',constraints=[dict(type='ineq',fun=lambda a:M@a-rhs,jac=lambda a:M)],
             options=dict(maxiter=100,ftol=1e-7))
    return -res.fun,np.min(M@res.x-rhs),np.linalg.norm(res.x[-6:]),res.success

def worker(par):
    r,t,k,sep=par
    vals=[dual(r,t/24,k,2*np.pi*j/20,sep=sep,points=41 if sep else 13) for j in range(20)]
    return par, float(min(v[0] for v in vals)), sum(v[0]<0 for v in vals), sum(not v[3] for v in vals), float(min(v[1] for v in vals))
if __name__=='__main__':
    with get_context('fork').Pool(8) as pool:
        for ans in pool.imap(worker,[(r,t,k,sep) for r in (6.43,7.,8.) for k in (0,.5,1.) for t in (0,1,2,3,4,5,6,8,12,18,21,22,23,24) for sep in (True,False)]):
            print(*ans,flush=True)
