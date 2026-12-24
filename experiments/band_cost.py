"""Auxiliary band versus the full outer trace, at finite 1450 geometries.
Exploratory only. Dispatch with experiments/run_remote.py.
"""
from pathlib import Path
import json
import numpy as np
from scipy import linalg, special
from spectral_torus import coordinates
from torus_pair import normalized_layer

file = Path('experiments/devcloud/triple-1450/20261222T210355Z-72c4bfb6.txt')


def array(z, n, steps):
    # Log radial parameter normalized to [0,1] for the two physical walls.
    (x, y), (sx, sy), _, _ = coordinates(z, [0., 1.], n)
    S = normalized_layer(x, x, steps, abs(sx))
    T = normalized_layer(y, x, steps)[0]
    lu = linalg.lu_factor(S)
    def inc(x, t):
        return (np.sqrt(x.real[:,None]) * np.exp(1j*np.outer(x.imag,t))
                * special.j0(np.outer(x.real,np.sqrt(1-t*t))))
    def trace(t):
        b = inc(x,t)
        q = linalg.lu_solve(lu,b)
        return (inc(y,t)-T@q)*np.sqrt(abs(sy[:,None])/n)
    fit = .5+.35*np.cos(np.pi*np.arange(161)/160)
    B = trace(np.r_[1.,fit])
    p = B[:,0]
    ref = linalg.norm(p)
    print('wall',n,'cond',np.linalg.cond(S),'rms',ref/np.sqrt(np.mean(abs(sy)*y.real)),flush=True)
    return p/ref,B[:,1:]/ref,trace(np.linspace(.15,.85,2561))/ref


def trial(tag,z):
    print('case',tag,flush=True)
    results=[]
    for n,steps in [(96,208),(192,312),(384,400)]:
        p,B,Y=array(z,n,steps)
        if results:
            old,op,ob=results[-1]
            print('change',n,linalg.norm(np.sqrt(2)*p[::2]-op),
                  np.max(linalg.norm(np.sqrt(2)*B[::2]-ob,axis=0)),flush=True)
        results.append((n,p,B))
        U,s,V=linalg.svd(B,full_matrices=False)
        print('svals',n,*['%.5g'%v for v in s[:35]])
        print('fit n rank tailSV TV trainResidual denseCorrelation TVfor0.1 kappa')
        for k in [2,5,8,10,12,14,16,18,20,22,24,26,28,30,32,34]:
            if s[k-1]/s[0]<1.e-11:
                break
            c=-V[:k].conj().T@((U[:,:k].conj().T@p)/s[:k])
            r=p+B@c
            w=r/linalg.norm(r)
            corr=np.max(np.abs(w.conj()@Y))
            lb=max(0.,abs(np.vdot(w,p))-.1)/corr
            print('fit',n,k,*['%.9g'%v for v in [s[k],np.sum(abs(c)),linalg.norm(r),corr,lb,s[0]/s[k-1]]])
            if n==192 and k in [10,16,22,28,34]:
                store[k]=c
        if n==384:
            for k,c in store.items():
                print('replay',n,k,linalg.norm(p+B@c),np.sum(abs(c)),flush=True)


if __name__=='__main__':
    for line in file.read_text().splitlines():
        if not (line.startswith('endpointfine 50b0 ') or line.startswith('doublepoint 50b0-seed 0.002 ')):
            continue
        tag,data=line.split('[',1)
        store={}
        trial(tag.strip(),np.array(json.loads('['+data)))
