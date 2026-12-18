"""Exploratory dimensionless estimates for the phase projection rearrangement."""
from math import pi, sqrt, asin, sin
from scipy.integrate import quad
from scipy.optimize import brentq

def estimate(W, sig, eta, L, Rmax):
    I=pi*pi/9
    # y is outer volume coordinate W-s, r is a candidate bound on R at s
    def r(y):
        s=W-y
        return min(Rmax, 6*I*(W**(1/6)-s**(1/6)),3*I*L*(s**(-1/3)-W**(-1/3)))
    def p(y):
        u=r(y)
        return max(0,(eta-u*L)/(Rmax-u)) if u<Rmax else 0
    def ar(y):
        return r(y)-I*quad(lambda q:p(q)*(W-q)**(-4/3),0,min(y,0.7))[0]
    def e(x):
        return (2/3)**.5 * sin(pi*x**(1/3))/x**(1/3)
    def drop(z):
        m=z**2
        return 1-brentq(lambda x:e(x)*sqrt(1-(W-1)*m)-z,1e-6,1)
    print("params",W,sig,eta,L,Rmax)
    for t in [.01,.02,.03,.04,.05,.07,.10,.12,.15,.2,.25,.3]:
        q=brentq(lambda y:ar(y)-t/2,0,W*.99)
        lb=q+quad(lambda y: (2/pi)*asin(min(1,t/(2*ar(y)))),q,W,epsabs=.00001)[0]
        ub=drop(t/sqrt(1+sig))+drop(t/sqrt(1-sig))
        print("%6.3f  %.5f %.5f diff %.5f"%(t,lb,ub,lb-ub))
for args in [(2.012,.42,.26,1.27,1.82),(2.02,.50,.24,1.414,1.82),(2.012,.42,0,1.27,1.82),(2.015,.3,.28,1.24,1.6)]:
    estimate(*args)
