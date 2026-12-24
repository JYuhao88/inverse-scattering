"""DevCloud only. Minimize also over the phase cone when fitting auxiliary modes."""
import band_front as bf
from band_front import (np, linalg, sqrt, geom, chord, spectrum, two, vector,
                        gs, modes, coordinates, weights, argparse)


def cone(A,b,beta):
    # ||A c-b||^2 up to the least-squares floor is ||R c-Q^* b||^2.
    Q,R = linalg.qr(A,mode="economic")
    inv = linalg.inv(R)
    v = Q.conj().T@b
    best = np.inf
    H = np.array([[0.,-1j],[1j,0.]])
    for sign in (-1.,1.):
        K = sign*H-2*beta/(1+beta**2)*np.eye(2)
        val,V = linalg.eigh(inv.conj().T@K@inv)
        assert val[0]<0<val[1]
        u = V.conj().T@v
        r = sqrt(-val[0]/val[1])
        a,d = abs(u)
        active = d < r*a
        if active:
            size = (a+r*d)/(1+r*r)
            phase = np.exp(1j*np.angle(u))
            u = phase*np.array([size,r*size])
        err = linalg.norm(V@u-v)
        if err<best:
            best = err
            coeff = inv@V@u
            normal = K@coeff if active else None
    return coeff,normal


def measure(z,p,alpha,carry=None):
    e,T,X,G,dG,sep = spectrum(z,p,True)
    cells = [y[0] for y in coordinates(z,[1.],p.n)]
    I = np.eye(p.degree+1)
    den = 20*sqrt(p.n)
    def pressure(h):
        return gs.layer(*cells,p.steps,p,I,h)
    _,_,H,q0,cond = pressure(np.zeros(p.degree+1))
    if cond>1.e5:
        raise ArithmeticError("layer")
    A = H/den
    U,s,V = linalg.svd(A,full_matrices=True)
    m = len(s)
    a = np.ones(p.n)
    a[:m] = alpha/np.hypot(s,alpha)
    def whit(Y):
        return a[:,None]*(U.conj().T@Y)/den
    if carry is None:
        c,normal = cone(whit(G),whit(q0[:,None])[:,0],p.beta)
        h = V[:m].conj().T@((U[:,:m].conj().T@((G@c-q0)/den))*s/(s*s+alpha**2))
    else:
        h = carry
        c,normal = cone(G,q0+H@h,p.beta)
    q,dq,_,_,_ = pressure(h)
    r = (G@c-q)/den
    L = (np.einsum('ijk,j->ik',dG,c)-dq)/den
    Tangent = np.eye(4) if normal is None else linalg.null_space(vector(normal)[None,:])
    Y = (Tangent[:2]+1j*Tangent[2:])
    LL = np.column_stack((L,G@Y/den))
    dh = V[:m].conj().T@((U[:,:m].conj().T@LL)*(s/(s*s+alpha**2))[:,None])
    D = vector(np.vstack((LL-A@dh,alpha*dh)))
    Q,_ = linalg.qr(D[:,len(z):],mode="economic")
    L0 = D[:,:len(z)]
    L0 = L0-Q@(Q.T@L0)
    sc = geom.scales(z)
    N = sc[:,None]*linalg.null_space(T*sc)
    J = L0@N
    R = vector(np.r_[r,alpha*h])
    ratio = linalg.svdvals(two(c))
    pure = linalg.norm(q0-G@linalg.lstsq(G,q0)[0])/linalg.norm(q0)
    plane = np.sqrt(2*np.arange(p.degree+1)+1)*weights(p)
    res = linalg.norm(A.conj().T@r-alpha**2*h)
    vals = [linalg.norm(R),linalg.norm(r),linalg.norm(h),linalg.norm(h+plane)/linalg.norm(plane),
            linalg.norm(c),ratio[1]/ratio[0],pure,linalg.norm(h/weights(p)),
            linalg.norm(e),sep,min(chord.guard(z)),cond,linalg.norm(J.T@R),
            linalg.svdvals(T*sc)[-1],linalg.svdvals(J)[-1],res,z[0],z[1]]
    return R,J,N,vals,h


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    for name,value in dict(n=76,m=13,l=11,steps=104,limit=10,degree=90,
                           order=6,sigma=.02,R=13.5,floor=0.,beta=.04).items():
        parser.add_argument("--"+name,type=type(value),default=value)
    bf.measure = measure
    bf.run(parser.parse_args())
