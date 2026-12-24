"""First-harmonic transmission, exact discrete doublets without reflection.
Numerical diagnostics only. See transfer_torus.py and run_remote.py.
"""
from transfer_torus import row, seed, matrices, np, la, opt, SimpleNamespace, guard
def report(z,p):
    diag,D,B,q=matrices(z,p)
    W=D@la.inv(la.cholesky(B.T@B))
    A=W.conj().T@W
    r=abs(A[0,1].imag)/np.sqrt(la.det(A.real))
    ell=z[1]
    j=np.array([-3,-2,1,2,3])
    c=abs(z[3::2]+1j*z[4::2])
    clearance=z[0]-np.exp(ell)*(z[2]+c@np.exp(-ell*abs(j)))
    return np.r_[r,guard(z,ell)[0],clearance,diag]

def run(R,a):
    p=SimpleNamespace(n=48,l=6,m=6,steps=84)
    def point(t):
        z=seed(t[0],t[1])
        z[[3,4,7,8,9,10]]=t[2:]
        return z
    best=-1.
    keep=None
    count=0
    def f(t):
        nonlocal best,keep,count
        count+=1
        if abs(t[0]-a)>1 or abs(t[1]-R)>3 or t[1]-t[0]<4.1:
            return 2.
        z=point(t)
        try:
            data=report(z,p)
        except (ValueError,ArithmeticError,la.LinAlgError):
            return 2.
        if not (data[1]>.18 and data[2]>.40 and data[3]>.1 and .23<z[1]<1.1):
            return 1.
        if data[0]>best:
            best=data[0]
            keep=z.copy()
            row("gain",count,*data[:4],*data[9:12],data[14])
        return -data[0]
    t=np.array([a,R,.02,.1,.04,.29,.01,.05])
    init=np.vstack([t,t+np.diag([.19,.35,.15,.15,.24,.19,.15,.21])])
    res=opt.minimize(f,t,method="Nelder-Mead",
                     options=dict(initial_simplex=init,maxfev=180,fatol=1.e-7))
    if keep is None:
        print("no trial",R,a,flush=True)
        return
    row("geometry",R,a,count,*keep)
    for l,n in [(6,48),(10,80),(14,120)]:
        p=SimpleNamespace(n=n,l=l,m=l,steps=n+56)
        z=keep.copy()
        try:
            data=report(z,p)
            row("check",l,n,z[1],*z[5:7],*data)
        except (ValueError,ArithmeticError,la.LinAlgError) as ex:
            print("recheck",R,a,str(ex),flush=True)

if __name__=="__main__":
    print("check l n ell cr ci score guard clearance sig err cond0 cond1 condO probe min max ratio radial axial purePressure pureProjected pureTrace")
    for R,a in [(11.,3.),(18.,5.5),(23.,8.)]:
        run(R,a)
