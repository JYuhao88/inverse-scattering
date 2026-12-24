"""True pressure obstruction on a neighborhood of the double eigenvalue.
DevCloud only. See pressure-1440.md, reference c3e85593.
"""
from certify_double import (C, A, data, acb_mat, realframe, part, normh,
                            dotnorm, dagger, potential)


def enclosure():
    d, M, N, T = 6, 13, 12, 40
    R, ell, f, q, grad = data("c3e85593", d, -1)
    modes = [(n, m) for n in range(1,N+1) for m in range(-M,M+1)]
    n = len(modes)
    pi2 = (A.pi()/ell)**2
    high = min(((N+1)**2*pi2).lower(), (pi2+(M+1)**2).lower())
    rho = (R*(1-q)).lower()
    tau = (high-grad**2*(1+1/(4*rho**2))).lower()
    assert tau > 0
    B = potential(R,ell,f,q,grad,d,M,N,T,modes,1)
    E = potential(R,ell,f,q,grad,d,M,N,T,modes,2)
    L = -B
    for i,(k,j) in enumerate(modes):
        L[i,i] += k*k*pi2+j*j
    V,W = realframe(L,modes,M,N)
    herm = dagger(V)
    VV = herm*V
    for i in range(n):
        VV[i,i] -= 1
    eps = normh(VV)
    assert eps < A("1e-7")
    x = (1+eps).sqrt().upper()
    y = (x*max(W[2:])).upper()
    A0 = herm*(L*V)
    QB = herm*((E-B*B)*V)
    X = part(V,0,0,n,2)
    raw = (dotnorm(L*X)**2+abs(QB[0,0])+abs(QB[1,1])).sqrt().upper()
    for i in range(n):
        for j in range(n):
            A0[i,j] *= W[i]*W[j]
            QB[i,j] *= W[i]*W[j]/tau
    small = dotnorm(part(A0,2,0,n-2,2))
    big = (abs(QB[0,0])+abs(QB[1,1])).sqrt().upper()
    for i in range(2,n):
        A0[i,i] -= -1 if i == 2 else 1
    dy = normh(part(A0,2,2,n-2,n-2))
    mix = normh(part(QB,2,2,n-2,n-2)).sqrt().upper()
    r = A("0.0003")
    h = rho-r
    delta = r*(2*(grad+r)*(1+1/(4*h*h))+(grad+r)**2/(2*h**3))
    z = 1/tau.sqrt()
    l, u, c = 1-dy-y*y*delta, 1-z*z*delta, mix+y*z*delta
    assert l > 0 and u > 0 and l*u-c*c > 0
    a, b = small+x*y*delta, big+x*z*delta
    low = (a*u+b*c)/(l*u-c*c)
    high = (b*l+a*c)/(l*u-c*c)
    diff = ((y*low)**2+(z*high)**2).sqrt().upper()
    resid = (raw+delta*x).upper()
    print("delta diff resid",delta,diff,resid,flush=True)
    return R,ell,f,X,modes,grad,rho,r,diff,resid


def avg_bound(dist, R, h, G):
    # Cauchy bound on the mean of 1/r^2 and direct asinh on 1/r
    j = R-h
    t = (2*(j*(R+9)).sqrt()/dist).asinh()/(2*j.sqrt())
    return t, G*(t*(1+1/(2*(R-9)))+1/(2*dist*j.sqrt()))


def slice_bound(f,ell,R,h,r,steps=48):
    # L2 bounds on (t/ell)*G and G_t, using the actual meridian radius.
    j = R-h
    ag = A(0)
    ad = A(0)
    for k in range(steps):
        hi,lo = (k+1)*ell/steps,k*ell/steps
        b = {m: abs(v)*((hi if m > 0 else lo)*m).exp() for m,v in f.items()}
        rest = sum(v for m,v in b.items() if m != 1)
        small = R-sum(b.values())-r
        large = R+sum(b.values())+r
        dist = abs(f[1])*lo.exp()-rest-r-h
        assert dist > 0 and small > 0
        speed = sum((m*v)**2 for m,v in b.items()).sqrt()+r
        G = (2*(j*large).sqrt()/dist).asinh()/(2*j.sqrt())
        # |d_t| <= |L|*(meridian distance + x*(1-cos(phi)))/d
        grad = G/small+1/(2*small.sqrt())+(1+1/dist)/(2*j.sqrt())
        ag += (G*hi/ell)**2
        ad += (grad*speed)**2
    return (ag/steps).sqrt().upper(),(ad/steps).sqrt().upper()


def lower(A0):
    # lower singular value via trace and exact Hermitian 2x2 discriminant
    a,b = A0[0,0].real,A0[1,1].real
    return ((a+b-((a-b)**2+4*abs(A0[0,1])**2).sqrt())/2).lower()


def test(data0,h,count=8,n=192,p=320):
    R,ell,f,X,modes,grad,rho,r,diff,resid = data0
    pi = A.pi()
    b = {m:v*(ell*m).exp() for m,v in f.items()}
    W = sum(abs(v)*(ell*max(0,m)).exp() for m,v in f.items() if m != 1)
    D = abs(f[1])-W-r-h
    D1 = abs(b[1])-sum(abs(v) for m,v in b.items() if m!=1)-r-h
    assert D > 0 and D1 > 0 and R > 10 and qradius(f,ell)+r < 9
    bound,dbound = slice_bound(f,ell,R,h,r)
    _,move = avg_bound(D1,R,h,A(1))
    coeff = []
    for a in range(2):
        coef = {}
        for i,(k,m) in enumerate(modes):
            coef[m] = coef.get(m,C(0))+(-1)**k*k*pi*A(2).sqrt()*X[i,a]/ell
        coeff.append(coef)
    sw,sv = A(".12"),A(".09")
    eta = sum(abs(v)*((abs(m)*sw).exp()-1) for m,v in b.items())
    a1 = D1**2-2*D1*eta
    a2 = D1**2-2*(R+9)*(R+h)*(sv.cosh()-1)
    assert a1 > 0 and a2 > 0
    f1 = (R+9+eta).sqrt()*eta.exp()/a1.sqrt()
    f2 = (R+9).sqrt()*((R+h)*sv.sinh()).exp()/a2.sqrt()
    v1 = sum(sum(abs(v)*(abs(m)*sw).exp() for m,v in c.items())**2
             for c in coeff).sqrt()
    v2 = sum(sum(abs(v) for v in c.values())**2 for c in coeff).sqrt()
    v3 = sum(abs(v)**2 for c in coeff for v in c.values()).sqrt()
    e1 = 2*pi*(v1*f1/((sw*n).exp()-1)+v2*f2/((sv*p).exp()-1))
    e2 = pi*v3*move*r
    e3 = pi*(2*dbound*diff+ell*bound*resid)
    err = (e1+e2+e3).upper()
    print("samples",h,"dist",D,D1,"errors",e1,e2,e3,flush=True)
    # Finite product trapezoid; exploit azimuthal reflection.
    assert p%2==0
    phi = [(2*k*pi/p).cos() for k in range(p//2+1)]
    walls = []
    for i in range(n):
        w = C(0,2*pi*i/n).exp()
        pos = R+sum(v*w**m for m,v in b.items())
        val = [sum(v*w**m for m,v in c.items()) for c in coeff]
        walls.append((pos.real,pos.imag,val))
    rows, incident = [], []
    for j in range(count):
        angle = 2*pi*j/count
        x,y = R+h*angle.cos(), h*angle.sin()
        incident.append([C(0,y).exp()])
        u = [C(0),C(0)]
        for rad,t,vals in walls:
            a,z = rad*rad+x*x+(t-y)**2,2*rad*x
            L = C(0)
            for k,ct in enumerate(phi):
                dist = (a-z*ct).sqrt()
                L += (1 if k==0 or k==p//2 else 2)*C(0,dist).exp()/dist
            for i in range(2):
                u[i] += vals[i]*rad.sqrt()*L
        rows.append([v*pi/(n*p) for v in u])
    K,v = acb_mat(rows),acb_mat(incident)
    H = dagger(K)*K*C(A(1)/count)
    U = dagger(K)*v*C(A(1)/count)
    lam = lower(H-U*dagger(U))
    print("lambda",lam,"err",err,flush=True)
    if not lam > err**2:
        return False
    eta0 = ((lam.sqrt()-err)/(normh(H).sqrt()+err)).lower()
    print("strict separation",eta0,flush=True)
    return eta0 > 0


def qradius(f,ell):
    return sum(abs(v)*(max(m,0)*ell).exp() for m,v in f.items())


if __name__ == "__main__":
    pars = enclosure()
    passed = [test(pars,A(h)) for h in ("1.15","1.5","1.8")]
    print("results",passed)
    assert any(passed)
