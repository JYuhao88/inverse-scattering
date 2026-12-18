"""Exploration of dimensionless inequalities, with no certification role."""
import math as m
import scipy.integrate as it
from scipy.optimize import brentq
p=m.pi
I=p*p/9
for W in [2.02,2.025,2.03]:
    s=.9
    g=(1/s-s)/4
    b=.5*m.cos(p/(4*s))**2
    def gamma(W):
        T=3.25*(W/2.008)**(2/3)
        return m.log(4.685*m.exp(T-3.25)-2)/T
    eps=(W-2)/2
    def minx(eta,w):
        def B(x): return eta*g*x**(2/3)/(1-x**(2/3))
        return brentq(lambda x:(B(x-eps)+B(x+eps))/2-w,0.4,1-eps-0.0001)
    def f(eta): return minx(eta,b)+(.225-b)/(.25-b)*(minx(eta,.25)-minx(eta,b))-.45*W
    eta=brentq(f,.1,.45)
    d=1-eta/gamma(W)
    z=m.sqrt(2.5*d)
    # E sigma^2 from Fourier cos|cos|; residual coefficient trace
    var=min(2*d, (8/(3*p))**2*d+1.5-2*(8/(3*p))**2)
    A=1+var*((1/m.sqrt(1-z)+1/m.sqrt(1+z))/2-1)/z**2
    L=p/2*(m.sqrt(6*W/2)/p+m.sqrt((1-6/p**2)*(W-1)*(W-2)/9))
    print("W,gamma,eta,delta,sig,var,A,L",W,gamma(W),eta,d,z,var,A,L)
    def u(y):return 3*I*L*((2-y)**(-1/3)-2**(-1/3))
    def drop(y):return max(0,(eta-L*u(y))/1.82)
    def up(y):return u(y)-I*it.quad(lambda j:drop(j)*(2-j)**(-4/3),0,y)[0]
    for t in [.035,.04,.05,.06,.07]:
        y0=brentq(lambda y:up(y)-t/2,0,1)
        def bound(r):
            a=2-r
            return (t/p)*r**1.5+y0+it.quad(lambda y:(2/p)*m.asin(min(1,t/2/up(y))),y0,a,epsabs=.00001)[0]
        maxz=t/m.sqrt(1-z)
        needed=W-2+2*t*A/(p*m.sqrt(2/3)/3)/m.sqrt(1-(W-1)*maxz**2)
        print("t",t,"y0",y0,"upper",needed,"lower",*(round(bound(r),6) for r in [.8,1,1.2,1.4]))

