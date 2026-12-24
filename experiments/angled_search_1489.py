"""Probe the two-phase Gram residual. No interval or proof claims."""
from angled_jet_1489 import *

def min_h(res):
    e,d,H=res
    mat=H[:2,:2]+H[2:,2:]
    # Estimate the quartic-sign margin, normalized by a quadratic SPD norm.
    b=np.sqrt(np.trace(H[:2,:2])/np.trace(H[2:,2:]))
    G=H[:2,:2]
    mixed=H[:2,2:]+H[2:,:2]
    gram=np.array([G,mixed*b-2*G,H[2:,2:]*b*b-mixed*b+G])
    x=np.array([d[:2],d[2:]*b-d[:2]])
    f,g=gram[:,0,0],gram[:,1,1]
    h=gram[:,0,1]
    t,u=x.T
    co=np.convolve
    det=co(f,g)-co(h,h)
    R=co(co(t,t),g)+co(co(u,u),f)-2*co(co(t,u),h)-e*det
    pts=np.roots([4*R[4],3*R[3],2*R[2],R[1]])
    test=np.array([0.,1.]+[float(y.real) for y in pts if y.imag==0 and 0<y.real<1])
    val=np.polyval(R[::-1],test)
    j=val.argmin()
    return val[j]/max(det[0],np.polyval(det[::-1],1.)),test[j]

def optimize(a,g):
    amin=-1/np.tan(a)
    def fun(w,prt=False):
        par=(max(w[0],0.)+amin,w[1],w[2])
        el=profile(a,par)
        if el is None or w[0]<=0: return 1.e5
        res=residual(g,el)
        if prt: return (min_h(res),par,res[0])
        return -min_h(res)[0]
    ini=max(((-fun([x,0.,0.]),x) for x in np.geomspace(.10,11.,14)))[1]
    op=minimize(fun,(ini,.05,.01) if fun([ini,.05,.01])<1.e4 else (ini,.0,.0),method='Nelder-Mead',options={'maxiter':260,'xatol':1.e-4,'fatol':1.e-5})
    (score,h),par,e=fun(op.x,True)
    return score,h,*par,e

if __name__=='__main__':
    for a in (2.7,2.8,2.9,3.0):
        for side,zs in [(True,np.arange(.0,4.51,.25)),(False,[-4.9,4.9,-5.4,5.4])]:
            for z in zs:
                data=cyl(4.01 if side else 0.,z,side)
                print(a,'s' if side else 'f',z, *(round(y,5) for y in optimize(a,data)),flush=True)

