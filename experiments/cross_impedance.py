"""Projected double roots with a second radial mode. Exploratory only.
Run remotely. Matrix kernels adapted from outer_layer and gram_shell.
"""
from gram_shell import np, frame, sqrt, special, linalg, json
from spectral_torus import coordinates
from torus_pair import rule, incident, normalized_layer
from scipy.optimize import brentq, minimize
from scipy.integrate import quad
from types import SimpleNamespace


def pair(x,speed,dx,dspeed,steps):
    x = np.asarray(x, dtype=np.complex128)
    speed = np.asarray(speed, dtype=np.complex128)
    dx = np.asarray(dx, dtype=np.complex128)
    dspeed = np.asarray(dspeed, dtype=np.complex128)
    n = x.size
    if (x.shape != (n,) or speed.shape != (n,) or n == 0 or n % 2
            or dx.ndim != 2 or dx.shape[0] != n or dspeed.shape != dx.shape
            or steps < 2 or steps % 2):
        raise ValueError("need even n and steps, and compatible curve/column shapes")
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


    m = np.fft.fftfreq(n)*n
    x2 = np.fft.ifft(-m*m*np.fft.fft(x))
    H = 2*(dr*speed.real[:,None]+dy*speed.imag[:,None])
    D = Sh*H+Sl*(L*(speed.real/rho)[:,None]/2)
    D[ii] += (x2/speed).real/(2*n)
    b=incident(x)
    db=b*(.5*speed.real/rho+1j*speed.imag)
    eta=abs(speed)
    J=D+.5*np.eye(n)-1j*eta[:,None]*S
    q=linalg.solve(J,db-1j*eta*b)
    trace=np.linalg.norm(S@q-b)/np.linalg.norm(b)
    # The variation uses the exterior DtN via a single layer, checking conditioning.
    cond=np.linalg.cond(S)
    if cond>1.e7:
        raise ArithmeticError("DtN")
    h=dx/speed[:,None]
    dq=(D-.5*np.eye(n))@linalg.solve(S,-h.real*q[:,None])
    dq+=np.fft.ifft((1j*m)[:,None]*np.fft.fft(h.imag*q[:,None],axis=0),axis=0)
    return S,J,q,dq,cond,np.linalg.cond(J),trace


def spectrum(z,p,full):
    s,w,Y,d1,M,D = frame(p.n,p.m,p.l)
    x,L,dx,dL = coordinates(z,s,p.n)
    rho = x.real
    B = abs(L)**2*(1+.25/rho**2)
    Bp = (2*(dL*L.conj()[:,:,None]).real*(1+.25/rho**2)[:,:,None]
          -(.5*abs(L)**2/rho**3)[:,:,None]*dx.real)
    A = M/z[1]**2+np.diag(D)-Y.T@((w*B.ravel())[:,None]*Y)
    lam,U = linalg.eigh(A,driver="evd")
    j=p.first
    gap = min(lam[j]-lam[j-1],lam[j+2]-lam[j+1])
    if gap < 1.e-8:
        raise ArithmeticError("gap")
    X = U[:,j:j+2]
    E = -np.einsum("ij,ia,ik->jak",Y,(Y@X)*w[:,None],Bp.reshape(len(w),-1),optimize=True)
    E[:,:,1] -= 2*M@X/z[1]**3
    J = np.einsum('ia,ibk->abk',X,E,optimize=True)
    T = np.stack((J[0,0],J[1,1],sqrt(2)*J[0,1]))
    e = np.r_[lam[j:j+2],0.]
    if not full:
        return e,T
    g = lam[None,j:j+2]-lam[:,None]
    g[j:j+2,:] = 1.
    y = np.einsum('ij,iak->jak',U,E,optimize=True)/g[:,:,None]
    y[j:j+2,:,:] = 0.
    # G c has normalized chamber Gram Re/Im(c)' Re/Im(c), modulo 2*pi.
    G = d1@X/z[1]**1.5
    dG = np.einsum('ij,jak->iak',d1@U,y,optimize=True)/z[1]**1.5
    dG[:,:,1] -= 1.5*G/z[1]
    return e,T,X,G,dG,gap


def radial(m):
    def phase(a,b,k):
        def vel(r):
            return 2/(np.pi*r*(special.jv(k,r)**2+special.yv(k,r)**2))
        return quad(vel,a,b)[0]
    def width(a):
        return brentq(lambda b:phase(a,b,0)-2*np.pi,a+.1,a+8)
    a=brentq(lambda x:phase(x,width(x),m)-np.pi,.08,2*m)
    return a,width(a)

def base(m,R,angle):
    a,b=radial(m)
    z=np.zeros(8*m+1)
    z[:3]=R,np.log(b/a),a
    z[3:5]=.15*a/(2*m-1)*np.array([np.cos(angle),np.sin(angle)])
    return z

def modes(z):
    d=len(z)//4
    return np.r_[np.arange(1-d,0),np.arange(2,d+2)]

def margin(z):
    m=modes(z)
    b=np.abs(z[3::2]+1j*z[4::2])
    ell=z[1]
    shape=z[2]-(abs(m)*np.exp(-ell*np.maximum(m-1,0)))@b
    rho=z[0]-z[2]*np.exp(ell)-np.exp(-ell*np.maximum(m-2,0))@b
    return np.array([shape,rho,ell-.18,2.7-ell,z[2]-.25])

def scale(z):
    m=modes(z)
    d=np.exp(np.maximum(m-2,0)*z[1])*.15/abs(m)
    d[abs(m)>7]*=.04
    return np.r_[1.,.045,.25,np.repeat(d,2)]

def project(z,p):
    for it in range(14):
        if min(margin(z))<.006:
            raise ArithmeticError('geometry')
        e,T=spectrum(z,p,False)
        if linalg.norm(e)<3.e-9:
            return z
        s=scale(z)
        z=z-s*linalg.lstsq(T*s,e)[0]
    raise ArithmeticError('projection')

def evaluate(z,p):
    e,T,X,G,H,gap=spectrum(z,p,True)
    x,L,A,B=[v[0] for v in coordinates(z,[1],p.n)]
    S,J,q,dq,cS,cJ,tr=pair(x,L,A,B,p.steps)
    I=linalg.pinv(G)
    c=I@q
    r=G@c-q
    D=np.einsum('ijk,j->ik',H,c)-dq
    D-=G@(I@D)+I.conj().T@np.einsum('ijk,i->jk',H.conj(),r)
    den=linalg.norm(q)
    D=(D-r[:,None]*(q.conj()@dq).real/den**2)/den
    s=scale(z)
    N=s[:,None]*linalg.null_space(T*s)
    v=np.r_[r.real,r.imag]/den
    M=np.vstack((D.real,D.imag))@N
    v0=linalg.svdvals(np.column_stack((c.real,c.imag)))
    b=incident(x)
    X0=coordinates(z,[.25],p.n)[0][0]
    probe=normalized_layer(X0,x,p.steps)[0]@(G@c)
    inner=linalg.norm(probe-incident(X0))/linalg.norm(incident(X0))
    trace=linalg.norm(S@r)/linalg.norm(b)
    vals=[linalg.norm(v),trace,inner,linalg.norm(J@r)/linalg.norm(J@q),
          v0[-1]/v0[0],gap,linalg.norm(e),tr,cS,cJ,
          *margin(z)[:2],linalg.svdvals(T*s)[-1],linalg.norm(M.T@v),z[0],z[1],z[2]]
    return v,M,N,vals

def report(key,tag,y):
    print(key,tag,*('%.8g'%v for v in y[-1]),flush=True)

def grids(first):
    return [SimpleNamespace(n=n,m=m,l=l,steps=u,first=first) for n,m,l,u in
            [(72,14,12,144),(136,22,16,292)]]

def check(z,p,y):
    u=np.random.default_rng(1449).normal(size=y[1].shape[1])
    u=u/linalg.norm(u)
    h=1.e-5
    v1,v2=[evaluate(z+t*y[2]@u,p)[0] for t in [-h,h]]
    a=y[1]@u
    return linalg.norm((v2-v1)/(2*h)-a)/linalg.norm(a)

def scan():
    for m in [4,5,6]:
        for side in [0,1]:
            for i,R in enumerate([15.,21.]):
                for k,ang in enumerate([0.37,2.67]):
                    tag='%d%d%d%d'%(m,side,i,k)
                    p,q=grids(2*m-1+side)
                    try:
                        z=project(base(m,R,ang),p)
                        y=evaluate(z,p)
                        report('scan',tag,y)
                        print('point',tag,json.dumps(z.tolist()))
                        if i==0 and k==0:
                            print('diff',tag,check(z,p,y),flush=True)
                            a=project(z,q)
                            report('fine',tag,evaluate(a,q))
                    except (ValueError,ArithmeticError) as ex:
                        print('stop',tag,ex,flush=True)

if __name__=='__main__':
    print('key tag err trace inner impedance ratio gap projection defect condS condJ shape rho jac grad R ell a')
    scan()
    print("done")
