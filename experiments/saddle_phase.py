"""Phase-separated finite-R diagnostic for saddle_torus. Numerical only."""
from math import pi
import numpy as np
from scipy import special as sp, linalg as la
import saddle_torus as st
from functools import lru_cache
from flint import arb,ctx
ctx.prec=192

@lru_cache(None)
def outgoing(R,lat):
    result=[]
    for t in lat:
        if t==1.:
            result.append(1.+0j)
            continue
        u=arb(R)*(1-arb(t)**2).sqrt()
        result.append(complex(float(u.cos()),float(u.sin())))
    return np.array(result)

def robust(h,r,R,lat):
    u,v=np.cos(h)[:,None],np.sin(h)[:,None]
    beta=np.sqrt(1-lat**2)
    g=np.sqrt(1+r*u/R)*np.exp(1j*r*v*lat)
    phase=outgoing(R,tuple(lat))*np.exp(1j*r*u*beta)
    z=(R+r*u)*beta
    j0=np.ones_like(z)
    j1=np.zeros_like(z)
    j=(beta>0)
    j0[:,j]=(phase[:,j]*sp.hankel1e(0,z[:,j])).real
    j1[:,j]=(phase[:,j]*sp.hankel1e(1,z[:,j])).real
    f=g*j0
    return f,(.5*u/(R+r*u)+1j*v*lat)*f-g*beta*u*j1

def phase_rings(r,theta,R,sources,k):
    # Remove the common large phase before using doubles.
    x=r*np.cos(theta)[:,None]
    y=r*np.sin(theta)[:,None]-sources.imag
    a=x+sources.real
    d=np.hypot(2*R+a,y)
    corr=a+y*y/(d+2*R+a)
    pf=np.exp(2j*R)*np.exp(1j*(corr-np.pi/4))
    u=np.cos(theta)[:,None]
    v=np.sin(theta)[:,None]
    x=r*u-sources.real
    y=r*v-sources.imag
    l=2*R+r*u+sources.real
    p=np.hypot(x,y)
    d=np.hypot(l,y)
    h=4*(R+r*u)*(R+sources.real)
    dh=u/(R+r*u)
    node,weight=sp.roots_legendre(k)
    f=np.zeros_like(p,dtype=complex)
    df=f.copy()
    for w,dw,e in [(p,(u*x+v*y)/p,1),(d,(u*l+v*y)/d,-1)]:
        phase=np.exp(1j*(w+pi/4)) if e>0 else pf
        for t,g in zip((4*(node+1))**2,8*weight):
            z=e*t*(t-2j*w)/h
            dz=-e*2j*t*dw/h-z*dh
            f0=(g*np.exp(-t))*phase/np.sqrt(2*w+1j*t)/np.sqrt(1+z)
            f+=f0
            df+=f0*(1j*dw-dw/(2*w+1j*t)-.5*dz/(1+z))
    return f,df

def profile(a,b,s,R,L):
    lat=np.sin(np.linspace(-1.52,1.52,L)+.0001)
    th=2*pi*np.arange(96)/96
    f,df=robust(th,b,R,np.r_[1.,lat])
    q=np.exp(1j*th)+s*np.exp(-1j*th)
    A=np.vstack([f,df])
    rhs=np.r_[sp.j1(b)*q,sp.jvp(1,b)*q]-A[:,0]
    c,_,rank,sv=la.lstsq(A[:,1:],rhs,cond=3e-14)
    print("profile",R,lat.min(),lat.max(),rank,np.sum(abs(c)),la.norm(A[:,1:]@c-rhs))
    return lat,c


st.jets=robust
st.profile=profile
st.rings=phase_rings

def trial(R,n,meshes=96):
    a=sp.jn_zeros(1,1)[0]
    b,s,_=st.circle(a)
    lat,c=profile(a,b,s,R,184)
    obj=st.Chart(R,a,b,s,lat,c,n,n+5,meshes,64,11)
    z=None
    p=np.zeros(2)
    print("chart",R,n)
    for j in range(8):
        z,v,out,J=obj.solve(p,z)
        h=np.array([2.e-7,1.e-7])
        H=np.stack([(obj.solve(p+t,z)[1]-obj.solve(p-t,z)[1])/(2*t[k])
                    for k,t in enumerate(np.diag(h))],axis=1)
        step=la.solve(H,v)
        print("search",j,*p,z[-1],*v,*H.ravel(),*step)
        if la.norm(step/[2.e-7,2.e-8])<1:
            obj.report(z,v,out,J)
            print("hessian",*la.eigh((H+H.T)/2)[0])
            print("result",st.json.dumps(dict(R=R,n=n,z=z.tolist())))
            return obj,p,z,H,lat,c
        p-=step/max(1,la.norm(step/[.0005,.00002]))
    raise ArithmeticError("no stationary point")

if __name__=="__main__":
    for R in [2.**j for j in (56,48,40,32,24,16)]:
        for n in (13,15,17):
            try:
                trial(R,n)
            except (ArithmeticError,la.LinAlgError,ValueError) as e:print("failed",str(e))
