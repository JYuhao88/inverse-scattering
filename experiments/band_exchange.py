"""Finite-grid primal/dual test. No automatic bounds for the PDE or continuum.
For the true integral formula and scaling see band-1452.md.
"""
import numpy as np
import json
from scipy import linalg, optimize
from band_cost import file, array


def realcolumn(z):
    return np.concatenate((z.real,z.imag),axis=0)


def price(p,B,Y,eps):
    U,s,_=linalg.svd(B,full_matrices=False)
    target=eps*.995
    tail=linalg.norm(p-U@(U.conj().T@p))
    mask=np.sqrt(tail**2+np.cumsum(abs(U.conj().T@p)[::-1]**2)[::-1])<.04*eps
    k=np.flatnonzero(mask)[0]
    a=U[:,:k]
    weights=1/np.maximum(s[:k],1e-9)
    transform=a*weights
    R=transform.conj().T
    dualobs=np.hstack([R@B,R@Y])
    idx=list(np.tile(np.arange(B.shape[1]),4))
    phase=list(np.repeat(np.array([1.,1j,-1.,-1j]),B.shape[1]))
    m=np.max(weights)
    cost=np.r_[-realcolumn(R@p),target*m]
    normcuts=np.vstack([np.eye(2*k),-np.eye(2*k)])*np.tile(weights,2)/m
    for i in range(161):
        A=realcolumn(dualobs[:,idx]*np.asarray(phase)[None,:]).T
        aub=np.block([[A,np.zeros((len(idx),1))],
                      [normcuts,-np.ones((len(normcuts),1))]])
        bub=np.r_[np.ones(len(idx)),np.zeros(len(normcuts))]
        sol=optimize.linprog(cost,A_ub=aub,b_ub=bub,bounds=(None,None),
                             method='highs-ds',options={'dual_feasibility_tolerance':1.e-9,
                                                        'primal_feasibility_tolerance':1.e-9})
        if not sol.success:
            print('solver',sol.message,flush=True)
            break
        coef=sol.x[:k]+1j*sol.x[k:2*k]
        w=transform@coef
        cut=realcolumn(w.conj()@transform).copy()
        cut[k:]*=-1
        normcuts=np.vstack([normcuts,cut/(linalg.norm(w)*m)])
        dot=w.conj()@np.hstack([B,Y])
        z=np.max(abs(dot))
        lower=(abs(np.vdot(w,p))-eps*linalg.norm(w))/z
        vals=-sol.ineqlin.marginals[:len(idx)]*np.asarray(phase)
        used,cidx=np.unique(idx,return_inverse=True)
        c=np.zeros(len(used),dtype=complex)
        np.add.at(c,cidx,vals)
        active=abs(c)>1.e-12
        c=c[active]
        used=used[active]
        r=p-np.hstack([B,Y])[:,used]@c
        upper=np.sum(abs(c))
        err=linalg.norm(r)
        if i%10==0 or (lower>=upper*.994 and err<eps):
            print('trade',eps,k,i,len(c),lower,upper,err,z,
                  'rank-condition',s[0]/s[k-1],flush=True)
        if lower>=upper*.994 and err<eps:
            break
        for j in np.argsort(-abs(dot))[:15]:
            if abs(dot[j])<1.+1.e-7:
                break
            idx.append(j)
            phase.append(dot[j].conj()/abs(dot[j]))
    if sol.success:
        print('atoms',eps,json.dumps([[int(t),float(v.real),float(v.imag)]
                                     for t,v in zip(used,c)]),flush=True)
        return used,c


if __name__=='__main__':
    for line in file.read_text().splitlines():
        if not (line.startswith('endpointfine 50b0 ') or line.startswith('doublepoint 50b0-seed 0.002 ')):
            continue
        tag,data=line.split('[',1)
        print('case',tag.strip(),flush=True)
        z=np.array(json.loads('['+data))
        coarse=array(z,192,312)
        fine=array(z,384,400)
        p,B,Y=fine
        for eps in [.1,.01,.001]:
            stats=price(*coarse,eps)
            if stats is not None:
                ids,c=stats
                print('transfer',eps,np.sum(abs(c)),linalg.norm(p-np.hstack([B,Y])[:,ids]@c),flush=True)
