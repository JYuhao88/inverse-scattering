"""Physical pressure exclusion beyond the star condition. DevCloud only.
Center is the exact last decimal point of the two chord runs.
"""
from certify_double import (C, A, acb_mat, realframe, part, normh, dotnorm,
                            dagger, potential)
from certify_pressure_gap import avg_bound, lower, qradius
from pathlib import Path
import sys


def center(name):
    root = Path(__file__).parent/"devcloud/recovery-1441"
    src, = root.glob("*"+name+".txt")
    row = [line for line in src.read_text().splitlines() if line.startswith("point ")][-1]
    z = [A(a.strip()) for a in row[7:-1].split(",")]
    assert len(z) == 25
    R, ell, base = z[:3]
    assert ell > 0 and base > 0
    f = {1:C(base)}
    for m,a,b in zip(list(range(-5,0))+list(range(2,8)),z[3::2],z[4::2]):
        f[m] = C(a,b)*(-2*max(m-1,0)*ell).exp()
    n = 640
    d = A.pi()/n
    grid = [C(0,2*j*d).exp() for j in range(n)]
    curves = []
    speeds = []
    for t in [A(0),ell]:
        b = {m:u*(m*t).exp() for m,u in f.items()}
        s = [sum(abs(v)*abs(m)**j for m,v in b.items()) for j in range(4)]
        a = sum(abs(m*v)*(abs(m)-(1 if m>0 else -1))/2 for m,v in b.items())
        e = sum(abs(m*v)*(2*m*m-3*m+1)/6 for m,v in b.items())
        loss = 2*d*d*(a*a+s[1]*e)
        drift = d*sum(abs((m-1)*v) for m,v in b.items())
        y = [sum(v*w**m for m,v in b.items()) for w in grid]
        L = [sum(m*v*w**m for m,v in b.items()) for w in grid]
        speeds.append((max(abs(v).upper() for v in L)+d*s[2]).upper())
        wind = min((v*w.conjugate()).real.lower() for v,w in zip(y,grid))-drift
        angular = min((v.conjugate()*u).real.upper() for v,u in zip(y,L))
        gap = min(abs(v).lower() for v in L)**2
        for i in range(n):
            for j in range(i):
                gap = min(gap,(abs(y[i]-y[j])/abs(grid[i]-grid[j])).lower()**2)
        print("wind angular chord2",wind,angular,gap-loss,flush=True)
        assert wind>0 and gap-loss>A(".005")
        curves.append((y,s))
    err = d*d*sum(s[1]**2+(curves[0][1][0]+curves[1][1][0])*s[2] for y,s in curves)
    dist = min(abs(u-v).lower() for u in curves[0][0] for v in curves[1][0])**2-err
    grad = max(speeds)
    # A single common Laurent majorant works for all radii.
    size = qradius(f,ell)
    print("dist2 grad size",dist,grad,size,flush=True)
    assert dist>1 and R>size and R>10
    return R,ell,f,size/R,grad


def enclosure(name):
    d, M, N, T = 6, 15, 14, 56
    R, ell, f, q, grad = center(name)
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
    r = A("0.00003")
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
    T = acb_mat(2*M+1,n-2)
    for i,(k,m) in enumerate(modes):
        d0 = A(2).sqrt()*k*A.pi()*(-1)**k/ell
        for j in range(2,n):
            T[m+M,j-2] += d0*V[i,j]*W[j]
    lowtrace = normh(T*dagger(T)).sqrt().upper()
    dual = max((2*ell**2/(A.pi()**2*N)).upper(),(ell/(2*(M+1))).upper()).sqrt()
    Vmax = grad**2*(1+1/(4*rho**2))
    load = (tau.sqrt()*(big+mix*low)+Vmax*z*high+delta*(x+diff)).upper()
    error = (lowtrace*low+dual*load).upper()
    print("trace",lowtrace*low,dual*load,error,flush=True)
    return R,ell,f,X,modes,grad,rho,r,error


def test(data0,h,count=8,n=464,p=608):
    R,ell,f,X,modes,grad,rho,r,error = data0
    pi = A.pi()
    b = {m:v*(ell*m).exp() for m,v in f.items()}
    D1 = abs(b[1])-sum(abs(v) for m,v in b.items() if m!=1)-r-h
    assert D1 > 0 and R > 10 and qradius(f,ell)+r < 9
    bound,move = avg_bound(D1,R,h,A(1))
    coeff = []
    for a in range(2):
        coef = {}
        for i,(k,m) in enumerate(modes):
            coef[m] = coef.get(m,C(0))+(-1)**k*k*pi*A(2).sqrt()*X[i,a]/ell
        coeff.append(coef)
    sw,sv = A(".056"),A(".046")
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
    e3 = pi*bound*error
    err = (e1+e2+e3).upper()
    print("samples",h,"dist",D1,"errors",e1,e2,e3,flush=True)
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
    return eta0 > A(".005")


if __name__ == "__main__":
    pars = enclosure(sys.argv[1])
    assert test(pars,A(sys.argv[2]))
