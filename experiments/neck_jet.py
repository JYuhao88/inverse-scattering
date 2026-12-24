"""Floating finite coercion test at the minimum radius of an enclosing torus."""
from neck_pole import *
seed=[5.848807189180196, 1.5431123195024148, 2.9271428398367716, -5.601855306067747, -3.057060019026286]


def jet(v,r,n=48,m=34,check=False,lat=(1.,)):
    x,q,err=response(v,n,m,check,lat)
    y=v[3]
    s,w=rule(m)
    p=x.real[None,:]
    h=y-x.imag[None,:]
    g=r-p+2*p*s[:,None]
    l=np.sqrt((r-p)**2+h*h+4*r*p*s[:,None])
    G=2*np.sqrt(p)/n*w[:,None]*np.exp(1j*l)/l
    c=(1j*l-1)/l**2
    d=(3-3j*l-l*l)/l**4
    e=(15j*l-15+6*l*l-1j*l**3)/l**6
    t=np.asarray(lat)
    a=np.sqrt(1-t*t)
    u=1j*t
    f=np.exp(u*y)*special.j0(a*r)
    df=-np.exp(u*y)*a*special.j1(a*r)
    P=np.array([f,u*f,df,u*u*f,u*df,u**3*f])
    Y=np.stack([G,G*c*h,G*c*g,G*(c+d*h*h),G*d*g*h,G*h*(3*d+e*h*h)]).sum(axis=1)
    return P-Y@q,err


def onwall(j,r,c,b):
    F,Y,R,D,W,T=j
    k=2/r+c*r
    return np.stack([F,Y,(F+D+k*R)/r**2,T+3*k*W+(b/r)*R])


def geometry(v,r,c,b,n=160):
    A=7.
    k=2/r+c*r
    if k<=0:
        return False,None
    C=A/k
    H=-b/r*C*C/(3*A)
    g,a,s,y,h=v
    t=(np.array([g,g+2*a])-r)/A
    margin=24*t.min()*np.sqrt(max(2-t.max(),0.))-abs(H)*t.max()-abs(h-y)-np.hypot(s,h)
    theta=2*np.pi*np.arange(n)/n
    u=1+np.cos(theta)
    return bool(0<t.min() and t.max()<2 and margin>.2), r+A*u+1j*(y+H*u+np.sin(theta)*np.sqrt(C+24**2*u))


def inspect(v,r,c,b,aux=0.,lat=.2,n=96,m=72):
    j,err=jet(v,r,n,m,True,[1.,lat])
    q=j@np.array([1.,aux])
    valid,Y=geometry(v,r,c,b)
    wr=onwall(q,r,c,b)
    print('point',r,'v',v.tolist(),'cb',c,b,'aux',aux,'jerr',la.norm(wr),
          'quad',err,'curv',-q[3]/q[2],'thirdIm',((q[5]+3*(2/r+c*r)*q[4])/q[3]).imag,
          'valid',valid,flush=True)
    if valid:
        x,z,_=response(v,n,m,True,[1.,lat])
        B=beams(Y,np.array([1.,lat]))[0]
        F=(B-normalized_layer(Y,x,m)[0]@z)@np.array([1.,aux])/np.sqrt(Y.real)
        print('wall',abs(F).max(),la.norm(F)/np.sqrt(len(F)),flush=True)


def pure():
    v=np.array(seed)
    h=v[4]
    for r in [.06,.1,.2,.4,.65,.9,1.15,1.4,1.7,2.,2.25]:
        def f(p):
            return jet(np.r_[p,h],r,56,40)[0][:2,0].copy().view(float)
        sol=optimize.root(f,v[:4],tol=2.e-11)
        if la.norm(sol.fun)>1.e-7:
            print('lost',r,la.norm(sol.fun));break
        v=np.r_[sol.x,h]
        j=jet(v,r,96,72,True)[0][:,0]
        k=(-j[3]/j[2]).real
        c=(k-2/r)/r
        b=-r*((j[5]+3*k*j[4])/j[2]).real
        print('pure',r,la.norm(j[:2]),abs(j[3]),flush=True)
        inspect(v,r,c,b)
        if r==.2 or r==1.4:
            inspect(v,r,c,b,n=160,m=100)


if __name__=='__main__':
    pure()
