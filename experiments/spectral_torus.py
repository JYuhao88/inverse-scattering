"""Exploratory real double-eigenvalue continuation and physical outer pressure.

Use run_remote.py. All spectral projections in this file are floating point.
"""
from pathlib import Path
import argparse
import json
from functools import lru_cache
import numpy as np
from numpy import pi, exp, sqrt
from scipy import linalg as la, special
from torus_pair import winding, rms, normalized_layer, incident
from joint_torus import guard
from outer_layer import outer_pressure

DATA = Path(__file__).resolve().parent/"devcloud"/"joint-1407"


def start(suffix, index):
    file, = DATA.glob("*-"+suffix+".txt")
    vals = [json.loads(x[len("endpoint "):]) for x in file.read_text().splitlines()
            if x.startswith("endpoint ")]
    record = vals[index]
    # axial translation is a gauge, its slot now represents the modulus
    z = np.asarray(record["z"], float)
    z[1] = record["ell"]
    return z


def order(z):
    return (len(z)-1)//4


def coordinates(z, u, n):
    # u denotes normalized log radius. u=0,1,2 at the three walls.
    d, ell = order(z), z[1]
    theta = 2j*pi*np.arange(n)/n
    j = np.r_[np.arange(-d, -1), np.arange(1,d+1)]
    m = np.r_[1, j+1]
    c = np.r_[z[2], z[3::2]+1j*z[4::2]]
    s = np.asarray(u)[:, None]*m-2*np.maximum(m-1,0)
    F = exp(ell*s[:, None, :]+theta[None, :, None]*m)
    def make(b):
        x = b@c
        h = np.empty((*x.shape,len(z)),complex)
        h[:, :, 0],h[:, :, 1],h[:, :, 2] = 0, (b*s[:,None,:])@c, b[:,:,0]
        h[:,:,3::2],h[:,:,4::2] = b[:,:,1:], 1j*b[:,:,1:]
        return x,h
    X,dX = make(F)
    X += z[0]
    dX[:,:,0] = 1.
    Y,dY = make(F*m)
    return X,Y,dX,dY


@lru_cache(None)
def basis(l, m, n):
    # Normalized measure ds dtheta/(2 pi)
    x,w = special.roots_legendre(2*l+8)
    s = (x+1)/2
    j = np.arange(1,l+1)
    k = np.arange(1,m+1)
    a = 2*pi*np.arange(n)[:,None]*k/n
    T = np.column_stack((np.ones(n), sqrt(2.)*np.cos(a), sqrt(2.)*np.sin(a)))
    B = sqrt(2.)*np.sin(pi*s[:,None]*j)
    r = np.repeat((pi*j)**2,2*m+1)
    f = np.tile(np.r_[0,k*k,k*k],l)
    Y = np.einsum("ij,kl->ikjl",B,T).reshape(len(s)*n,-1)
    d1 = np.hstack([(-1)**p*p*pi*sqrt(2.)*T for p in j])
    d0 = np.hstack([p*pi*sqrt(2.)*T for p in j])
    return s,np.repeat(w/(2*n),n),Y,r,f,d0,d1


def radial(z,p):
    ell = z[1]
    s,w,Y,r,f,d0,d1 = basis(p.l,p.m,p.n)
    x,y,dx,dy = coordinates(z,s,p.n)
    R = x.real
    B = abs(y)**2*(1+.25/R**2)
    dB = (2*(dy*y.conj()[:,:,None]).real*(1+.25/R**2)[:,:,None]
          -(.5*abs(y)**2/R**3)[:,:,None]*dx.real)
    A = np.diag(r/ell**2+f) - Y.T@((w*B.ravel())[:,None]*Y)
    return A,w,Y,r,d0/ell,d1/ell,dB.reshape(-1,len(z))


def reals(a):
    return np.concatenate((a.real,a.imag),axis=0)


def eblock(z,p,pressure=False):
    A,w,Y,r,d0,d1,dB = radial(z,p)
    val, U = la.eigh(A, driver="evd")
    if min(val[1]-val[0], val[3]-val[2]) < .02:
        raise ArithmeticError("cluster collision")
    X = U[:,1:3]
    da = np.empty((len(A),2,len(z)))
    dX = np.empty_like(da)
    for j in range(2):
        W = -Y.T@((w*(Y@X[:,j]))[:,None]*dB)
        W[:,1] -= 2*r*X[:,j]/z[1]**3
        da[:,j,:] = W
        if pressure:
            gap = val[1+j]-val
            gap[1:3] = 1.
            d = (U.T@W)/gap[:,None]
            d[1:3,:] = 0.
            dX[:,j,:] = U@d
    T = np.stack([X[:,0]@da[:,0,:],X[:,1]@da[:,1,:],sqrt(2.)*X[:,0]@da[:,1,:]])
    b = np.r_[val[1:3],0.]
    if not pressure:
        return b,T
    G = d1@X
    dG = np.einsum("ij,jab->iab", d1,dX,optimize=True)
    dG[:,:,1] -= G/z[1]
    return b,T,G,dG,d0@X,val[:4],X


def evaluate(z,p):
    b,T,G,dG,F,val,X = eblock(z,p,True)
    x,y,dx,dy = [v[0] for v in coordinates(z,[1.],p.n)]
    q,dq,cond,err = outer_pressure(x,y,dx,dy,p.steps)
    inverse = la.pinv(G)
    c = inverse@q
    r = G@c-q
    L = np.einsum("ijk,j->ik",dG,c)-dq
    J = L-G@(inverse@L) - inverse.T@np.einsum("ijk,i->jk",dG,r)
    norm = la.norm(q)
    J = J/norm - (r[:,None]/norm**3)*(q.conj()@dq).real
    Q = F@c
    C = la.svdvals(np.column_stack((c.real,c.imag)))
    wind,jump = winding(Q)
    vals = [*val, cond, err, min(abs(Q))/rms(Q), C[1]/C[0], wind, jump, *guard(z,z[1])]
    return b,T,reals(r)/norm,reals(J),vals


def scales(z):
    j = np.r_[np.arange(-order(z),-1),np.arange(1,order(z)+1)]
    return np.r_[1.,.08,.5,np.repeat((1+abs(j))**-1.3,2)]


def safe(z):
    return .16<z[1]<1.5 and min(guard(z,z[1]))>.002


def correct(z,p):
    sc = scales(z)
    for k in range(8):
        if not safe(z):
            break
        try:
            b,T = eblock(z,p)
        except ArithmeticError:
            return None
        if la.norm(b)<1.e-10:
            return z
        z = z-sc*la.lstsq(T*sc,b,cond=1.e-10)[0]
    return None


def tests(z,p):
    b,T,r,J,vals = evaluate(z,p)
    rng = np.random.default_rng(1048)
    v = scales(z)*rng.normal(size=len(z))
    for h in (1e-4,1e-5,1e-6):
        dp,dm = [evaluate(z+e*h*v,p)[2] for e in (1,-1)]
        print("finite diff",h,la.norm((dp-dm)/(2*h)-J@v)/la.norm(J@v))
    x,y,dx,dy = [v[0] for v in coordinates(z,[1.],p.n)]
    layer = normalized_layer(x,x,p.steps,abs(y))
    qvec,der,cond,err = outer_pressure(x,y,dx,dy,p.steps)
    print("layer error",la.norm(layer@qvec-incident(x))/la.norm(incident(x)))
    pt = z[0]+.2*(x[::4]-z[0])
    print("interior",rms(normalized_layer(pt,x,p.steps)[0]@qvec-incident(pt))/rms(incident(pt)))


def go(p):
    z = start(p.source,p.index)
    print("parameters",vars(p))
    if p.circle:
        z[3:] = 0.
    print("uncorrected",eblock(z,p)[0])
    x = correct(z,p)
    if x is None:
        print("initial correction failed")
        return
    print("norm correction",la.norm(x-z))
    z = x
    if p.test:
        tests(z,p)
    print("j rel_err low e2 e3 high condS back qmin ratio wind jump inj radial sigma_cluster sigma_tangent grad norm radius")
    radius = p.radius
    for j in range(p.limit+1):
        b,T,r,J,vals = evaluate(z,p)
        sc = scales(z)
        N = sc[:,None]*la.null_space(T*sc)
        H = J@N
        grad = H.T@r
        u,s,v = la.svd(H,full_matrices=False)
        print("p",j,*["%.7g"%a for a in (la.norm(r),*vals,la.svdvals(T*sc)[-1],
                s[-1],la.norm(grad),la.norm(z),radius)])
        if j==p.limit:
            break
        while radius>=1e-5:
            reg = .00001
            while True:
                v0 = -v.T@((u.T@r)*s/(s*s+reg))
                if la.norm(v0) <= radius:
                    break
                reg *= 3.
            trial = correct(z+N@v0,p)
            if trial is not None:
                b1,T1,r1,J1,a1 = evaluate(trial,p)
                if a1[4]<1.e5 and la.norm(r1)<la.norm(r)-1.e-10:
                    z = trial
                    radius = min(.8,radius*1.35)
                    break
            radius *= .5
        else:
            print("radius floor")
            break
    print("end",json.dumps(dict(z=z.tolist())))
    for l,m,n,steps in [(p.l+4,p.m+4,p.n*2,p.steps*2),
                        (p.l+10,p.m+6,p.n*2,p.steps*2)]:
        q = argparse.Namespace(l=l,m=m,n=n,steps=steps)
        ans = evaluate(z,q)
        print("refined", l,m,la.norm(ans[2]),*ans[4][:6])
        x = correct(z,q)
        if x is not None:
            ans = evaluate(x,q)
            print("recorrected",la.norm(x-z),la.norm(ans[2]),*ans[4][:6])


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--source",default="718767b2")
    for name,init in [("index",0),("n",64),("steps",96),("l",9),("m",8),("limit",20)]:
        parser.add_argument("--"+name,type=int,default=init)
    parser.add_argument("--test",action="store_true")
    parser.add_argument("--circle",action="store_true")
    parser.add_argument("--radius",type=float,default=.35)
    go(parser.parse_args())
