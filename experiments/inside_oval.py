"""Two-mode continuation outside the long near-circle sector. Floating diagnostics."""
import os
for var in ("OMP_NUM_THREADS","MKL_NUM_THREADS","OPENBLAS_NUM_THREADS"):
    os.environ[var]="1"
from types import SimpleNamespace
import argparse
import numpy as np
from scipy import linalg as la, optimize as opt, special as sf
from spectral_torus import coordinates, radial
from torus_pair import normalized_layer

def geometry(p, h, x):
    # modes -2mu and -2 (j index)
    z=np.zeros(8*p.mu+1)
    z[:3]=p.R,x[0],p.a
    z[3:5]=x[1:3]*p.a
    u=h*np.exp(.51j)*p.a
    z[4*p.mu-1:4*p.mu+1]=u.real,u.imag
    return z

def margins(p,h,x):
    ell=x[0]
    b=np.hypot(*x[1:])
    a=p.a
    return np.array([1.-abs(h)-(2*p.mu-1)*b,
                     p.R-a*(np.exp(ell)+abs(h)*np.exp(-ell)+b*np.exp((1-2*p.mu)*ell)),
                     ell])

def spectral(p,h,x):
    z=geometry(p,h,x)
    A,w,Y,r,F,D,dB=radial(z,p)
    i=2*p.mu-1
    v,U=la.eigh(A,subset_by_index=[i-1,i+2],driver="evr")
    B=U[:,1:3]
    vals=Y@B
    T=-np.einsum('ni,nj,nk->ijk',vals,vals,w[:,None]*dB[:,[1,3,4]],optimize=True)
    T[:,:,0]-=2*B.T@(r[:,None]*B)/x[0]**3
    J=np.stack([T[0,0],T[1,1],np.sqrt(2.)*T[0,1]])*np.array([1.,p.a,p.a])
    return np.r_[v[1:3],0.],J,D@B,v

def correct(p,h,x):
    for i in range(14):
        if min(margins(p,h,x))<=.002:
            return None
        b,J,D,v=spectral(p,h,x)
        if la.norm(b)<4.e-10:
            return x,J,D,v,i
        if la.svdvals(J)[-1]<1.e-8:
            return None
        dx=la.solve(J,-b)
        for s in (1.,.5,.25,.125,.0625):
            y=x+s*dx
            if min(margins(p,h,y))>.002 and la.norm(spectral(p,h,y)[0])<la.norm(b):
                x=y
                break
        else:
            return None
    return None

def probes(p,h,x,D):
    z=geometry(p,h,x)
    Y=coordinates(z,[1.],p.n)[0][0]
    # 4 nested interior probe rings plus center in meridian
    r=np.arange(1,5)*.21
    ang=2*np.pi*np.arange(32)/32.
    X=p.R+np.r_[0.,(p.a*r[:,None]*np.exp(1j*ang)).ravel()]
    if p.a*(np.exp(x[0])-abs(h)*np.exp(-x[0])-la.norm(x[1:])*np.exp((1-2*p.mu)*x[0]))<=.85*p.a:
        raise ArithmeticError("sample containment")
    S=normalized_layer(X,Y,p.n+36)[0]
    G=(S@D)/np.sqrt(X.real[:,None])
    P=np.exp(1j*X.imag)
    a=la.lstsq(G,P)[0]
    residual=la.norm(G@a-P)/np.sqrt(len(X))
    rank=la.svdvals(np.column_stack([a.real,a.imag]))
    Q=G/P[:,None]
    H=np.column_stack([Q.real,Q.imag])
    H=H/np.linalg.norm(H,axis=0)
    # Largest uniform lower weight: lambda=(1-t)*simplex + t*uniform.
    Z=np.vstack([H.T,np.ones(len(X))])
    M=np.column_stack([Z,Z.mean(1)])
    lin=opt.linprog(np.r_[np.zeros(len(X)),-1.],A_eq=M,b_eq=[0,0,0,0,1],method='highs')
    u,err=-1.,-1.
    if lin.success:
        u=lin.x[-1]
        err=max(np.max(abs(M@lin.x-np.array([0.,0.,0.,0.,1.]))),-np.min(lin.x))
    return residual,rank[-1]/rank[0],u,err,la.svdvals(H)[-1]

def run(p):
    a,m=p.a,p.mu
    def f(t):
        return sf.jv(m,t)*sf.yv(m,a)-sf.yv(m,t)*sf.jv(m,a)
    b=opt.brentq(f,a+2.8,a+4.9)
    print('plan',vars(p),'b',b,flush=True)
    print('columns m l h it ell ReB ImB inj rho lam- pair_max lam+ minJ relJ dist rank slack LPerr minH',flush=True)
    for sign in (1.,-1.):
        x=np.array([np.log(b/a),0.,0.])
        for j in range(31):
            h=sign*j*.025
            res=correct(p,h,x)
            if res is None:
                print('stop',m,p.l,h,'last',x.tolist(),'trial_margins',margins(p,h,x).tolist(),flush=True)
                break
            x,J,D,v,i=res
            g=margins(p,h,x)
            if not j and sign<0:
                continue
            s=la.svdvals(J)
            print('row',m,p.l,*['%.10g'%t for t in (h,i,*x,*g[:2],v[0],max(abs(v[1:3])),v[3],s[-1],s[-1]/s[0],*probes(p,h,x,D))],flush=True)

if __name__=='__main__':
    ag=argparse.ArgumentParser()
    ag.add_argument('--l',type=int,default=8)
    ag.add_argument('--modes',type=int,nargs='+',default=[2,3,4])
    args=ag.parse_args()
    for mu in args.modes:
        run(SimpleNamespace(mu=mu,a=5.3,R=13.8,l=args.l,m=args.l+5,n=10*args.l+16))
