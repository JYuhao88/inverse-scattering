"""Numerical coefficients for the independent two-meridian matrix test.

fit(r,theta,k,degree=5) returns L[2,6], A[2,degree+1,3].
theta = polar angle / pi.  k=None omits curvature. No certified arithmetic.
Rows on each complex field: value, tangential derivative, (1-k)*lap+k*radial.
L is paired with interleaved real,imag. A multiplies the unnormalized
[P_j(v), P_j(t), y P'_j(t)] for each j>=1. See positive-1491.md.
"""
from pole_contact_1491 import (np, l as order, L as eig, m, h, ha, ac, qc, Bc,
                               get_context, lru_cache, minimize)
from numpy.polynomial.legendre import legvander

def leg(x,n):
    p=legvander(x,n).T
    d=np.zeros_like(p)
    d[1]=1
    for i in range(2,n+1):
        d[i]=d[i-2]+(2*i-1)*p[i-1]
    return p,d

@lru_cache(maxsize=64)
def grid(n,degree):
    t=np.cos(np.arange(n+1)*np.pi/n)
    y=np.sin(np.arange(n+1)*np.pi/n)
    p,d=leg(t,len(m)-1)
    q=qc@p
    x=np.array([q.real,q.imag])
    idx=np.r_[np.arange(n+1),np.arange(n-1,0,-1)]
    e=np.r_[y,-y[-2:0:-1]]
    g=p[:,idx]
    b=d[:,idx]*e
    H=np.empty((degree,3,n+1,2*n))
    H[:,0]=p[1:degree+1,:,None]
    H[:,1]=g[1:degree+1,None,:]
    H[:,2]=b[1:degree+1,None,:]
    return x,g,b,H.reshape(3*degree,-1)

@lru_cache(maxsize=256)
def base(r):
    return h(r),h(r,True)

@lru_cache(maxsize=256)
def meridian(theta):
    z,s=np.cos(np.pi*theta),np.sin(np.pi*theta)
    if theta==0 or theta==1: s=0.
    p,d=leg(z,len(m)-1)
    return z,s,p[:,0],s*d[:,0]

def raw(r,theta,k,n,degree):
    x,p,d,H=grid(n,degree)
    Hr,dHr=base(r)
    z,s,t,g=meridian(theta)
    ep=np.exp(1j*r*z)
    c=m*Hr/ha
    rows=[c@p,c@d/r]
    vals=[(ac*Hr)@t+ep,(ac*Hr)@g/r+1j*s*ep]
    if k is not None:
        a=(1-k)*(eig/(r*r))*Hr+k*dHr
        rows.append((m*a/ha)@p)
        vals.append((ac*a)@t+((1-k)*(s*s+2j*z/r)+k*1j*z)*ep)
    val=np.asarray(vals)
    D=np.empty((len(val)*2,2))
    D[::2,0]=-val.imag
    D[::2,1]=D[1::2,0]=val.real
    D[1::2,1]=val.imag
    P=np.array(rows)
    J=np.empty((D.shape[0],2*n))
    J[::2],J[1::2]=P.real,P.imag
    width=D.shape[0]
    N=width+3*degree
    G=np.zeros((N,N))
    G[:width,:width]=4*D@D.T
    for j in range(1,degree+1):
        i=width+3*(j-1)
        G[i:i+3,i:i+3]=np.array([[1,t[j],g[j]],[t[j],1,0],[g[j],0,eig[j]/2]])/Bc[j]
    C=np.zeros((N,2))
    C[:width]=2*D
    F=np.vstack(((J[:,None,:]-(D@x)[:,:,None]).reshape(width,-1),-H))
    return width,G,C,F,np.repeat(x,2*n,axis=1)

def solve(data,effort=1):
    width,G,C,F,x=data
    H=G+(F@F.T)/F.shape[1]
    H.flat[::H.shape[0]+1]+=1.e-8
    R=np.linalg.inv(np.linalg.cholesky(H))
    # Whiten averaged normal equations. The minimizer is a cheap starting point.
    C=R@C
    G=R@G@R.T
    F=R@F
    init=C.T-(x@F.T)/F.shape[1]
    def func(arg,rate):
        A=arg.reshape(2,-1)
        Z=x+A@F
        P=A@G-C.T
        B=P@A.T-A@C
        b0,b1=Z
        d=(B[0,0]-B[1,1]+b0*b0-b1*b1)*.5
        e=B[0,1]+b0*b1
        t=(B[0,0]+B[1,1]+b0*b0+b1*b1)*.5+1.
        h=np.sqrt(d*d+e*e+1e-30)
        peak=np.max(t+h)
        upper=np.exp(rate*(t+h-peak))
        lower=np.exp(rate*(t-h-peak))
        tot=np.sum(upper+lower)
        val=peak+np.log(tot)/rate
        s=(upper+lower)/tot
        g=(upper-lower)/tot/h
        W00=s+d*g; W01=e*g; W11=s-d*g
        M01=W01.sum()
        M=np.array([[W00.sum(),M01],[M01,W11.sum()]])
        grad=M@P+np.array([W00*b0+W01*b1,W01*b0+W11*b1])@F.T
        return val,grad.ravel()
    y=init.ravel()
    if effort>0:
        for beta,steps in ((22.,16),(125.,25),(520.,40)):
            res=minimize(func,y,args=(beta,),jac=True,method="L-BFGS-B",
                         options=dict(maxiter=int(effort*steps),ftol=1e-8))
            y=res.x
            if res.fun<.68: break
    return y.reshape(2,-1)@R

def fit(r,theta,k,degree=5,n=17,effort=1):
    data=raw(float(r),float(theta),None if k is None else float(k),n,degree)
    V=solve(data,effort)
    width=data[0]
    L=np.zeros((2,6))
    L[:,:width]=V[:,:width]
    A=np.zeros((2,degree+1,3))
    A[:,1:]=V[:,width:].reshape(2,degree,3)
    return L,A

def cost(r,theta,k,coef,n=35):
    L,A=coef
    width,G,C,F,x=raw(r,theta,k,n,A.shape[1]-1)
    V=np.hstack([L[:,:width],A[:,1:].reshape(2,-1)])
    Z=x+V@F
    B=np.eye(2)+(V@G-C.T)@V.T-V@C
    b0,b1=Z
    d=(B[0,0]-B[1,1]+b0*b0-b1*b1)*.5
    e=B[0,1]+b0*b1
    t=(B[0,0]+B[1,1]+b0*b0+b1*b1)*.5
    return np.max(t+np.sqrt(d*d+e*e))

def calc(args):
    return cost(*args,fit(*args))

if __name__=="__main__":
    with get_context('fork').Pool(8) as pool:
        for r in [6.43,7.,8.,9.,11.,13.,16.]:
            for k in [None,0,.3,.6,1.]:
                ans=pool.map(calc,[(r,j/24,k) for j in range(25)])
                print(r,k,np.round(max(ans),3),np.argmax(ans),' '.join("%.2f"%x for x in ans),flush=True)
