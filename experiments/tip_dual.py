"""Finite-dimensional lower tests and continuation with fixed inner torus.
Floating diagnostics only.  Launch on DevCloud via run_remote.py.
"""
from tip_torus import Plate, np, la, output, optimise
from scipy.optimize import brentq

def check(L,n,steps,m,root):
    obj=Plate(L,n,steps)
    t=np.cos(np.pi*np.arange(16*m+1)/(16*m))
    Q=obj.density(t)
    r=np.linspace(1.6,5.,2*m+1)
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
        delta=(V-V[:,0,None])/diff[:,None]
        # Pair the second latitude trace, shifted to vanish at +1,
        # with the first trace, normalized there. At -1 the shift is -1.
        # Use independent intervals of b on each ray.
        for w in [.02,.1,.3]:
            # Envelope on the first family via one reference and a disk per latitude.
            C=ref.mean(axis=0)
            disk=abs(ref-C).max(axis=0)
            U=abs(C[None,:]+w*delta)+disk[None,:]
            g=(1-U[:,1:])/(1-t[None,1:])
            output("odd",L,n,h,w,abs(diff).min(),abs(diff).max(),
                   g.min(),t[1+np.unravel_index(np.argmin(g),g.shape)[1]])
    if not root:return
    s=2*np.pi*np.arange(n)/n
    x,N,dN=obj.point(s)
    t=np.r_[1.,-.025+.975*np.cos(np.pi*np.arange(m+1)/m)]
    Q=obj.density(t)
    def loss(b,detail=False):
        Y=x+b*N
        V,D,W=obj.traces(Y,t if detail else t[:1],Q if detail else Q[:,:1])
        v=V[:,0]
        p=D[:,0]*N.real+W[:,0]*N.imag
        Z=Y.real*(L+b*dN)
        Zp=N.real*(L+b*dN)+Y.real*dN
        M=sum(Z*abs(v)**2)/sum(Z)
        prime=sum(2*Z*(v.conj()*p).real+Zp*(abs(v)**2-M))/sum(Z)
        output("root",L,n,b,M**.5,prime,max(abs(v)))
        if detail:
            A=np.sqrt(Z[:,None]/Z.mean())*V
            for B in [.25,.5,1.,2.]:
                z,e=optimise(A,B)
                output("profile",L,n,b,B,*e,max(abs(V@z)))
        return prime
    a,b=np.pi-.10,np.pi+.40
    if loss(a)*loss(b)<0.:
        z=brentq(loss,a,b,xtol=1.e-7)
        loss(z,True)
    else:
        output("no_bracket",L,n)

for L in [3,6,12,20]:
    check(L,24*L+48,8*L+200,108,False)
    if L<=12:
        check(L,16*L+32,8*L+136,64,True)
