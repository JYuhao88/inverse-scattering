"""Oversampled least squares on the full cylinder. Pure incident wave.
Use run_remote.py. Floating diagnostics only, including the fine checks.
"""
import json
import numpy as np
from scipy import linalg as la
import high_pair as hp
from high_stable import response
from high_jump import operators
from joint_torus import beams
from torus_pair import normalized_layer
from spectral_chart import modes
from spectral_torus import basis


def start(a,b,R,j,ratio,angle):
    z = np.zeros(21)
    z[:3] = R,np.log(b/a),a
    i = np.where(modes(z)==-j)[0][0]
    z[3+2*i:5+2*i] = a*ratio*np.array([np.cos(angle),np.sin(angle)])
    return z


def check(z):
    if not (0.29 < z[1] < 1.18 and 1.7 < z[2] < 6.5 and 6. < z[0] < 24.):
        raise ArithmeticError('range')
    s,r = hp.star(z,z[1],1)
    if s < .08 or r < 1.2:
        raise ArithmeticError('guard')
    return s,r


def true(z,n,steps):
    x,y,_,_ = hp.coordinates(z,[0.,1.],n)
    k=np.fft.fftfreq(n)*n
    zz=np.fft.ifft(np.fft.fft(y)*k,axis=1)
    q=[]
    for i in (0,1):
        S,K=operators(x[i],y[i],zz[i],steps)
        a,b,e=beams(x[i],np.array([1.]))
        rhs=(b[:,0]*y[i].real+e[:,0]*y[i].imag-1j*a[:,0])
        q.append(la.solve(K-1j*S,rhs))
    U=(a[:,0]-normalized_layer(x[1],x[0],steps)[0]@q[0])/np.sqrt(x[1].real)
    return np.array(q),[la.norm(U)/np.sqrt(n),abs(U).max(),(zz[0]/y[0]).real.min()]


def problem(z,res,weight,fine=False):
    guard=check(z)
    l,m,n,steps=res
    ell=z[1]
    s,w,Y,r,f,u,v=basis(l,m,n)
    x,y,dx,dy=hp.coordinates(z,s,n)
    rho=x.real
    B=abs(y)**2*(1+.25/rho**2)
    db=2*(dy*y.conj()[:,:,None]).real*(1+.25/rho**2)[:,:,None]
    db-=(.5*abs(y)**2/rho**3)[:,:,None]*dx.real
    db=db.reshape(len(w),-1)
    a=weight*np.sqrt(w)
    A=a[:,None]*(Y*(r/ell**2+f)[None,:]-B.ravel()[:,None]*Y)
    De=-2*r/ell**3
    x,y,dx,dy=hp.coordinates(z,[0.,1.],n)
    Q=[]; D=[]; cond=[]
    for i in (0,1):
        q,dq,kappa=response(x[i],y[i],dx[i],dy[i],steps,np.array([1.]))
        Q.append(q[:,0]); D.append(dq[:,0,:]); cond.append(kappa)
    if max(cond)>1.e5:
        raise ArithmeticError('boundary')
    Q=np.array(Q)
    D=np.array(D)
    amps=la.norm(Q,axis=1)*np.sqrt(2)
    damp=(Q.conj()[:,:,None]*D).real.sum(axis=1)*2/amps[:,None]
    G=np.vstack((u/amps[0],v/amps[1]))/ell
    C=-(damp/amps[:,None])
    dQ=(D+Q[:,:,None]*C[:,None,:])/amps[:,None,None]
    C[:,1]-=1/ell
    C=np.repeat(C,n,axis=0)
    b=(Q/amps[:,None]).ravel()
    M=np.vstack((A,G))
    # Normalize columns before taking the Gram matrix. Cross-check with QR.
    col=la.norm(M,axis=0)
    N=M/col
    gram=N.T@N
    L=la.cho_factor(gram)
    def inv(t):
        div=col if t.ndim==1 else col[:,None]
        return la.cho_solve(L,t/div)/div
    c=inv(G.T@b)
    i=A@c
    e=G@c-b
    h=np.r_[i,e]
    # Exact derivative of the variable projection, including transpose term.
    V=-a[:,None]*(Y@c)[:,None]*db
    V[:,1]+=a*(Y@(De*c))
    dg=C*(G@c)[:,None]
    F=np.vstack((V,dg-dQ.reshape(2*n,-1)))
    adj=G.T@(C*e[:,None])-Y.T@(db*(a*i)[:,None])
    adj[:,1]+=De*(Y.T@(a*i))
    J=F-M@inv(M.T@F+adj)
    sv=la.svdvals(np.column_stack((c.real,c.imag)))
    both=la.svdvals(np.column_stack((b.real,b.imag)))
    vals=[la.norm(h),la.norm(i),la.norm(e[:n]),la.norm(e[n:]),
          sv[1]/sv[0],both[1]/both[0],*guard,*cond]
    if fine:
        q,t=true(z,n,steps)
        # The finite-space check uses a different factorization of the same matrix.
        cr=la.lstsq(M,np.r_[np.zeros(len(w)),b],lapack_driver='gelsy')[0]
        vals.extend([*t,la.norm(Q-q)/la.norm(q),la.norm(c-cr)/la.norm(cr),
                     la.eigvalsh(gram,subset_by_index=(0,0))[0]])
    return np.r_[h.real,h.imag],np.vstack((J.real,J.imag)),vals


def resume(z,res,w,nit,test):
    step=.85
    sc=hp.scale(z)
    bad={}
    h,J,v=problem(z,res,w)
    if test:
        a=sc*np.random.default_rng(1410).normal(size=len(z))
        t=2.e-6
        diff=(problem(z+t*a,res,w)[0]-problem(z-t*a,res,w)[0])/(2*t)
        print('derivative',la.norm(diff-J@a)/la.norm(diff))
    print('begin',*res,w,*v)
    for it in range(nit):
        U,s,V=la.svd(J*sc,full_matrices=False)
        u=U.T@h
        reg=1.e-8
        for _ in range(32):
            g=-(s*u)/(s*s+reg)
            if la.norm(g)<=step: break
            reg*=3
        dz=sc*(V.T@g)
        try:
            H,K,f=problem(z+dz,res,w)
            if f[0]>=v[0]:raise ArithmeticError('reject')
        except (ArithmeticError,la.LinAlgError) as exc:
            bad[str(exc)]=bad.get(str(exc),0)+1
            step*=.45
            if step<1.e-5:break
            continue
        print('iteration',it,*f,s[-1],la.norm(s*u),step)
        z=z+dz
        step=min(1.4,step*1.5)
        h,J,v=H,K,f
    print('history',bad)
    print('point',json.dumps(dict(z=z.tolist(),w=w)))
    return z


def main():
    print('columns error pde inner outer rank fieldrank guard rho condI condO')
    print('cross adds trace_rms trace_inf curvature pressure_diff qr_diff gram_min')
    for a,b,R,j,r,t in [(3.,6.4,10.,3,.314,.52),(3.5,7.3,11.,4,.223,1.3),
                        (4.,8.9,12.5,3,.285,2.43)]:
        print('case',a,b,R,j,r,t)
        z=start(a,b,R,j,r,t)
        try:
            for iw,fac in enumerate((.2,1.,5.)):
                w=fac/(a*np.sqrt(R))
                z=resume(z,(8,10,56,96),w,14,iw==0)
                print('cross',*problem(z,(13,16,104,152),w,True)[2])
            z=resume(z,(11,14,80,128),w,8,False)
            print('cross2',*problem(z,(16,20,128,176),w,True)[2])
        except (ArithmeticError,la.LinAlgError) as exc:
            print('guard failure',exc)


if __name__=='__main__':
    main()
