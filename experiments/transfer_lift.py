"""Check the loss of a third spectral control via larger meridian spaces.
Numerical diagnostics only, use run_remote.py.
"""
from transfer_torus import np, la, SimpleNamespace, row, eblock, coordinates, guard
from spectral_torus import order
from pathlib import Path

def inflate(z,d):
    n=order(z)
    return np.r_[z[:3],np.zeros(2*(d-n)),z[3:],np.zeros(2*(d-n))]

def report(z,p,key):
    f,T,G,_,F,eig,X=eblock(z,p,True)
    d=order(z)
    j=np.r_[np.arange(-d,-1),np.arange(1,d+1)]
    radii=np.r_[0.,.02,.25,np.repeat(np.exp(z[1]*np.maximum(0,j))/(abs(j)+1),2)]
    scale=T*radii
    def sv(m):
        pick=np.r_[[True]*3,np.repeat(abs(j)<=m,2)]
        return la.svdvals(scale[:,pick])[-1]
    x,y,_,_=coordinates(z,[0.,1.],p.n)
    def norm(g):
        return g/la.norm(g)
    def products(G):
        a,b=G.T
        return np.array([a*a,b*b,np.sqrt(2)*a*b])
    P=np.hstack([products(F/abs(y[0])[:,None]),products(G/abs(y[1])[:,None])])
    svs=la.svdvals(P)
    row(key,p.l,la.norm(f),eig[0],eig[3],*map(sv,[2,3,4,6,9,12]),svs[-1]/svs[0],guard(z,z[1])[0],x.real.min())
    return f,T,radii

f,=(Path(__file__).parent/"devcloud"/"transfer-1428").glob("*-379400be.txt")
s,=[s for s in f.read_text().splitlines() if s.startswith("z 10 22.")]
base=inflate(np.array(s.split()[2:],float),12)
print("tag l error lambda1 lambda4 sig2 sig3 sig4 sig6 sig9 sig12 pressure_ratio sufficient wall_min")
for l in [10,12,13,15,17]:
    p=SimpleNamespace(l=l,m=l,n=8*l+32)
    report(base,p,"fixed")
for m in [3,6,12]:
    z=base.copy()
    for l in [11,13,15,17]:
        p=SimpleNamespace(l=l,m=l,n=8*l+32)
        for i in range(16):
            f,T,r=report(z,p,"try%d"%m)
            if la.norm(f)<1.e-9:
                row("z",l,*z)
                break
            j=np.r_[np.arange(-12,-1),np.arange(1,13)]
            r[3:]*=np.repeat(abs(j)<=m,2)
            u=la.lstsq(T*r,f)[0]
            step=min(1.,.5/la.norm(u))
            x=z-step*r*u
            if guard(x,x[1])[0]<.04 or la.norm(u)>4.:
                row("rejected",m,l,la.norm(u),guard(x,x[1])[0])
                break
            z=x
        if la.norm(f)>=1.e-9:
            row("stop",m,l)
            break
