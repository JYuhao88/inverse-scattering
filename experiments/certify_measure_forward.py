"""Computer-assisted continuation of the positive-angle bounds."""
from certify_measure_cells import *


def certify(u,v,a,d,depth):
    assert depth<27,(u,v,a,d)
    # One-dimensional second derivative bounds, applied successively.
    m=deriv(u,v,a,d)
    if m:
        dr=(m[0]*(v-u)**2/8).upper()
        da=(m[1]*K**2*(d-a)**2/8).upper()
        e=dr+da
        lam=Q(0)
        for lam in ([Q(0),Q(1),Q(4),Q(12),Q(32)] if depth>3 else [Q(0)]):
            er=dr+lam*m[2]**2*(v-u)**2/2
            ea=da+lam*m[3]**2*K**2*(d-a)**2/2
            if er+ea<arb("0.22"):
                tol=next(t for t in [5,10,20,40,80,160,320,550,1000]
                            if er+ea<arb(Q(t,2500)))
                if all(checked(j,i,tol,lam) for j in (u,v) for i in (a,d)):
                    counts['leaves']+=1
                    counts['depth']=max(counts['depth'],depth)
                    counts['gradient']+=int(lam!=0)
                    return 1
        by_r=er>ea
    else:
        by_r=(v-u)>6*(d-a)
    if by_r:
        mid=(u+v)/2
        return certify(u,mid,a,d,depth+1)+certify(mid,v,a,d,depth+1)
    mid=(a+d)/2
    return certify(u,v,a,mid,depth+1)+certify(u,v,mid,d,depth+1)



if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    start=perf_counter()
    for u,v,cap,t in [(Q(3),Q(10,3),Q(18,125),Q(9,10)),(Q(20,7),Q(3),Q(18,125),Q(9,10)),
                      (Q(11,4),Q(20,7),Q(231,1000),Q(3,4)),(Q(21,8),Q(11,4),Q(231,1000),Q(3,4)),
                      (Q(5,2),Q(21,8),Q(231,1000),Q(3,4))]:
        assert (K*arb(cap)).cos()<arb(t)
        counts.clear()
        certify(u,v,Q(0),cap,0)
        print("pass",u,v,cap,dict(counts),"s",round(perf_counter()-start,2),flush=True)
    print("PASS positive-angle residual caps")
