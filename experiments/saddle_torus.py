"""Finite coaxial torus pairs. Floating diagnostics, not enclosures.
The basis fields before radial interpolation are rings inside the inner torus.
"""
import numpy as np
from scipy import special as sp, linalg as la, optimize
import argparse, json
from math import pi
from saddle_scan import circle

def jets(h,r,R,lat):
    u,v=np.cos(h)[:,None],np.sin(h)[:,None]
    beta=np.sqrt(1-lat**2)
    z=(R+r*u)*beta
    g=np.sqrt(1+r*u/R)*np.exp(1j*r*v*lat)
    f=g*sp.j0(z)
    return f,(.5*u/(R+r*u)+1j*v*lat)*f-g*beta*u*sp.j1(z)

def profile(a,b,s,R,L):
    lat=np.sin(np.linspace(-1.52,1.52,L)+.0001)
    th=2*pi*np.arange(96)/96
    f,df=jets(th,b,R,np.r_[1.,lat])
    q=np.exp(1j*th)+s*np.exp(-1j*th)
    A=np.vstack([f,df])
    rhs=np.r_[sp.j1(b)*q,sp.jvp(1,b)*q]-A[:,0]
    c,_,rank,sv=la.lstsq(A[:,1:],rhs,cond=3e-9)
    print("profile",R,lat.min(),lat.max(),rank,np.sum(abs(c)),la.norm(A[:,1:]@c-rhs))
    return lat,c

def rings(r,theta,R,sources,k):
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
        phase=np.exp(1j*(w+e*pi/4))
        for t,g in zip((4*(node+1))**2,8*weight):
            z=e*t*(t-2j*w)/h
            dz=-e*2j*t*dw/h-z*dh
            f0=(g*np.exp(-t))*phase/np.sqrt(2*w+1j*t)/np.sqrt(1+z)
            f+=f0
            df+=f0*(1j*dw-dw/(2*w+1j*t)-.5*dz/(1+z))
    return f,df

def four(n,h):
    return np.exp(1j*np.outer(h,np.arange(-n,n+1)))

def taylor(r,h,R,f,df,k):
    # V=r^2 times the potential, Taylor coefficients from the polar PDE.
    cs=np.cos(h)[:,None]
    freq=np.fft.fftfreq(len(h))*len(h)
    V=[]
    g=[.25*(j+1)*(-cs)**j/(R+r*cs)**(j+2) for j in range(k)]
    g[0]+=1.
    for j in range(k):
        V.append(r*r*g[j]+(2*r*g[j-1] if j else 0)+(g[j-2] if j>1 else 0))
    C=[f,df]
    for j in range(k-1):
        a=np.fft.ifft(np.fft.fft(C[j],axis=0)*(freq**2)[:,None],axis=0)
        a-=r*(j+1)*(2*j+1)*C[j+1]+j*j*C[j]
        a-=sum(V[i]*C[j-i] for i in range(j+1))
        C.append(a/(r*r*(j+1)*(j+2)))
    return C

def evaluate(C,dr):
    y=0.
    dy=0.
    for c in reversed(C):
        dy=dy*dr[:,None]+y
        y=y*dr[:,None]+c
    return y,dy

def star(n,h):
    m=np.outer(h,np.arange(1,n+1))
    return np.c_[np.ones(len(h)),2*np.cos(m),-2*np.sin(m)]

class Chart:
    def __init__(self,R,a,b,s,lat,c,n,m,q,ng,order):
        self.R,self.a,self.b,self.s=R,a,b,s
        self.n,self.m=n,m
        self.h=h=2*pi*np.arange(q)/q
        self.X=star(n,h)
        self.P=four(m,h).conj().T/q
        self.H=four(n,h).conj().T[n:]/q
        self.Q=np.exp(1j*h)+s*np.exp(-1j*h)
        self.Qi=np.cos(h)/(1+s)+1j*np.sin(h)/(1-s)
        self.sources=.69*a*np.exp(1j*h)
        self.W=four(m,h)/q
        self.coeffs=[]
        for r in (a,b):
            v,dv=rings(r,h,R,self.sources,ng)
            P=v@self.W
            D=dv@self.W
            if r==a:
                self.N=la.inv(self.P@P)
            P=P@self.N
            D=D@self.N
            f,df=jets(h,r,R,np.r_[1.,lat])
            f=np.column_stack([P,f[:,0],f[:,1:]@c])
            df=np.column_stack([D,df[:,0],df[:,1:]@c])
            self.coeffs.append(taylor(r,h,R,f,df,order))
        self.count=2*n+1
        self.ind=np.array([0,n+1])
        self.free=np.delete(np.arange(2*self.count+1),self.ind)

    def project(self,V):
        f=self.H@(self.Qi[:,None].conj()*V).real
        g=self.H@(self.Q[:,None].conj()*V).imag
        return np.vstack([f.real,f[1:].imag,g[1:].real,g[1:].imag])

    def data(self,z):
        n=self.count
        f,df=evaluate(self.coeffs[0],self.X@z[:n])
        g,dg=evaluate(self.coeffs[1],self.X@z[n:2*n])
        coef=self.P@f
        S=la.lu_factor(coef[:,:-2])
        d=la.lu_solve(S,-coef[:,-2:])
        c=np.r_[d[:,0]+z[-1]*d[:,1],1.,z[-1]]
        normal=df@c
        dz=la.lu_solve(S,-self.P@(normal[:,None]*self.X))
        V=g@c
        J=np.column_stack([g[:,:-2]@dz,(dg@c)[:,None]*self.X,g[:,:-2]@d[:,1]+g[:,-1]])
        F=self.project(np.column_stack((V,J)))
        return F[:,0],F[:,1:],(f@c,V,normal,dg@c,c)

    def solve(self,params,z=None,verbose=False):
        z=np.r_[np.zeros(2*self.count),1.] if z is None else z.copy()
        z[self.ind]=params
        for i in range(18):
            f,J,out=self.data(z)
            e=la.norm(f)
            K=J[:,self.free]
            if verbose:print("iteration",i,e,la.svdvals(K)[-1])
            if e<5e-12:
                grad=-la.solve(K,J[:,self.ind])[-1]
                return z,grad,out,J
            dz=la.solve(K,f)
            for t in 2.**(-np.arange(10)):
                zz=z.copy()
                zz[self.free]-=t*dz
                guard=max(np.sum(abs(zz[:self.count])),np.sum(abs(zz[self.count:-1])))
                if guard<.18 and la.norm(self.data(zz)[0])<e*(1-.2*t):
                    z=zz
                    break
            else:raise ArithmeticError(('newton failure',params,e,la.norm(dz)))
        raise ArithmeticError(('iterations',params,e))

    def locate(self):
        params=np.zeros(2)
        z=None
        for i in range(10):
            z,v,out,J=self.solve(params,z,i==0)
            h=np.array([2.e-5,4.e-7])
            H=np.stack([(self.solve(params+t,z)[1]-self.solve(params-t,z)[1])/(2*t[k])
                        for k,t in enumerate(np.diag(h))],axis=1)
            step=la.solve(H,v)
            print("search",i,*params,z[-1],*v,*H.ravel(),*step)
            if la.norm(step/[1.e-6,2.e-8])<1:
                self.report(z,v,out,J)
                print("hessian",*la.eigh((H+H.T)/2)[0])
                return params,z,H
            params-=step/max(1,la.norm(step/[.02,.001]))
        raise ArithmeticError("no stationary point")

    def report(self,z,v,out,J):
        f,g,q,Q,c=out
        sm=la.svdvals(J[:,self.free])
        ratio=la.svdvals(np.c_[q.real,q.imag])
        print("check",*z[self.ind],z[-1],*v,max(abs(f)),max(abs(g)),
              min(abs(q)),min(abs(Q)),ratio[1]/ratio[0],sm[-1],sm[-1]/sm[0],
              la.svdvals(J[:,:-1])[-1],max(abs(z[:-1])),max(abs(c[:-2])))

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--r',type=float,nargs='+',default=[1.e4,1.e3,1.e5])
    parser.add_argument('--n',type=int,nargs='+',default=[11,13,15])
    args=parser.parse_args()
    a=sp.jn_zeros(1,1)[0]
    b,s,_=circle(a)
    print("base",a,b,s)
    for R in args.r:
        lat,c=profile(a,b,s,R,184)
        for n in args.n:
            print("chart",R,n)
            chart=Chart(R,a,b,s,lat,c,n,n+5,96,56,10)
            try:
                params,z,H=chart.locate()
                print("point",json.dumps(dict(R=R,n=n,z=z.tolist())))
            except (ArithmeticError,la.LinAlgError) as e:print("failed",str(e))

if __name__=="__main__":main()
