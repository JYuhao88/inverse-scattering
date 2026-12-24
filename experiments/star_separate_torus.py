"""Continue the physical annulus after conservative derivative guard.
Floating arithmetic. Minor singular values require cross-resolution checks.
"""
import arc_separate_torus as arc
import numpy as np
from scipy import linalg as la
from types import SimpleNamespace
from spectral_torus import eblock

j=np.array([-3,-2,1,2,3])
N=4096
theta=np.arange(N)*2*np.pi/N
E=np.exp(1j*theta[:,None]*j)
old=arc.margins

def margins(z):
    bound=10.
    for t in [0.,1.]:
        v=(z[3::2]+1j*z[4::2])*np.exp(z[1]*(t*j-2*np.maximum(j,0)))
        a=z[2]
        H=a+E@v
        G=a+E@((j+1)*v)
        c=abs(v)
        lip=(abs(j*(1+j))@c)*(a+c.sum())+(a+abs(j+1)@c)*(abs(j)@c)
        bound=min(bound,a-c.sum(),(((G*H.conj()).real.min()-np.pi/N*lip)/(a+c.sum())))
    return np.r_[bound,old(z)[1:]]

arc.margins=margins
for k in (8,12,16):
    R=11.
    par=SimpleNamespace(l=k,m=k,n=12*k)
    x=np.array([6.763303892,1.59378585,-.2536649063,-.4713827828])
    t=np.array([0.,1.,0.,0.])
    x,t,sig,part,num=arc.correct(x,t,R,par)
    s=0.
    h=.055
    for i in range(60):
        z=arc.coordinates(x,R)[0]
        arc.row("guard",k,i,old(z)[0],*margins(z))
        arc.check(z,par,i,s,t,sig,part,num)
        while h>3.e-4:
            try:
                trial=arc.correct(x+h*t,t,R,par)
            except (ArithmeticError,ValueError,la.LinAlgError):
                trial=None
            if trial is not None and trial[1]@t>.90 and la.norm(trial[0]-x)<1.2*h:
                break
            h*=.5
        else:
            arc.row("stop",k,i,*x,*margins(z),sig,part)
            break
        s+=la.norm(trial[0]-x)
        x,t,sig,part,num=trial
        h=min(h*1.3,.055)
