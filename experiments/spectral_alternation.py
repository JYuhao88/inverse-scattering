"""Test the two-wall nodal budget on actual pure and latitude pressures.
Only exploratory data.  Neither the two angular grids nor the second spectral
position are certified.  Computation via experiments/run_remote.py.
"""
import json
import numpy as np
from pathlib import Path
from scipy import linalg as la, special
from spectral_chart import coords, star
from torus_pair import normalized_layer

BASE = Path(__file__).resolve().parent / "devcloud" / "fit-1408"


def endpoints():
    for name in ("71cbe2b7", "5d156996"):
        f, = BASE.glob("*-"+name+".txt")
        number = 0
        for line in f.read_text().splitlines():
            if line.startswith(("width ", "plane ")):
                width = int(line.split()[1])
            if line.startswith("end "):
                z = np.array(json.loads(line[4:])["z"])
                yield name+"-"+str(number), width, z
                number += 1


def projector(q):
    # l2 distance of every projected real column to at most two sign changes.
    # + on one cyclic interval, - elsewhere.  For a nonwrapping interval
    # the best gain over all minus is the maximum subarray sum of signed
    # squared entries.  The complementary case exchanges + and -.
    h = np.linspace(0, np.pi, 360, endpoint=False)
    x = (q[None,:]*np.exp(-1j*h[:,None])).real
    w = x*abs(x)
    s = np.pad(np.cumsum(w, axis=1),((0,0),(1,0)))
    hi = np.max(s-np.minimum.accumulate(s,axis=1),axis=1)
    lo = np.max(np.maximum.accumulate(s,axis=1)-s,axis=1)
    best = np.minimum(np.maximum(w,0.).sum(axis=1)-hi, np.maximum(-w,0.).sum(axis=1)-lo)
    changes = (np.signbit(x)!=np.signbit(np.roll(x,1,axis=1))).sum(axis=1)
    # Lower bound on l-infinity budget at sample points by monotone search.
    return np.maximum(best,0.), changes, x


def wall(x,y,n):
    S = normalized_layer(x,x,steps=n,diagonal_speed=abs(y))
    T = np.cos(np.linspace(np.arccos(.9),np.arccos(.2),513))
    t = np.r_[1., T]
    incident = (np.sqrt(x.real[:,None])*np.exp(1j*x.imag[:,None]*t)
                *special.j0(x.real[:,None]*np.sqrt(1.-t*t)))
    Q = la.solve(S, incident)/np.sqrt(abs(y[:,None])*n)
    q = Q[:,0]
    A = Q[:,1:]
    e,c,w = projector(q)
    ratios = abs(w)/np.max(abs(A),axis=1)[None,:]
    def feasible(v):
        # At least four cyclic sign changes on one wall forced?
        m = ratios>v
        plus = np.where(m,np.where(w>0,1,-1),0)
        # ignore blanks by forward indexing next forced sign per row
        ids = np.where(m,np.arange(x.size),-1)
        last = ids.max(axis=1)
        prior = np.maximum.accumulate(np.column_stack((np.full(len(w),-1),ids)),axis=1)[:,:-1]
        prior = np.where(prior<0,last[:,None],prior)
        changes = (m & (np.take_along_axis(plus,prior,axis=1)!=plus)).sum(axis=1)
        return changes.max()>=4
    a,b = 0.,float(ratios.max())
    for _ in range(32):
        m = .5*(a+b)
        if feasible(m):
            a = m
        else:
            b = m
    print("wall",np.linalg.cond(S),la.norm(q),c.min(),c.max(),
          np.sqrt(e.max())/la.norm(q),np.sqrt(e.max())/la.norm(A,axis=0).max(),a)
    return e,c,la.norm(q)**2,la.norm(A,axis=0)**2


if __name__=="__main__":
    for name,width,z in endpoints():
        for n in (96,192):
            print("case",name,width,n,*star(z,z[1],width))
            x,y,_,_ = coords(z,[0.,1.],n,width)
            e,c,r,a = wall(x[0],y[0],n)
            f,d,s,b = wall(x[1],y[1],n)
            print("joint",int((c+d).max()/2),np.sqrt((e+f).max()/(r+s)),
                  np.sqrt((e+f).max()/(a+b).max()),
                  np.sqrt((e[:,None]+f[None,:]).max()/(a+b).max()))
