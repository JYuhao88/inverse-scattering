"""Two polar constraints and an ellipsoid of all possible physical pressures.
Run on DevCloud with the snapshot launcher. See polar-1448.md.
"""
from certify_pressure_gap import (C,A,acb_mat,dagger,dotnorm,lower,
        enclosure,qradius,slice_bound,avg_bound)

# Same center quadrature and uniform RMS error as certify_pressure_gap.test.
def matrix(data0,h,count=8,n=192,p=320):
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
    return K,err

def col(v):
    return acb_mat([[x] for x in v])

def length(x):
    return dotnorm(x)/A(x.nrows()).sqrt()

def family(h,R,K,err):
    n=K.nrows()
    angle=[2*A.pi()*j/n for j in range(n)]
    z=[h*x.sin() for x in angle]
    r=[R+h*x.cos() for x in angle]
    assert all(0<x<23 for x in r) and h<2
    v=col([C(0,x).exp() for x in z])
    P=acb_mat([[x,x.conjugate()] for x in v.entries()])
    def adj(x):
        return dagger(x)*C(A(1)/n)
    Pu=P*(adj(P)*P).inv()
    U=K-Pu*(adj(P)*K)
    H=adj(U)*U
    lam=lower(H)
    print('matrix',n,'err',err,'smin',lam.sqrt(),flush=True)
    if not lam>err**2:
        return
    J=acb_mat([[1,0],[0,1]])
    inv=(H-J*C(err**2)).inv()
    V=inv*H.inv()
    free=v-K*((adj(K)*K).inv()*(adj(K)*v))
    gam=(adj(P)*free)[1,0]
    if abs(gam)>0:
        gam=gam/abs(gam)
    else:
        gam=C(1)
    print('gamma direction',gam,flush=True)
    for scale in ['0.8','0.5','0.92','0','-0.5']:
        gamma=A(scale)*gam
        a=Pu*col([1,gamma])
        b=adj(K)*a
        w=a-U*inv*b
        radius=err*((adj(a)*a+dagger(b)*inv*b)[0,0].real).sqrt()
        norm=length(w)+radius/(lam-err**2).sqrt()
        W=adj(w)
        Q=adj(U)
        def support(f):
            k=Q*f
            rem=radius*abs((dagger(k)*V*k)[0,0]).sqrt()
            return (W*f)[0,0],rem
        c=A('.01')
        eps=A('.00005')
        df=col([(C(y*y/2,x)*C(0,x).exp()) for x,y in zip(z,r)])
        d,rad=support(df)
        # Convexity of |1-s*d| on [0,eps]; Taylor error of F bounded by 20000*s^2
        pole=(1-abs(1-eps*d))/eps-rad-norm*20000*eps
        print('trial',n,scale,'norm',float(norm),'pole',float(pole),flush=True)
        if not pole>c:
            continue
        count=0
        intervals=[(A(0),A.pi(),0)]
        ok=True
        while intervals:
            l,u,depth=intervals.pop()
            if 1-l.cos()<eps and 1-u.cos()<eps:
                continue
            x=(l+u)/2
            f=col([C(0,X*x.cos()).exp()*(Y*x.sin()).bessel_j(0) for X,Y in zip(z,r)])
            t,bound=support(f)
            margin=1-c*(1-x.cos())-abs(t)-bound
            count+=1
            if margin>(25*norm+c)*(u-l)/2:
                continue
            if margin<0 or depth>=27:
                print('miss',float(x),float(margin),depth,flush=True)
                ok=False
                break
            intervals.extend([(l,x,depth+1),(x,u,depth+1)])
        if ok:
            print('CERTIFIED',n,scale,c,norm,pole,count,flush=True)
            return True
    return False

if __name__=='__main__':
    data=enclosure()
    R=data[0]
    h=A('1.8')
    for n in [16,8]:
        K,err=matrix(data,h,count=n)
        if family(h,R,K,err*A('1.0001')):
            break
    else:
        print('inconclusive')
