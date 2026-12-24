"""Exploration of simultaneous phase-independent majorants."""
from pole_contact_1491 import *
from scipy.special import eval_legendre
from numpy.polynomial.legendre import legvander
def opt(r,theta,k,deg=4,pts=32):
    z=np.cos(theta*np.pi)
    u=system('ball',r,theta,4)[0]
    U=np.array([u[0],u[1],(1-k)*u[2]+k*u[3]])
    t=np.cos(np.arange(pts)*np.pi/(pts-1))
    y=np.sin(np.arange(pts)*np.pi/(pts-1))
    q=np.abs(legval(t,qc))
    coeff=m*h(r)/ha
    P=np.array([legval(t,coeff), y/r*legval(t,legder(coeff)),
               legval(t,(1-k)*L/r**2*coeff+k*m*h(r,True)/ha)]).T
    P=np.vstack((P,P*[1,-1,1]))
    idx=np.arange(deg+1)
    inv=1/Bc[idx]
    C=np.diag(inv*eval_legendre(idx,z))
    A=np.block([[np.diag(inv),C],[C,np.diag(inv)]])
    F=legvander(t,deg)
    d=2*(deg+1)
    M=np.block([[F,0*F],[0*F,F],[0*F,F]])
    ev,R=np.linalg.eigh(A)
    M=M@(R/np.sqrt(np.maximum(ev,1e-5)))
    uv=np.r_[np.zeros(d),U.real,U.imag]
    P=np.vstack((np.zeros((pts,3)),P))
    P=np.column_stack((np.zeros((3*pts,d)),P,-1j*P))
    def fun(x):
        return 2*M@x[:d]-np.r_[q,np.zeros(pts*2)]-abs(P@x)
    def jac(x):
        v=P@x
        return np.column_stack((2*M,np.zeros((pts*3,6))))-(P*(np.conj(v)/np.maximum(abs(v),1e-12))[:,None]).real
    w=np.r_[np.ones(d),np.full(6,.0001)]
    result=minimize(lambda x:(x*w)@x-uv@x,np.zeros(d+6),jac=lambda x:2*w*x-uv,method="SLSQP", constraints=[dict(type='ineq',fun=fun,jac=jac)],options=dict(maxiter=125,ftol=1e-7))
    return -result.fun
def work(args):
    r,k=args
    vals=[opt(r,t/24,k) for t in range(25)]
    return (r,k,np.argmin(vals),' '.join('%.2f'%x for x in vals))
if __name__=='__main__':
    with get_context("fork").Pool(8) as pool:
        for row in pool.imap(work,[(r,k) for r in [6.43,7.,8.,10.] for k in [0,.2,.5,1.]]):
            print(*row,flush=True)
