"""Forward-zone stress tests and optional restricted-angle fit. Exploratory."""
from positive_fit_1491 import *
from time import monotonic

def mask(n,tmin,tmax):
    i=np.arange(n+1)
    j=np.r_[i,i[-2:0:-1]]
    return ((np.abs(i[:,None]-j[None,:])<=n*tmax+1e-9)&
            (np.abs(i[:,None]+j[None,:]-n)<=n*(1-tmin)+1e-9)).reshape(-1)

def restricted(r,theta,k,degree=5,n=17,effort=1,tmin=0.,tmax=.23):
    width,G,C,F,x=raw(r,theta,k,n,degree)
    pick=mask(n,tmin,tmax)
    V=solve((width,G,C,F[:,pick],x[:,pick]),effort)
    L=np.zeros((2,6))
    L[:,:width]=V[:,:width]
    A=np.zeros((2,degree+1,3))
    A[:,1:]=V[:,width:].reshape(2,degree,3)
    return L,A

def score(r,theta,k,coef,n=44,tmin=0.,tmax=1.):
    L,A=coef
    width,G,C,F,x=raw(r,theta,k,n,A.shape[1]-1)
    V=np.hstack([L[:,:width],A[:,1:].reshape(2,-1)])
    Z=x+V@F
    B=np.eye(2)+(V@G-C.T)@V.T-V@C
    b0,b1=Z
    d=(B[0,0]-B[1,1]+b0*b0-b1*b1)*.5
    e=B[0,1]+b0*b1
    t=(B[0,0]+B[1,1]+b0*b0+b1*b1)*.5
    return np.max((t+np.sqrt(d*d+e*e))[mask(n,tmin,tmax)])

def assess(args):
    r,theta,k=args
    ans=[cost(r,theta,k,fit(r,theta,k,d,n),n=47) for d,n in ((5,17),(5,25),(6,22))]
    for upper in [.32,.24,.20]:
        ana=restricted(r,theta,k,5,21,tmax=upper)
        ans.append(score(r,theta,k,ana,tmax=upper,n=47))
    return theta,k,*ans

if __name__=="__main__":
    with get_context('fork').Pool(8) as pool:
        for r in [6.43,6.5,6.65,6.8,7.]:
            args=[(r,j/200,k) for j in range(18,39) for k in [0.,.16,.36,.56,.76,.9,1.]]
            start=monotonic()
            row=np.array(pool.map(assess,args))
            print(r,'elapsed',round(monotonic()-start,2),flush=True)
            for j in range(2,row.shape[1]):
                print(j,'peak',np.round(row[np.argmax(row[:,j]),:],5),flush=True)
            print('k=0 peaks',np.round(np.max(row[row[:,1]==0,:],axis=0),4),flush=True)
