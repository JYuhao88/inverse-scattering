"""Sampled matrix contraction for real positive pole measures, exploratory only."""
from pole_contact_1491 import *
from scipy.special import eval_legendre, eval_jacobi
from scipy.linalg import solve_triangular

def matrices(r,theta,k,n=18,degree=5):
    z,s=np.cos(np.pi*theta),np.sin(np.pi*theta)
    t,y,_=grid(n)
    U,P,q,_=system('ball',r,theta,n)
    v=P[0]/U[0]
    p=np.array([q.real,q.imag])
    g=np.array([v.imag,v.real])
    f=(p+g)*.5
    F=list((p-g)*.5)
    for j in range(1,degree+1):
        c=np.sqrt(Bc[j])
        w=np.sqrt(L[j]/2)
        b=eval_legendre(j,t)
        d=y*((j+1)/2)*eval_jacobi(j-1,1,1,t)/w
        F.extend((c*b,c*d))
        h=eval_legendre(j,z)
        h1=s*(j+1)/2*eval_jacobi(j-1,1,1,z)/w
        h2=1-h*h-h1*h1
        if j>=2 and h2>1e-11:
            extra=(eval_legendre(j,z*t+s*y)-h*b-h1*d)/np.sqrt(h2)
            F.append(extra*c)
    nF=len(F)
    for i in [1,2]:
        if i==2 and k is None: continue
        g=P[i]-U[i]*v
        if i==2: g=(1-k)*g+k*(P[3]-U[3]*v)
        F.extend((g.real,g.imag))
    return f,np.array(F),nF

def fit(data,old=None):
    f,F,d=data
    p=len(F)
    sig=np.maximum(np.sqrt(np.mean(F*F,axis=1)),1e-10)
    G=np.diag(np.arange(p)<d)
    T=F/sig[:,None]
    R=np.linalg.cholesky(T@T.T/T.shape[1]+G/(sig[:,None]**2)+np.eye(p)*1e-6)
    R=solve_triangular(R,np.diag(1/sig),lower=True)
    F=R@F
    G=R@G@R.T
    def func(x,rate):
        A=x.reshape(2,p)
        w=f-A@F
        H=A@G@A.T
        d=(H[0,0]-H[1,1]+w[0]*w[0]-w[1]*w[1])*.5
        e=H[0,1]+w[0]*w[1]
        t=(H[0,0]+H[1,1]+w[0]*w[0]+w[1]*w[1])*.5
        m=np.sqrt(d*d+e*e+1e-30)
        peak=np.max(t+m)
        upper=np.exp(rate*((t+m)-peak))
        lower=np.exp(rate*((t-m)-peak))
        tot=np.sum(upper+lower)
        val=peak+np.log(tot)/rate
        s=(upper+lower)/tot
        h=(upper-lower)/tot/m
        W=np.array([[s+d*h,e*h],[e*h,s-d*h]])
        grad=W.sum(axis=2)@A@G-np.einsum('ijm,jm->im',W,w)@F.T
        return val,grad.ravel()
    x=np.zeros(2*p)
    for rate,steps in ((5,25),(30,40),(150,55),(600,65)):
        res=minimize(func,x,args=(rate,),jac=True,method="L-BFGS-B",
                options=dict(maxiter=steps,ftol=1e-10))
        x=res.x
        if res.fun<.67: break
    return x.reshape(2,p)@R

def cost(data,coef):
    f,F,d=data
    w=f-coef@F
    A=coef[:,:d]
    H=A@A.T
    return np.max(np.linalg.eigvalsh(H[None,:,:]+np.einsum('in,jn->nij',w,w)))

def worker(arg):
    r,theta,k=arg
    data=matrices(r,theta,k,22)
    A=fit(data)
    return cost(matrices(r,theta,k,39),A)
if __name__=='__main__':
    with get_context('fork').Pool(8) as pool:
        for r in [6.43,7.,8.,9.,11.,13.,16.]:
            for k in [None,0,.3,.6,1.]:
                vals=pool.map(worker,[(r,j/24,k) for j in range(25)])
                print(r,k,round(float(max(vals)),3),int(np.argmax(vals)),' '.join("%.2f"%v for v in vals),flush=True)
