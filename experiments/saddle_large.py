"""Phase-separated large-axis experiment. Numerical only."""
import numpy as np
from scipy import linalg as la
import saddle_phase as ph
from saddle_phase import st
def scaled(n,z):
    assert np.min(z)>1.e10
    return np.sqrt(2/(np.pi*z))*np.exp(-.25j*np.pi*(2*n+1))*(1+1j*(4*n*n-1)/(8*z))
ph.sp.hankel1e=scaled

def direct(obj,z,lat,c,out):
    # Original source weights, no angular projection or radial Taylor data.
    h=(2*np.pi/(2*len(obj.h)))*(np.arange(2*len(obj.h))+.31)
    X=st.star(obj.n,h)
    density=obj.W@(obj.N@out[-1][:-2])
    vals=[]
    for i,r in enumerate([obj.a,obj.b]):
        r=r+X@z[i*obj.count:(i+1)*obj.count]
        inc,_=ph.robust(h,r[:,None],obj.R,np.r_[1.,lat])
        src,_=ph.phase_rings(r[:,None],h,obj.R,obj.sources,84)
        vals.extend([np.min(r),np.max(r),np.max(np.abs(inc@np.r_[1.,z[-1]*c]+src@density))])
    return vals

def run(R,n):
    obj,p,z,H,lat,c=ph.trial(R,n,104)
    print("direct",*direct(obj,z,lat,c,obj.data(z)[2]))
    for scale in [1.,-1.]:
        for t in [.25,.50,.75,1.]:
            q=p+t*np.array([2.e-4,scale*6.e-6])
            try:
                zz,v,out,J=obj.solve(q,z)
                print("along",scale,t,zz[-1]-z[-1],*v,*direct(obj,zz,lat,c,out))
            except (ArithmeticError,la.LinAlgError) as exc:
                print('path failed',exc);break

for j in (56,64,72,82):
    for n in (15,17,19):
        try:
            run(2.**j,n)
        except (ArithmeticError,la.LinAlgError,ValueError) as e:print("failed",str(e))
