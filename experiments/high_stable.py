"""Add interior test points to the single-layer equations of high_assist.py.
Use the same quadrature derivative, then solve an overdetermined system.
All computations are floating point, including the interior residual tests.
"""
from argparse import Namespace
import json
import numpy as np
from scipy import linalg as la, special
from torus_pair import rule
from joint_torus import beams
from high_jump import entries,operators
import high_assist as ha
from torus_pair import normalized_layer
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

    # Additional points lie along radial segments inside the star-shaped wall.
    idx=np.arange(18)*n//18
    xi=np.r_[x.mean(),.4*x.mean()+.6*x[idx]]
    dxi=np.vstack((dx.mean(axis=0),.4*dx.mean(axis=0)+.6*dx[idx]))
    z,zr,zy=beams(xi,latitudes)
    dz=zr[:,:,None]*dxi[:,None,:].real+zy[:,:,None]*dxi[:,None,:].imag
    U,R,V=normalized_layer(xi,x,steps)
    _,T,W=normalized_layer(x,xi,steps)
    dU=(R[:,:,None]*dxi[:,None,:].real+V[:,:,None]*dxi[:,None,:].imag
        +len(xi)/n*(T.T[:,:,None]*dx[None,:,:].real+W.T[:,:,None]*dx[None,:,:].imag))
    M=np.vstack((S,U))
    dM=np.concatenate((dS,dU))
    F=np.vstack((f,z))
    dF=np.concatenate((d,dz))
    inv=la.pinv(M)
    Q=inv@F
    corr=dF-np.einsum('ijk,jl->ilk',dM,Q,optimize=True)
    adj=np.einsum('ijk,il->jlk',dM.conj(),M@Q-F,optimize=True)
    dQ=inv@corr.reshape(len(M),-1)-inv@(inv.conj().T@adj.reshape(n,-1))
    return Q,dQ.reshape(n,len(latitudes),-1),np.linalg.cond(M)


def independent(z,p):
    T,r,J,v=ha.fit(z,p)
    c=p.coeffs.copy()
    x,y,dx,dy=hp.coordinates(z,[0.,1.],p.n)
    k=np.fft.fftfreq(p.n)*p.n
    zz=np.fft.ifft(np.fft.fft(y)*k,axis=1)
    Q=[]
    checks=[]
    u=np.r_[1.,c[2:]]
    for i in (0,1):
        q,d,kappa=response(x[i],y[i],dx[i],dy[i],p.steps,p.t)
        S,K=operators(x[i],y[i],zz[i],p.steps)
        a,b,e=beams(x[i],p.t)
        y0=y[i,:,None]
        B=b*y0.real+e*y0.imag-1j*a
        Q.append(la.solve(K-1j*S,B))
        checks.append(la.norm((q-Q[-1])@u)/la.norm(Q[-1]@u))
    M,R,V=normalized_layer(x[1],x[0],p.steps)
    phi,dr,dy=beams(x[1],p.t)
    H=(phi-M@Q[0])/np.sqrt(x[1].real[:,None])
    Y=y[1,:,None]
    H1=Y.real*(dr-R@Q[0])+Y.imag*(dy-V@Q[0])-Q[1]
    print("actual",p.i+1,p.gamma,*checks,la.norm(H@u)/np.sqrt(p.n),
          la.norm(H[:,0])/np.sqrt(p.n),la.norm(H1@u)/la.norm(Q[1]@u),
          la.norm(H1[:,0])/la.norm(Q[1][:,0]),flush=True)


if __name__=="__main__":
    ha.response=response
    hp.measured=ha.fit
    print("fields objective fit mixed_norm pure_fit TV l2 ratio probe gap guard rho condI condO sA sT speed penalty sJ grad step")
    print("actual index gamma discrepancyI discrepancyO mixed_trace pure_trace mixed_derivative pure_derivative")
    for endpoint in (3,0,2):
        row,i,z=list(entries("b3275835"))[endpoint]
        p=Namespace(i=i,l=10,m=max(11,int(row[1])+6),n=72,steps=104,t=np.r_[1.,np.linspace(.2,.9,13)],
                    limit=8,both=True,inner=False,diff=True)
        try:
            for p.gamma in (.0003,.003,.03,.3,3.):
                p.diff=p.gamma==.0003
                print("test",endpoint,p.gamma,flush=True)
                z=hp.search(z,p)
                q=Namespace(**vars(p))
                q.l,q.m,q.n,q.steps=16,p.m+6,128,168
                try:
                    z1=hp.project(z,q)
                    T,b,J,values=ha.fit(z1,q)
                    print("fine",la.norm(z1-z),la.norm(b),*values)
                    print("mix",json.dumps(dict(z=z1.tolist(),c=np.column_stack((q.coeffs.real,q.coeffs.imag)).tolist())),flush=True)
                    independent(z1,q)
                except ArithmeticError as exc:
                    print("check failed",exc)
        except ArithmeticError as exc:
            print("failed",exc)
