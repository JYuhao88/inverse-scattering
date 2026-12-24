"""Variable projection of four complex neck jets, on legal enclosing ring charts.
Finite dimensions and floating point only. Use the DevCloud launcher.
"""
from neck_jet import *
lat=np.r_[1.,np.linspace(-1.,.76,12)]
lo=np.array([5.35,1.18,2.35,-6.1,-3.4,-.45,-.66])
hi=np.array([6.28,2.25,3.7,-5.2,-2.65,-.1,.66])


def controls(p,r,n=48,m=34,check=False):
    V,e=jet(p[:5],r,n,m,check,lat)
    A=onwall(V,r,*p[5:])
    u,_,_,s=la.lstsq(A[:,1:],-A[:,0])
    return u,A,s,e


def work(r):
    def f(p):
        return controls(p,r)[0].copy().view(float)
    z=np.r_[seed,-.266,-.24]
    u0=f(z)
    sol=optimize.least_squares(f,z,bounds=(lo,hi),max_nfev=45,ftol=1e-10,xtol=1e-11,
                               diff_step=2.e-6)
    p=sol.x
    valid,Y=geometry(p[:5],r,*p[5:],n=240)
    assert valid
    u=controls(p,r)[0]
    print('minimum',r,'start',la.norm(u0),'end',la.norm(u),'TV',sum(abs(u)),
          'p',p.tolist(),'evaluations',sol.nfev,'optimality',sol.optimality,
          'singular',la.svdvals(sol.jac).tolist(),flush=True)
    for n,m in [(96,72),(144,100)]:
        u1,A,s,e=controls(p,r,n,m,True)
        x,z,_=response(p[:5],n,m,True,lat)
        F=(beams(Y,lat)[0]-normalized_layer(Y,x,m)[0]@z)/np.sqrt(Y.real[:,None])
        err=F@np.r_[1.,u1]
        w,_,_,sw=la.lstsq(F[:,1:],-F[:,0])
        print('audit',r,n,'smin',s[-1],'norm',la.norm(u1),'tv',sum(abs(u1)),
              'jet',la.norm(A@np.r_[1.,u]),'refit',la.norm(A@np.r_[1.,u1]),'pressure',e,
              'rms',la.norm(err)/np.sqrt(len(err)),'max',max(abs(err)),
              'wallOnlyFit',la.norm(F@np.r_[1.,w])/np.sqrt(len(err)),
              'wallSmin',sw[-1],flush=True)


if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    with ProcessPoolExecutor(4) as pool:
        list(pool.map(work,[.1,.25,.5,.8]))
