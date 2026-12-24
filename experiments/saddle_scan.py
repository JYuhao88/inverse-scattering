"""Numerical diagonal branch over varied radii. Not rigorous."""
import numpy as np
from scipy import special, optimize
def circle(a):
    f=lambda x: (special.hankel1(1,x)/special.hankel1(1,a)).imag
    b=optimize.brentq(f,a+.1,a+4.)
    n=np.arange(0,56,2)
    T=special.hankel1(n,b)/special.hankel1(n,a)
    def row(s):
        al=(1-s*s)/(1+s*s)
        ga=2*s/(1+s*s)
        w=T.imag[1:]+T.imag[:-1]-1j*al*np.diff(T.real)
        r=np.ones(len(w),complex)
        for k in range(len(w)-1,0,-1):
            r[k]=-ga*T[k].imag/w[k]
            w[k-1]+=ga*T[k].imag*r[k]
        c=ga*T[0].imag
        u0=complex(w[0].imag/(w[0].real+c),1.)
        v=np.cumprod(r)*u0
        p=special.jv(n,b)-T*special.jv(n,a)
        g=(p[1:]+s*p[:-1]-p[:-1].conj()-s*p[1:].conj())/(1j*(1+s*s))
        z=np.dot(np.cumprod(r),g)
        return abs(w[0])**2-c*c,v,w[0].conjugate()*z-c*np.conj(z)
    s=optimize.brentq(lambda s: row(s)[0],0,1-1.e-9)
    return b,s,row(s)
if __name__=="__main__":
    for a in [.1,.2,.4,.6,.8,1.,1.5,2.,2.3,2.5,2.8,3.,3.4,3.83170597,4.,4.5,5.,6.,7.,8.,9.,10.,11.,12.,15.,20.]:
        try:
            b,s,(f,v,h)=circle(a)
            print('branch %.9g %.9g %.12g %.5g %.5g %.5g %.5g %.5g'%(a,b,s,f,h.real,h.imag,np.linalg.norm(v),abs(v[7])))
        except ValueError as exc:print('no root',a,exc)
