"""Remote experiment in the completed auxiliary space.
Full sampled chamber pressure with a diagonal penalty, floating only.
"""
import gram_shell as gs
from gram_shell import np, linalg, special, argparse, sqrt, spectrum, vector, two, json
import pure_recovery as geom
import chord_recovery as chord
from spectral_torus import coordinates


def modes(x,par):
    # v_j=i^j sqrt(2j+1) j_j(|x|) P_j(z/|x|); multiplied by D_j^sigma.
    # Multiplying also by sqrt(rho) gives the half-density convention.
    i = np.arange(par.degree+1)
    r = np.abs(x)[:,None]
    a = x.real[:,None]
    t = x.imag[:,None]/r
    y = special.eval_legendre(i,t)
    z = i*(special.eval_legendre(np.maximum(0,i-1),t)-t*y)/(1.-t**2)
    f = special.spherical_jn(i,r)
    fp = special.spherical_jn(i,r,derivative=True)
    mult = np.sqrt(a)*np.sqrt(2*i+1)*(1j)**(i%4)/weights(par)
    B = mult*(f*y)
    Br = B/(2*a)+mult*(a/r)*(fp*y-f*z*t/r)
    Bz = mult*(fp*y*t+f*z*(1-t*t)/r)
    p = np.sqrt(a)*np.exp(1j*x.imag[:,None])
    return (np.hstack((p,B)),np.hstack((p/(2*a),Br)),np.hstack((1j*p,Bz)))


def weights(par):
    return np.exp(-par.sigma*np.cumsum(np.log(2*np.arange(par.degree+1)+1.)))


def measure(z,p,alpha,carry=None):
    e,T,X,G,dG,sep = spectrum(z,p,True)
    cells = [y[0] for y in coordinates(z,[1.],p.n)]
    I = np.eye(p.degree+1)
    den = 20*sqrt(p.n)
    def pressure(h):
        return gs.layer(*cells,p.steps,p,I,h)
    _,_,H,q0,cond = pressure(np.zeros(p.degree+1))
    if cond>1.e5:
        raise ArithmeticError("layer")
    B = linalg.pinv(G)
    C = (H-G@(B@H))/den
    w = (q0-G@(B@q0))/den
    U,s,V = linalg.svd(C,full_matrices=False)
    if carry is None:
        h = -V.conj().T@((U.conj().T@w)*s/(s*s+alpha*alpha))
    else:
        h = carry
    q,dq,_,_,_ = pressure(h)
    c = B@q
    r = (G@c-q)/den
    # Projection onto the orthogonal complement of [G,-H;0,alpha I].
    # For the reduced objective this gives the exact first derivative,
    # the Gauss-Newton matrix is only an approximation.
    L = (np.einsum('ijk,j->ik',dG,c)-dq)/den
    L -= G@(B@L)
    dh = V.conj().T@((U.conj().T@L)*(s/(s*s+alpha*alpha))[:,None])
    D = np.vstack((L-C@dh,alpha*dh))
    err = np.r_[r,alpha*h]
    sc = geom.scales(z)
    N = sc[:,None]*linalg.null_space(T*sc)
    J = vector(D)@N
    R = vector(err)
    ratio = linalg.svdvals(two(c))
    pure = linalg.norm(q0-G@(B@q0))/linalg.norm(q0)
    plane = np.sqrt(2*np.arange(p.degree+1)+1)*weights(p)
    res = linalg.norm(C.conj().T@(C@h+w)+alpha**2*h)
    vals = [linalg.norm(R),linalg.norm(r),linalg.norm(h),linalg.norm(h+plane)/linalg.norm(plane),
            linalg.norm(c),ratio[1]/ratio[0],pure,linalg.norm(h/weights(p)),
            linalg.norm(e),sep,min(chord.guard(z)),cond,linalg.norm(J.T@R),
            linalg.svdvals(T*sc)[-1],linalg.svdvals(J)[-1],res,z[0],z[1]]
    return R,J,N,vals,h


def finer(z,a,p,alpha):
    q = argparse.Namespace(**vars(p))
    q.n *= 2
    q.steps *= 2
    q.m += 6
    q.l += 4
    q.degree += 25
    print("point",json.dumps([z.tolist(),vector(a[-1]).tolist()]),flush=True)
    geom.report("fixed",measure(z,q,alpha,np.pad(a[-1],(0,25))))
    try:
        y = geom.project(z,q)
        geom.report("refit",measure(y,q,alpha))
    except ArithmeticError as err:
        print("failed fine",err)


def run(p):
    gs.beams = modes
    geom.guard = chord.guard
    z = np.zeros(4*p.order+1)
    z[:3] = [p.R,.72,3.]
    z = geom.project(z,p)
    print(vars(p))
    print("obj pressure hnorm totalratio camp phase pure physicalL2 spectral gap chord condS grad sigT sigJ normal R ell")
    for k,alpha in enumerate((.004,.0004,4.e-5,4.e-6)):
        a = measure(z,p,alpha)
        geom.report("begin%.1e"%alpha,a)
        d = np.random.default_rng(1442).normal(size=a[1].shape[1])
        d /= linalg.norm(d)
        h = 1.e-5
        def phi(x):
            return .5*linalg.norm(measure(x,p,alpha)[0])**2
        fd = (phi(z+h*(a[2]@d))-phi(z-h*(a[2]@d)))/(2*h)
        analytic = a[0]@(a[1]@d)
        print("gradient",fd,analytic,abs(fd-analytic)/max(1.e-15,abs(analytic)),flush=True)
        radius = .30
        for j in range(p.limit):
            while radius>2.e-5:
                scale = max(linalg.norm(a[0]),1.e-6)
                dz = chord.direction(z,(a[0]/scale,a[1]/scale,a[2],a[3]),radius)
                try:
                    trial = geom.project(z+dz,p)
                    b = measure(trial,p,alpha)
                    if b[3][0] < a[3][0]*(1.-1.e-9) and b[3][5]>p.floor:
                        z,a = trial,b
                        radius = min(.6,1.45*radius)
                        geom.report(j+1,a)
                        break
                except ArithmeticError as err:
                    print("reject",err,radius,flush=True)
                radius *= .42
            else:
                print("floor",chord.guard(z))
                break
        finer(z,a,p,alpha)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    for name,value in dict(n=76,m=13,l=11,steps=104,limit=10,degree=90,
                           order=6,sigma=.06,R=13.5,floor=0.).items():
        parser.add_argument("--"+name,type=type(value),default=value)
    run(parser.parse_args())
