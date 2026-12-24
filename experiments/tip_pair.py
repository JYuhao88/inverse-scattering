"""Corrected two-point separation with independent radii with fixed inner torus.
Floating diagnostics only.  Launch on DevCloud via run_remote.py.
"""
from tip_torus import Plate, np, la, output, optimise
from scipy.optimize import brentq

def check(L,n,steps,m,root):
    obj=Plate(L,n,steps)
    t=np.cos(np.pi*np.arange(16*m+1)/(16*m))
    Q=obj.density(t)
    r=np.r_[np.linspace(.75,1.55,m),np.linspace(1.6,5.,2*m+1),np.linspace(5.05,9.,2*m)]
    x,N,_=obj.point(0.)
    A=obj.traces(x+r*N,t,Q)[0]
    field=A[:,0]
    ref=A/field[:,None]
    gap=(1-abs(ref[:,1:-1]))/(1-abs(t[None,1:-1]))
    output("even",L,n,steps,m,obj.cond,min(abs(field)),max(abs(field)),
           max(abs(ref[:,-1]-1)),gap.min(),r[np.unravel_index(np.argmin(gap),gap.shape)[0]])
    for h in [-.55,-1.,-1.5]:
        x,N,_=obj.point(h/L)
        V=obj.traces(x+r*N,t,Q)[0]
        diff=V[:,0]-V[:,-1]

        # Pair the second latitude trace, subtracting V(1) times the first normalized column,
        # with the first trace, normalized there. At -1 the combination is 1-w.
        # Use independent intervals of b on each ray.
        for lower,upper in [(1.6,5.),(.75,9.)]:
          take=(r>=lower)&(r<=upper)
          Z=V[take,:]
          d=diff[take]
          for w in [.02,.1,.3]:
            # Envelope on the first family via one reference and a disk per latitude.
            C=ref[take].mean(axis=0)
            disk=abs(ref[take]-C).max(axis=0)
            factor=1-w*Z[:,0]/d
            U=abs(factor[:,None]*C[None,:]+w*Z/d[:,None])+abs(factor[:,None])*disk[None,:]
            g=(1-U[:,1:])/(1-t[None,1:])
            output("pair",L,n,h,lower,upper,w,abs(d).min(),abs(d).max(),max(abs(factor)),
                   g.min(),t[1+np.unravel_index(np.argmin(g),g.shape)[1]])

for L in [3,6,12,20]:
    check(L,16*L+32,8*L+136,64,False)
    check(L,24*L+48,8*L+200,108,False)
