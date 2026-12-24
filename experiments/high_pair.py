"""Finite high spectral index torus experiments, using actual physical pressure.
All numerical output is exploratory. Run through experiments/run_remote.py.
"""
from argparse import Namespace
import json
import numpy as np
from scipy import linalg as la, special, optimize
from spectral_torus import radial, scales, winding
from spectral_chart import coords, star
from outer_layer import outer_pressure
import spectral_torus as st


def coordinates(z,u,n):
    return coords(z,u,n,1)


st.coordinates = coordinates


def scale(z):
    return scales(z)*np.r_[.5,1.,1.,np.full(len(z)-3,.55)]


def block(z,p,pressure=False):
    A,w,Y,r,u,v,dB = radial(z,p)
    ev,U = la.eigh(A,driver="evd")
    i=p.i
    H = slice(i,i+2)
    g = min(ev[i]-ev[i-1],ev[i+2]-ev[i+1])
    if g<.035:
        raise ArithmeticError("exterior gap")
    X = U[:,H]
    da = -np.einsum('ij,ia,ik->jak',Y,(Y@X)*w[:,None],dB,optimize=True)
    da[:,:,1] -= (2*r/z[1]**3)[:,None]*X
    M = np.einsum('ia,ibk->abk',X,da,optimize=True)
    T = np.stack((M[0,0],M[1,1],np.sqrt(2)*M[0,1]))
    b = np.r_[ev[H],0.]
    if la.svdvals(T*scale(z))[-1]<1.e-7:
        raise ArithmeticError("rank")
    if not pressure:
        return b,T
    gap = ev[H][None,:]-ev[:,None]
    gap[H,:]=1
    dx = np.einsum('ij,iak->jak',U,da,optimize=True)/gap[:,:,None]
    dx[H,:,:]=0
    dX = np.einsum('ij,jak->iak',U,dx,optimize=True)
    G = np.vstack((u,v))@X
    dG = np.einsum('ij,jak->iak',np.vstack((u,v)),dX,optimize=True)
    dG[:,:,1] -= G/z[1]
    return b,T,G,dG,g


def project(z,p):
    for _ in range(8):
        if not (.18<z[1]<1.5 and z[2]>1 and .002<star(z,z[1],1)[0]
                and star(z,z[1],1)[1]>1):
            raise ArithmeticError("geometry")
        b,T = block(z,p)
        if la.norm(b)<1.e-9:
            return z
        sc=scale(z)
        z = z-sc*la.lstsq(T*sc,b,cond=1.e-10)[0]
    raise ArithmeticError("correction")


def seed(a,m,j,R,p):
    # The j-th radial zero after a of the planar m-th order equation.
    def det(b):
        return special.jv(m,b)*special.yv(m,a)-special.yv(m,b)*special.jv(m,a)
    b=a+1.e-4
    for _ in range(j):
        h=b
        while det(h)*det(h+.25)>0:
            h+=.25
            if h>50:
                raise ArithmeticError("seed")
        b=optimize.brentq(det,h,h+.25)+1.e-4
    b-=1.e-4
    z = np.zeros(4*p.degree+1)
    z[:3]=(R,np.log(b/a),a)
    ev=la.eigvalsh(radial(z,p)[0])
    pair=np.sort(np.argsort(abs(ev))[:2])
    p.i=int(pair[0])
    if p.i==0 or pair[1]!=p.i+1 or abs(ev[pair]).max()>.15:
        raise ArithmeticError("seed cluster")
    print("seed",a,m,j,R,b,p.i+1,*ev[p.i-1:p.i+3],flush=True)
    return project(z,p)


def regularity(z):
    # Soft penalty for small radial outward speed at the two walls.
    x,y,dx,dy=coordinates(z,[0.,1.],128)
    x-=z[0]
    dx[:,:,0]-=1
    size=z[2]*np.exp([0,z[1]])[:,None]
    t=np.real(y/x)
    a=abs(x)/size
    u=t*a
    du=a[:,:,None]*((dy/x[:,:,None]).real-(y[:,:,None]/x[:,:,None]*(dx/x[:,:,None]).imag*1j).real)
    du[1,:,1]-=u[1]
    du[:,:,2]-=u/z[2]
    mask=(u<.42)
    return np.minimum(u-.42,0.).ravel()*.38,(du*mask[:,:,None]).reshape(-1,len(z))*.38,u.min()


def measured(z,p):
    b,T,G,dG,gap=block(z,p,True)
    x,y,dx,dy=coordinates(z,[0.,1.],p.n)
    Q=[]
    D=[]
    cond=[]
    for side in range(2):
        q,dq,k,err=outer_pressure(x[side],y[side],dx[side],dy[side],p.steps)
        Q.append(q)
        D.append(dq)
        cond.append(k)
    if max(cond)>1.e6:
        raise ArithmeticError("layer")
    Q=np.concatenate(Q)
    D=np.concatenate(D)
    h=1/np.sqrt(abs(y.ravel()))
    dh=-.5*h[:,None]*(dy.reshape(len(h),-1)/y.reshape(-1,1)).real
    for sel in (slice(0,p.n),slice(p.n,None)):
        f=Q[sel]*h[sel]
        df=D[sel]*h[sel,None]+Q[sel,None]*dh[sel]
        amp=la.norm(f)
        dh[sel]=(dh[sel]-h[sel,None]*(f.conj()@df).real/amp**2)/amp
        h[sel]/=amp
    dG=h[:,None,None]*dG+G[:,:,None]*dh[:,None,:]
    G=h[:,None]*G
    D=h[:,None]*D+Q[:,None]*dh
    Q=h*Q
    sel=slice(0,p.n) if p.inner else slice(p.n,None)
    weight=np.ones(len(h))
    if p.both:
        weight/=np.sqrt(2.)
    elif p.inner:
        weight[p.n:]=0.
    else:
        weight[:p.n]=0.
    W=G*weight[:,None]
    S=la.pinv(W)
    c=S@(Q*weight)
    e=G@c-Q
    r=e*weight
    M=(np.einsum('ijk,j->ik',dG,c)-D)*weight[:,None]
    J=M-W@(S@M)-S.T@np.einsum('ijk,i->jk',dG,r*weight)
    sig=la.svdvals(np.column_stack((c.real,c.imag)))
    B=np.column_stack((Q.real,Q.imag))
    angles=la.svdvals(la.orth(G).T@la.orth(B))
    errors=[la.norm(e[:p.n]),la.norm(e[p.n:])]
    orient=[winding((G@c)[k*p.n:(k+1)*p.n])[0] for k in (0,1)]
    guard=star(z,z[1],1)
    t,dt,umin=regularity(z)
    vals=[la.norm(r),*errors,*angles,sig[1]/sig[0],*orient,umin,*guard,gap,*cond,
          la.svdvals(T*scale(z))[-1],la.svdvals(W)[-1],la.norm(t)]
    return T,np.r_[r.real,r.imag,t],np.vstack((J.real,J.imag,dt)),vals


def search(z,p):
    alpha=.5
    flags={}
    for n in range(p.limit+1):
        T,r,J,v=measured(z,p)
        sc=scale(z)
        N=sc[:,None]*la.null_space(T*sc,rcond=1.e-10)
        U,s,V=la.svd(J@N,full_matrices=False)
        grad=la.norm((J@N).T@r)
        if n==0 and p.diff:
            d=sc*np.random.default_rng(1409).normal(size=len(z))
            h=2.e-6
            dr=(measured(z+h*d,p)[1]-measured(z-h*d,p)[1])/(2*h)
            print("diff",la.norm(J@d-dr)/la.norm(dr))
        if n%5==0:
            print("step",n,*["%.6g"%x for x in (la.norm(r),*v,s[-1],grad,alpha)],flush=True)
        if n==p.limit or grad<1.e-9:
            break
        while alpha>=1.e-5:
            reg=1.e-5
            while True:
                d=-V.T@((U.T@r)*s/(s*s+reg))
                if la.norm(d)<=alpha:
                    break
                reg*=2.5
            try:
                y=project(z+N@d,p)
                if la.norm(measured(y,p)[1])>=la.norm(r)-1.e-10:
                    raise ArithmeticError("no decrease")
                z=y
                alpha=min(.9,alpha*1.3)
                break
            except ArithmeticError as exc:
                flags[str(exc)]=flags.get(str(exc),0)+1
                alpha*=.5
    print("last",n,*["%.8g"%x for x in (la.norm(r),*v,s[-1],grad,alpha)],flags,flush=True)
    print("end",json.dumps(dict(z=z.tolist(),i=p.i,both=p.both,inner=p.inner)))
    return z


def run(cases,limit=24,both=True):
    print("fields objective pressure inner outer cos1 cos2 ratio windI windO speed star rho gap condI condO sT sW penalty sJ grad step")
    for a,m,k,R in cases:
        print("test",a,m,k,R,both,flush=True)
        p=Namespace(l=10,m=max(11,m+6),n=72,steps=104,degree=max(8,2*m),
                    both=both,inner=False,diff=True,limit=limit)
        try:
            z=seed(a,m,k,R,p)
            z=search(z,p)
            q=Namespace(**vars(p))
            q.l,q.m,q.n,q.steps=16,p.m+6,128,168
            v=measured(z,q)
            print("check",*v[3])
            y=project(z,q)
            v=measured(y,q)
            print("fine",la.norm(y-z),*v[3],flush=True)
        except ArithmeticError as exc:
            print("failed",str(exc),flush=True)


if __name__=="__main__":
    run([(3.,1,1,23.),(3.,3,1,23.),(3.,5,1,23.),(3.,6,1,23.),
         (4.,4,2,23.),(4.,6,2,23.),(6.,7,1,27.),(5.,5,2,27.)])
