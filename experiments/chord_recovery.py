"""Continue 1441 pure illumination after the star bound, using
a squared chord test on each real boundary. Floating diagnostics only.
"""
import pure_recovery as pr
from pure_recovery import np,linalg,Path,json,argparse,report
from functools import lru_cache


@lru_cache(None)
def grid(d,n):
    m = np.r_[1,np.arange(1-d,0),np.arange(2,d+2)]
    E = np.exp((2j*np.pi/n)*np.arange(n)[:,None]*m)
    a = E[:,0]
    w = a[:,None]-a[None,:]
    np.fill_diagonal(w,1.)
    return m,E,1./w


def mod2(a):
    return a.real*a.real+a.imag*a.imag


def guard(z,n=448):
    m,E,W = grid(len(z)//4,n)
    c = np.r_[z[2],z[3::2]+1j*z[4::2]]
    d = np.pi/n
    lower = [z[2],z[1]-.28,1.35-z[1]]
    curves = []
    for t in (0,1):
        b = c*np.exp((t*m-2*np.maximum(m-1,0))*z[1])
        f = E@b
        S = (f[:,None]-f[None,:])*W
        np.fill_diagonal(S,(E@(m*b))*E[:,0].conj())
        # Exponents in either variable of the divided difference.
        j = abs(m)
        a = j*abs(b)
        first = (j-np.sign(m))/2
        second = (2*j*j-3*m+1)/6
        # squared modulus interpolation error over two angles.
        loss = 2*d*d*((a@first)**2+sum(a)*(a@second))
        lower.extend([min((f*E[:,0].conj()).real)-d*sum(abs(b*(m-1))),
                      8*(np.min(mod2(S))-loss),
                      z[0]+min(f.real)-d*sum(abs(b*m))])
        curves.append((f,sum(abs(b)),sum(abs(b*m)),sum(abs(b*m*m))))
    T = curves[0][1]+curves[1][1]
    err = d*d*sum(b*b+T*c for _,_,b,c in curves)
    lower.append(np.min(mod2(curves[0][0][:,None]-curves[1][0][None,:]))-err)
    return np.array(lower)


def direction(z,a,radius):
    r,M,N,_ = a
    U,S,V = linalg.svd(M,full_matrices=False)
    reg = 1.e-6
    while True:
        d = -V.T@((U.T@r)*S/(S*S+reg))
        if linalg.norm(d)<=radius:
            break
        reg *= 2.
    g = guard(z)
    if min(g) < .19:
        D = np.array([(guard(z+1.e-6*v)-guard(z-1.e-6*v))/2.e-6 for v in N.T]).T
        off = np.maximum(.60*(g-.064),.24*(g-.04))
        if min(off+D@d)<0:
            h = M.T@M+reg*np.eye(len(d))
            b = M.T@r
            fun = lambda v: (.5*(h@v)+b)@v
            jac = lambda v: h@v+b
            res = pr.minimize(fun,np.zeros_like(d),jac=jac,method='SLSQP',
                constraints=dict(type='ineq',fun=lambda v:off+D@v,jac=lambda v:D),
                options=dict(ftol=1.e-12,maxiter=100))
            if res.success:
                d = res.x
    return N@d


def refine(z,p,level):
    print("point",json.dumps(z.tolist()),flush=True)
    print("guards",original(z),guard(z),guard(z,640),flush=True)
    q = argparse.Namespace(n=2*p.n,m=p.m+6,l=p.l+4,steps=2*p.steps)
    try:
        report("finer",pr.evaluate(z,q,level))
        zz = pr.project(z,q)
        report("reproject",pr.evaluate(zz,q,level))
        print("shift",linalg.norm(zz-z),flush=True)
    except ArithmeticError as ex:
        print("failed refinement",ex,flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    for name,value in dict(n=68,m=12,l=11,steps=96,limit=16,index=-1).items():
        parser.add_argument("--"+name,type=int,default=value)
    parser.add_argument("--wall",action="store_true")
    original = pr.guard
    pr.guard = guard
    pr.direction = direction
    pr.refine = refine
    p = parser.parse_args()
    src, = (Path(__file__).parent/"devcloud/double-1440").glob("*0c68a4fc.txt")
    row = [x for x in src.read_text().splitlines() if x.startswith("point ")][p.index]
    z = np.array(json.loads(row[6:])[0])
    for n in (224,448,640):
        print("initial guard",n,guard(z,n),flush=True)
    pr.run(p)
