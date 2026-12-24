"""Contact with an axial bounding cylinder. Numerical searches only."""
from angled_jet_1489 import *

def weight(rho,height,w):
    r=np.hypot(rho,height)
    z=height/r
    x=rho/r
    g=cyl(rho,height,True)
    # U_nn + (1-w) U_TT + (1/rho + h) U_n, h >=0
    tr=geo(r,z,z,x,0.)
    return mix(g,tr,w)

def mix(g,tr,w):
    out=[]
    for a,b in zip(g,tr):
        c=a.copy()
        sl=slice(4,6) if a.shape[0]==8 else 2
        c[sl]+=(1-w)*b[sl]
        out.append(c)
    return tuple(out)

def scan(a,rho):
    amin=-1/np.tan(a)
    grid=np.geomspace(.12,7.,10)
    ells=[profile(a,(amin+y,0,0)) for y in grid]
    for t in np.arange(-4,4.1,.25):
        scores=[]
        for w in (0.,.3,1.,1.8,3.,5.,10.,100.):
            g=weight(rho,t,w)
            opt=max((*scalar(residual(g,ell)),amin+y,w) for y,ell in zip(grid,ells))
            scores.append(opt)
        print(a,rho,t,*(round(y,4) for y in max(scores)),round(scores[2][0],3),flush=True)

if __name__=='__main__':
    for a in (2.6,2.7,2.8,2.9):
        scan(a,4.)
    for a in (2.6,2.7,2.8):
        for height in (-5.,-5.3,5.2,5.5,5.8,6.):
            print("end",a,height,*(round(y,4) for y in tests(a,[(t,cyl(t,height,False)) for t in np.linspace(0,6.,51)])),flush=True)

