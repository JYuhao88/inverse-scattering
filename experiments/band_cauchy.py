"""One incident, two outer Cauchy traces, one shared chamber vector.
Run on orbenchtest via run_remote.py. Numerical comparisons only."""
from band_triple import chamber, grids, file
from joint_torus import response, beams
from spectral_torus import coordinates
from cross_impedance import pair
from scipy import linalg, optimize, signal
from pathlib import Path
import numpy as np
import json


def table(z, n, steps, spectral):
    G, vals, gap=spectral
    G=signal.resample(G,n,axis=0)
    Z=z.copy()
    Z[1]=0.
    t=np.r_[1., .5+.35*np.cos(np.pi*np.arange(161)/160)]
    out=response(Z,z[1],t,n,steps)
    (_,y),(_,a),(_,dy),(_,da)=coordinates(z,[0.,1.],n)
    S,J,q,_,cS,cJ,defect=pair(y,a,dy,da,steps)
    b,br,bz=beams(y,t)
    def col(d): return d[:,None]
    Q=linalg.solve(J,col(a.real)*br+col(a.imag)*bz-1j*col(abs(a))*b)
    assert linalg.norm(Q[:,0]-q)<1.e-8*linalg.norm(q)
    P=out['gr']*col(a.real)+out['gz']*col(a.imag)
    V=out['V']*col(np.sqrt(abs(a)))
    V=V/linalg.norm(V[:,0])
    normal=linalg.norm(q)
    Q,P,G=Q/normal,P/normal,G/normal
    target=G@(linalg.pinv(G)@Q[:,0])
    raw=np.vstack((V,P,Q))
    mean=.5*(P+Q)
    inv=linalg.pinv(G)
    coeff=inv@mean
    M=G@coeff
    free=np.vstack((V,P-M,Q-M))
    fixed=raw.copy()
    fixed[n:2*n,0]-=target
    fixed[2*n:,0]-=target
    print('grid', n, linalg.norm(vals),gap,cS,cJ,defect,linalg.norm(Q[:,0]-target),
          linalg.norm(free[:,0]),linalg.norm(target),linalg.norm(S@(Q*normal)-b)/linalg.norm(b))
    return dict(trace=V,free=free,fixed=fixed), (V,P,Q,G,coeff,target)


def minimize(A,eps):
    p=A[:,0]
    U,s,V=linalg.svd(A[:,1:],full_matrices=False)
    h=U.conj().T@p
    a=linalg.norm(p-U@h)
    def excess(u):
        mu=np.exp(u)
        return np.hypot(a,linalg.norm(h*(mu/(mu+s*s))))-eps
    if excess(-67.)>=0:
        print('truncated-limit',excess(-67.)+eps)
        return None
    mu=np.exp(optimize.brentq(excess,-67.,8.))
    w=V.conj().T@(h*s/(s*s+mu))
    return np.r_[1.,-w],s[0]/np.sqrt(mu)


def report(label,key,eps,fit,mat,Z):
    if fit is None: return
    w,cond=fit
    V,P,Q,G,C,target=Z
    c=C@w
    x=G@c
    sig=linalg.svdvals(np.c_[c.real,c.imag])
    norm=linalg.norm
    print('test', label, key, eps, *map(float,[norm(w[1:]),sum(abs(w[1:])),
        norm(V@w),norm(P@w-x),norm(Q@w-x),norm(P@w-Q@w),norm(x),norm(x-target),
        norm(Q@w-Q[:,0]),sig[-1]/sig[0],norm(mat[key]@w),cond]))


def run(label,z):
    p=grids(9)[1]
    p.base=9
    E,_,_,G,_,gap=chamber(z,p)
    print('case',label)
    old={}
    for n,steps in [(192,312),(384,400)]:
        tables,Z=table(z,n,steps,(G,E,gap))
        for (key,eps),coeff in old.items():
            report('replay',key,eps,coeff,tables,Z)
        for key,mat in tables.items():
            for eps in (.01,.001):
                f=minimize(mat,eps)
                old[key,eps]=f
                report(n,key,eps,f,tables,Z)


if __name__=='__main__':
    print('test mesh choice eps l2 TV trace inner outer jump amplitude target_gap difference_from_pure ratio norm scale')
    for path,token,tag in [(file,'endpointfine 50b0 ','initial'),
              (Path('experiments/devcloud/move-1453/20261222T223257Z-cf609cd1.txt'),'end ','last')]:
        body,=[line[len(token):] for line in path.read_text().splitlines() if line.startswith(token)]
        run(tag,np.array(json.loads(body)))
    print('done')
