"""Pilot only. Two real sheets, spherical energy of averaged traces. DevCloud."""
from angled_jet_1489 import *

def sheets(a,alpha):
    j,y=spherical_jn(n,a),spherical_yn(n,a)
    d=spherical_jn(n,a,True)/j
    h=j+1j*y
    if alpha<=y[0]/j[0]: return None
    delta=a*a*(d-d[0])/2
    p=alpha-y/j-delta*abs(h)**2
    if min(p)<=0: return None
    cen=((-1j-alpha+2*delta*j*np.conj(h))/(2*p)) * (1j**n)
    E=(1+alpha**2)*np.sum(m/p)/4
    return np.eye(2)[None,:,:]/p[:,None,None],cen,E

def contact(rho,z,side):
    if not side: return cyl(rho,z,False)
    r=np.hypot(rho,z)
    g=geo(r,z/r,z/r,rho/r,0.)
    fy=cyl(rho,z,True)
    out=[]
    for x,y in zip(g,fy):
        w=y.copy()
        sl=slice(4,6) if x.shape[0]==8 else 2
        nv=slice(6,8) if x.shape[0]==8 else 3
        w[sl]=-x[sl]
        w[nv]=y[nv]
        out.append(w)
    return tuple(out)

def score(tag,a,pts):
    yy=-1/np.tan(a)
    grid=np.linspace(max(.1,yy+.1),max(4.,yy+3.0),24)
    gs=[(x,contact(r,z,tag=='side')) for x,r,z in pts]
    out=[]
    for alpha in grid:
        ell=sheets(a,alpha)
        if ell is None: continue
        val,x,h=min((sc,x,h) for x,g in gs for sc,h in [scalar(residual(g,ell))])
        out.append((val,alpha,x,h))
    print(tag,a,*(round(float(v),5) for v in max(out)),flush=True)
if __name__=='__main__':
    for a in [2.0,2.1,2.2,2.3,2.35,2.4,2.45,2.5,2.55,2.6]:
        score('side',a,[(z,4.,z) for z in np.arange(-5.,7.,.12)])
        for tag,ht in [('up',-5.1),('down',5.6)]:
            score(tag,a,[(r,r,ht) for r in np.arange(0.,5.,.12)])
