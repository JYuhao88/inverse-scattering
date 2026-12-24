"""Non-circular double level. Run on DevCloud. Floating trial vectors only."""
from oval_wall import basis, la, np, R
from flint import arb as A, arb_mat as M, ctx
ctx.prec=144
if not __debug__: raise RuntimeError("requires assertions")
S=A(7)/4
ell=S.log()
pi=A.pi()
rt=A(2).sqrt()
a=A("4.155633295092")
b=A("0.002920775081642")
c=A("0.30")
L,m=60,18
N,K=210,416
rad=A("5e-9")
lift=A("1e-11")
g=A("0.4")
error=A("1e-19")

def rule():
    Q=[A.legendre_p_root(N,i,weight=True) for i in range(N)]
    t=[(1+u)/2 for u,v in Q]
    wt=[v/(2*K) for u,v in Q]
    angle=[2*pi*j/K for j in range(K)]
    theta=[[(j*x).cos() for x in angle] for j in range(4)]
    vals=[[] for _ in range(4)]
    for s,w in zip(t,wt):
        u=(s*ell).exp()
        X,Y,Z=a*u,b/u,c/(u*u)
        h=[[] for _ in range(4)]
        for j in range(K):
            l,q,p=[theta[i][j] for i in (1,2,3)]
            rho=R+(X+Y)*l+Z*q
            T=X*X+Y*Y+4*Z*Z-2*X*Y*q-4*X*Z*p+4*Y*Z*l
            f=1+1/(4*rho*rho)
            h[0].append(T*f)
            h[1].append(w)
            h[2].append(u*((2*X-2*Y*q-4*Z*p)*f-T*l/(2*rho**3)))
            h[3].append(((2*Y-2*X*q+4*Z*l)*f-T*l/(2*rho**3))/u)
        for H,row in zip(vals,h): H.append(row)
    return t,angle,*vals

def angular(k,angles,odd):
    Q=[[rt*((j*x).sin() if odd else (j*x).cos()) for x in angles]
       for j in range(1,k+1)]
    if not odd: Q.insert(0,[A(1)]*len(angles))
    return M(Q)

def ldl(H):
    s=len(H)
    neg=0
    for k in range(s):
        h=H[k][k]
        assert h>0 or h<0,(k,h)
        if h<0: neg+=1
        for i in range(k+1,s):
            v=H[i][k]/h
            for j in range(k+1,i+1): H[i][j]-=v*H[j][k]
    return neg

def inertia(t,angle,V,W):
    l0,m0=6,12
    T=M([[(pi*j*x).cos() for x in t] for j in range(2*l0+1)])
    U=M([[(j*x).cos() for x in angle] for j in range(2*m0+1)]).transpose()
    def moments(power):
        v=T*M([[V[i][j]**power*W[i][j] for j in range(K)] for i in range(N)])*U
        return [[v[i,j]+A(0,error) for j in range(2*m0+1)] for i in range(2*l0+1)]
    B,B2=moments(1),moments(2)
    eta=min(((l0+1)*pi/ell)**2,(pi/ell)**2+(m0+1)**2)-70-g
    assert eta>0
    for odd in (0,1):
        ids=[(i,j) for i in range(1,l0+1) for j in range(odd,m0+1)]
        d=[(pi*i/ell)**2+j*j for i,j in ids]
        def elem(v,x,y):
            i,j=x; h,k=y
            def f(r):return v[abs(i-h)][r]-v[i+h][r]
            return (f(abs(j-k))+(-1)**odd*f(j+k))/(rt**(int(j==0)+int(k==0)))
        def block(v):return M([[elem(v,x,y) for y in ids] for x in ids])
        P=block(B)
        Z=block(B2)-P*P
        results=[]
        for lam in (-g,g):
            for take in (0,1):
                H=[[(d[i]-lam if i==j else 0)-P[i,j]-take*Z[i,j]/eta
                     for j in range(len(ids))] for i in range(len(ids))]
                results.append(ldl(H))
        print('inertia',odd,results,flush=True)
        assert results==[1-odd,1-odd,2-odd,2-odd]

def vector(odd):
    w,h,blocks=basis(L,m,90)
    v=abs(float(a)*w-float(b)/w-2*float(c)/w**2)**2
    rho=R+(float(a)*w+float(b)/w+float(c)/w**2).real
    Y,d,_=blocks[odd]
    H=np.diag(d)-Y.T@((h*(v*(1+.25/rho**2)).ravel())[:,None]*Y)
    _,Z=la.eigh(H,subset_by_index=(1-odd,1-odd))
    return M([[A(float(x)) for x in row] for row in Z[:,0].reshape(L,-1)])

def check():
    assert a-abs(b)-2*c-10*rad>3 and R-a*S*S-b-c-10*rad>3
    t,theta,V,W,V1,V2=rule()
    inertia(t,theta,V,W)
    P=M([[rt*(pi*j*x).sin() for x in t] for j in range(1,L+1)])
    jac=[]
    for odd in (0,1):
        T=angular(m,theta,odd)
        C=vector(odd)
        D=M([[(j*j+(pi*i/ell)**2)*C[i-1,j-odd] for j in range(odd,m+1)]
             for i in range(1,L+1)])
        mass=sum(x*x for x in C.entries())
        assert abs(mass-1)<A(".00001")
        y=P.transpose()*C*T
        z=P.transpose()*D*T
        h=0; norm=0; da=0; db=0
        res=[]
        for i in range(N):
            line=[]
            for j in range(K):
                v=y[i,j]
                w=W[i][j]
                r=z[i,j]-V[i][j]*v
                h+=v*r*w; norm+=r*r*w
                da-=v*v*w*V1[i][j]; db-=v*v*w*V2[i][j]
                line.append(r*w)
            res.append(line)
        mu=(h+A(0,error))/mass
        e2=(norm+A(0,error))/mass
        assert e2<A('1e-4') and abs(mu)<A('1e-6')
        above=200
        F=P*M(res)*angular(above,theta,odd).transpose()
        low=sum((abs(F[i-1,j-odd])+error)**2/((pi*i/ell)**2+j*j)
               for i in range(1,L+1) for j in range(odd,above+1))
        et=min(((L+1)*pi/ell)**2,(pi/ell)**2+(above+1)**2)
        dn=(low/mass+e2/et).sqrt()+abs(mu)/(pi/ell)
        corr=2*(1+71/(g-abs(mu)))*dn*dn
        print("level",odd,mu,"norm2",e2,"dual",dn,"error",corr,flush=True)
        da=(da+A(0,error))/mass
        db=(db+A(0,error))/mass
        drift=300*rad
        delta=4*dn*(71+g).sqrt()/g+4*drift/g
        gap=400*delta+5000*rad
        print("variation",da,db,gap,flush=True)
        jac.append([da,db,abs(mu)+corr+2*gap*rad+200*lift])
    det=abs(jac[0][0]*jac[1][1]-jac[1][0]*jac[0][1])
    for j in (1,0):
        offset=sum(abs(jac[1-i][j])*jac[i][2] for i in (0,1))/det
        print("offset/radius",offset/rad,flush=True)
        assert offset<rad
    print('certified level and transverse rank under stated error bounds')
if __name__=="__main__":check()
