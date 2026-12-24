"""Weighted least squares at prescribed trace error; remote and exploratory."""
from band_cost import file,array
from scipy import linalg, optimize
import numpy as np
import json


def run(tag,z):
    print("case",tag,flush=True)
    p,B,Y=array(z,384,400)
    A=np.hstack([B,Y])
    # Form a left compression from the small table, then include p.
    X=linalg.svd(B,full_matrices=False)[0][:,:39]
    X=linalg.qr(np.column_stack([X,p]),mode='economic')[0]
    P,G=X.conj().T@p,X.conj().T@A
    print("projection",linalg.norm(p-X@P),np.max(linalg.norm(A-X@G,axis=0)))
    for eps in [.1,.01,.001]:
        best=0
        fee=np.inf
        weights=np.ones(A.shape[1])/A.shape[1]
        for i in range(141):
            root=np.sqrt(weights)
            U,s,H=linalg.svd(G*root,full_matrices=False)
            b=U.conj().T@P
            def err(t):
                mu=np.exp(t)
                return linalg.norm((mu/(s*s+mu))*b)-eps*.9997
            mu=np.exp(optimize.brentq(err,-100.,5.))
            h=b/(s*s+mu)
            # Never square a small singular value via a normal-equation matrix.
            c=root*(H.conj().T@(s*h))
            y=U@(mu*h)
            tv=np.sum(abs(c))
            error=linalg.norm(p-A@c)
            w=X@y
            w/=linalg.norm(w)
            ratio=np.max(abs(w.conj()@A))
            lower=(abs(np.vdot(w,p))-eps)/ratio
            best=max(best,lower)
            if error<=eps and tv<fee:
                fee=tv
                costerr=error
            if i%20==0 or best>.998*fee:
                print('estimate',eps,i,lower,tv,error,ratio,best,fee,flush=True)
            if best>.998*fee:
                break
            weights=abs(c)/tv+1.e-15
        print('result',eps,best,fee,costerr if fee<np.inf else None,flush=True)


if __name__=='__main__':
    for line in file.read_text().splitlines():
        if not (line.startswith('endpointfine 50b0 ') or line.startswith('doublepoint 50b0-seed 0.002 ')):
            continue
        tag,data=line.split('[',1)
        run(tag.strip(),np.array(json.loads('['+data)))
