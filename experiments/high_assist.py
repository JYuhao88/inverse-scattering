"""Two-wall, single-pole and latitude control with a variable Ritz cluster.
Use run_remote.py. Finite dimensional observations without interval bounds.
"""
from argparse import Namespace
import json
import numpy as np
from scipy import linalg as la, special
from torus_pair import rule
from joint_torus import beams
from high_jump import entries
import high_pair as hp


def response(x,speed,dx,dspeed,steps,latitudes):
    # Same evaluated quadrature as outer_layer.py from 1408, frozen there
    # for auditability. Now retain dS to act on all the columns at once.
    n=len(x)
    rho = x.real
    if np.any(rho <= 0) or np.any(abs(speed) == 0):
        raise ValueError("curve must be off axis and regular")

    # Every off-diagonal entry depends only on h and L, apart from a fixed
    # angular log correction.  Accumulate the two partials once per matrix.
    i = np.arange(n)
    ii = (i, i)
    dr = rho[:, None] - rho[None, :]
    dy = x.imag[:, None] - x.imag[None, :]
    h = dr*dr + dy*dy
    if np.count_nonzero(h == 0) != n:
        raise ValueError("coincident distinct grid points")
    L = 2*np.sqrt(rho[:, None]*rho[None, :])
    L2 = L*L
    den = np.sqrt(h + L2)
    m = h/(h + L2)
    m[ii] = 1.
    static = L/den * special.ellipkm1(m)
    static[ii] = np.log(4*L[ii]/abs(speed))
    # d[sqrt(1-m) K(1-m)]/dm = -E(1-m)/(2*m*sqrt(1-m)).
    # On the diagonal dL/L remains, and -Re(dspeed/speed) is added later.
    e = special.ellipe(1-m)
    sh = np.zeros_like(h)
    np.divide(-.5*e*L/den, h, out=sh, where=(h != 0))
    sl = e/den
    sl[ii] = 1./L[ii]

    dyn = np.zeros_like(h, dtype=complex)
    dh = np.zeros_like(dyn)
    dl = np.zeros_like(dyn)
    sn2, weights = rule(steps)
    for s, wt in zip(sn2, weights):
        r = np.sqrt(h + L2*s)
        z = np.expm1(1j*r)
        dyn += wt*z/r
        # d[expm1(i*r)/r]/d(r^2), using expm1 for the small-r real part.
        g = (.5*wt)*(1j*r*z + (1j*r-z))/(r*r*r)
        dh += g
        dl += s*g

    C = np.zeros_like(h)
    ch = np.zeros_like(h)
    cl = np.zeros_like(h)
    distance = np.sqrt(h)
    for j in range(steps//2):
        angle = np.pi*(j+.5)/steps
        c = np.cos(angle)
        s = np.sin(angle)**2
        t = distance*c
        root = np.sqrt(1+h*s/L2)
        val = np.cos(t)/root
        C += val
        # np.sinc(t/pi) supplies the continuous derivative at h=0.
        p = val*s/(L2+h*s)
        ch -= .5*(c*c*np.sinc(t/np.pi)/root + p)
        cl += (h/L)*p
    C *= 2/steps
    ch *= 2/steps
    cl *= 2/steps
    offset = (i[:, None]-i[None, :]) % n
    chord = abs(-np.expm1(2j*np.pi*i/n))
    chord[0] = 1.
    freq = abs(np.fft.fftfreq(n)*n)
    log_series = -.5/np.maximum(1., freq)
    log_series[0] = 0.
    corr = (np.log(chord)-np.fft.fft(log_series).real)[offset]
    S = (static + L*dyn + C*corr)/n
    Sh = (sh + L*dh + ch*corr)/n
    Sl = (sl + dyn + 2*L2*dl + cl*corr)/n
    Sh[ii] = 0.  # h_ii is identically zero under simultaneous variation.

    X=dx.real
    Y=dx.imag
    Z=X/rho[:,None]
    dS=(2*Sh*dr)[:,:,None]*(X[:,None,:]-X[None,:,:])
    dS+=(2*Sh*dy)[:,:,None]*(Y[:,None,:]-Y[None,:,:])
    dS+=(.5*Sl*L)[:,:,None]*(Z[:,None,:]+Z[None,:,:])
    dS[ii]-=(dspeed/speed[:,None]).real/n
    f,fr,fy=beams(x,latitudes)
    d=fr[:,:,None]*X[:,None,:]+fy[:,:,None]*Y[:,None,:]
    lu=la.lu_factor(S)
    Q=la.lu_solve(lu,f)
    d-=np.einsum("ijk,jl->ilk",dS,Q,optimize=True)
    return Q,la.lu_solve(lu,d.reshape(n,-1)).reshape(d.shape),np.linalg.cond(S)


def fit(z,p):
    b,T,G,dG,gap=hp.block(z,p,True)
    x,y,dx,dy=hp.coordinates(z,[0.,1.],p.n)
    Q=[]
    D=[]
    cond=[]
    for i in (0,1):
        q,d,k=response(x[i],y[i],dx[i],dy[i],p.steps,p.t)
        Q.append(q)
        D.append(d)
        cond.append(k)
    if max(cond)>5.e5:
        raise ArithmeticError("layer")
    Q=np.vstack(Q)
    D=np.concatenate(D)
    h=1/np.sqrt(2*abs(y.ravel()))
    dh=-.5*h[:,None]*(dy.reshape(len(h),-1)/y.reshape(-1,1)).real
    for L in (slice(0,p.n),slice(p.n,None)):
        f=Q[L,0]*h[L]
        df=D[L,0,:]*h[L,None]+Q[L,0,None]*dh[L]
        amp=np.sqrt(2)*la.norm(f)
        dh[L]=(dh[L]-2*h[L,None]*(f.conj()@df).real/amp**2)/amp
        h[L]/=amp
    dG=h[:,None,None]*dG+G[:,:,None]*dh[:,None,:]
    G=h[:,None]*G
    D=h[:,None,None]*D+Q[:,:,None]*dh[:,None,:]
    Q=h[:,None]*Q
    k=len(p.t)-1
    A=np.vstack((np.column_stack((G,-Q[:,1:])),np.column_stack((np.zeros((k,2)),p.gamma*np.eye(k)))))
    dA=np.zeros((*A.shape,len(z)),complex)
    dA[:len(G),:2]=dG
    dA[:len(G),2:]=-D[:,1:]
    inv=la.pinv(A)
    c=inv[:,:len(G)]@Q[:,0]
    r=A@c
    r[:len(G)]-=Q[:,0]
    M=np.einsum("ijk,j->ik",dA,c,optimize=True)
    M[:len(G)]-=D[:,0,:]
    J=M-A@(inv@M)-inv.conj().T@np.einsum("ijk,i->jk",dA.conj(),r,optimize=True)
    pure=Q[:,0]-G@la.lstsq(G,Q[:,0])[0]
    mix=Q@np.r_[1.,c[2:]]
    sig=la.svdvals(np.column_stack((c[:2].real,c[:2].imag)))
    a,da,umin=hp.regularity(z)
    # Diagnostic of cancellation near the centre: normalized incident amplitude
    # along the meridian, plus the origin of the local circular chart.
    point=z[0]+.25*(x[0]-z[0])
    P=beams(point,p.t)[0]@np.r_[1.,c[2:]]/np.sqrt(point.real)
    vals=[la.norm(r[:len(G)]),la.norm(mix),la.norm(pure),np.sum(abs(c[2:])),la.norm(c[2:]),
          sig[1]/sig[0],la.norm(P)/np.sqrt(len(P)),gap,*hp.star(z,z[1],1),*cond,
          la.svdvals(A)[-1],la.svdvals(T*hp.scale(z))[-1],umin,la.norm(a)]
    p.coeffs=c
    return T,np.r_[r.real,r.imag,a],np.vstack((J.real,J.imag,da)),vals


def control(endpoint,lo,hi,num):
    r,i,z=list(entries("b3275835"))[endpoint]
    m=int(r[1])
    print("source",endpoint,r,i,lo,hi,num,flush=True)
    p=Namespace(i=i,l=10,m=max(11,m+6),n=72,steps=104,t=np.r_[1.,np.linspace(lo,hi,num)],
                limit=8,both=True,inner=False,diff=True)
    hp.measured=fit
    for p.gamma in (.0003,.003,.03,.3,3.):
        p.diff=p.gamma==.0003
        print("test",endpoint,p.gamma,lo,hi,num,flush=True)
        z=hp.search(z,p)
        q=Namespace(**vars(p))
        q.l,q.m,q.n,q.steps=16,p.m+6,128,168
        try:
            z1=hp.project(z,q)
            T,b,J,values=fit(z1,q)
            print("fine",la.norm(z1-z),la.norm(b),*values)
            print("mix",json.dumps(dict(z=z1.tolist(),c=np.column_stack((q.coeffs.real,q.coeffs.imag)).tolist())),flush=True)
        except ArithmeticError as e:
            print("check failed",e)


if __name__=="__main__":
    print("fields objective fit mixed_norm pure_fit TV l2 ratio probe gap guard rho condI condO sA sT speed penalty sJ grad step")
    for e in (2,3,0):
        try:
            control(e,.2,.9,13)
        except ArithmeticError as e:
            print("failed",e)
