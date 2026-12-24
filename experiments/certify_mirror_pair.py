"""Verified double resonance in a noncircular finite torus pair, k=1.
Use run_remote.py. Floating point selects dyadic trial vectors only.
"""
import os
for key in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[key] = "1"
import flint
from certify_joint_spectrum import (arb, acb, arb_mat, PI, ctx, np, linalg,
                                    special, envelope, BITS)
if not __debug__:
    raise RuntimeError("requires assertions")
print("flint",flint.__version__,"bits",ctx.prec,"assertions",__debug__,flush=True)
ell = arb(".7241730953")
d = arb("-.008542853186")
f = {0:acb("7.8"),1:acb(3),-1:acb(".008949367483"),-2:acb(d)}
for j,b in zip([2,3,4],[".6",".3",".2"]):
    f[j] = acb(d*arb(b)*(-2*(j-1)*ell).exp())
L,M,N,K = 48,15,288,640
def lower_four(f, ell, L=30):
    # Radial majorant P=sum c_i e^(i u), where i is an integer index.
    rho = f[0].real-envelope(f, arb(0), ell)[0]
    assert rho>0
    def cap(x):
        r = f[0].real-envelope(f,x,x)[0]
        assert r>0
        return 1+1/(4*r*r)
    slope = (cap(ell)-cap(arb(0)))/(ell.exp()-1)
    intercept = cap(arb(0))-slope
    assert slope>0 and intercept>0
    c = {}
    for i,a in f.items():
        for j,b in f.items():
            if i*j:
                for p,C in enumerate([intercept,slope]):
                    c[i+j+p] = c.get(i+j+p, arb(0))+C*abs(i*j)*abs(a)*abs(b)
    top = sum(a*(max(i, 0)*ell).exp() for i,a in c.items())
    radial2 = (2*PI/ell)**2-top
    assert radial2>1
    def moment(m):
        ans = arb(0)
        for i,a in c.items():
            if i == 0:
                ans += a*int(m==0)
            else:
                t = i*ell
                ans += a*t*((-1)**m*t.exp()-1)/(t*t+(m*PI)**2)
        return ans
    v = [moment(m) for m in range(2*L+1)]
    tail = ((L+1)*PI/ell)**2+3-top
    assert tail>0
    penalty = top**2/tail
    a = [[((i*PI/ell)**2+3-penalty if i==j else 0)-v[abs(i-j)]+v[i+j]
           for j in range(1,L+1)] for i in range(1,L+1)]
    print("upper P", top, "radial 2 lower", radial2, "penalty", penalty)
    for k in range(L):
        pivot = a[k][k]
        if k == 0 or k == L-1:
            print("LDL", k+1, pivot)
        assert pivot>0, (k, pivot)
        for i in range(k+1,L):
            h = a[i][k]/pivot
            for j in range(k+1,L):
                a[i][j] -= h*a[k][j]
    print("fourth above one")


def trials(f, ell, L, M):
    # No numerical premise: this can return any two real dyadic arrays.
    x, w = special.roots_legendre(110)
    e = float(ell)
    t = 2*np.pi*np.arange(80)/80
    n = np.arange(1,L+1)
    m = np.arange(1,M+1)
    ph = t[:, None]*m
    angular = np.column_stack([np.ones(len(t)), np.sqrt(2)*np.cos(ph),
                               np.sqrt(2)*np.sin(ph)])
    A = np.diag(((np.pi*n[:, None]/e)**2+np.r_[0,m,m]**2).ravel())
    for s,v in zip((1+x)/2,w):
        W = np.exp(e*s+1j*t)
        R = sum(complex(a)*W**i for i,a in f.items()).real
        D = sum(i*complex(a)*W**i for i,a in f.items())
        B = abs(D)**2*(1+.25/R**2)
        H = angular.T@(B[:, None]*angular)/len(t)
        r = np.sin(n*np.pi*s)
        A -= v*np.kron(np.outer(r,r),H)
    val, col = linalg.eigh(A, subset_by_index=(0,2))
    print("heuristic eigenvalues", val)
    out = []
    for i in range(3):
        c = np.rint(col[:,i].reshape(L,-1)*2**BITS).astype(np.int64)
        even = np.max(abs(c[:,:1+M]))>np.max(abs(c[:,1+M:]))
        if even:
            c[:,1+M:] = 0
        else:
            c[:,:1+M] = 0
        out.append((even,c))
    return out



def check():
    lower_four(f,ell)
    src = trials(f,ell,L,M)
    assert src[0][0] and src[1][0]!=src[2][0]
    assert all(-2**(BITS+1)<int(v)<2**(BITS+1) for _,a in src for v in a.flat)
    delta = arb(".12")
    # In both complex quadrature domains |D|<12, |rho|>.70, |w|,|1/w|<4.
    for a,b in ((-ell/8,9*ell/8),(-delta,ell+delta)):
        rad,speed = envelope(f,a,b)
        assert f[0].real-rad>arb('.70') and speed<8 and b.exp()<4 and (-a).exp()<4
    scale = (4*L*(2*M+1)*50000)**2
    assert (L*PI/ell)**2+M**2+200<50000
    err = scale*(8*(2*L*PI).exp()/2**(2*N)+2*(2*M*delta).exp()/((K*delta).exp()-1))
    print("error integrals",err,flush=True)
    assert err<arb("1e-10")
    g = [arb.legendre_p_root(N, j, weight=True) for j in range(N)]
    x = [(1+s)/2 for s,wt in g]
    h = [wt/(2*K) for s,wt in g]
    rt = arb(2).sqrt()
    rad = arb_mat([[rt*(j*PI*s).sin() for j in range(1,L+1)] for s in x])
    angle = [2*PI*i/K for i in range(K)]
    ang = arb_mat([[arb(1)]*K]+[[rt*(j*t).cos() for t in angle] for j in range(1,M+1)]
                  +[[rt*(j*t).sin() for t in angle] for j in range(1,M+1)])
    m = list(f)
    X = arb_mat([[(s*ell*i).exp() for i in m] for s in x])
    def coeff(j):
        z = [(acb(0, t*j).exp()*f[j]) for t in angle]
        return [a.real for a in z], [j*a.real for a in z], [j*a.imag for a in z]
    R, D, E = [X*arb_mat(list(col)) for col in zip(*[coeff(j) for j in m])]


    dt = []
    for p in (1,-1):
        dt.append(([(s*ell*p).exp() for s in x],[(p*t).cos() for t in angle],[(p*t).sin() for t in angle]))
    diag = [[((i+1)*PI/ell)**2+j**2 for j in [0]+list(range(1,M+1))*2] for i in range(L)]
    def calc(pair):
        even,c = pair
        assert (np.all(c[:,1+M:]==0) if even else np.all(c[:,:1+M]==0))
        C = [[arb(int(v))/(2**BITS) for v in row] for row in c]
        den = sum(v**2 for row in C for v in row)
        assert den>arb(".99") and den<arb("1.01")
        A = rad*arb_mat(C)*ang
        H = rad*arb_mat([[v*w for v,w in zip(row,line)] for row,line in zip(C,diag)])*ang
        vals = [arb(0) for _ in range(4)]
        for i in range(N):
            for j in range(K):
                r,t,u = R[i,j],D[i,j],E[i,j]
                a = A[i,j]
                B = t*t+u*u
                fact = 1+1/(4*r*r)
                res = H[i,j]-B*fact*a
                vals[0] += h[i]*a*res
                vals[1] += h[i]*res*res
                if pair is not src[0]:
                    for v,p in enumerate((1,-1)):
                        exp,cs,sn = dt[v]
                        db = exp[i]*(2*p*(cs[j]*t+sn[j]*u)*fact - B*cs[j]/(2*r**3))
                        vals[2+v] -= h[i]*db*a*a
        out = [(v+arb(0,err))/den for v in vals]
        print("even",even,"Rayleigh residual2 and slopes",*out,flush=True)
        return out
    assert calc(src[0])[0]<arb("-.8")
    z = list(map(calc,src[1:]))
    J = arb_mat([a[2:] for a in z])
    C = J.inv()
    inv = max(sum(abs(C[i,j]) for j in range(2)).upper() for i in range(2))
    rr = max(abs(a[0]).upper() for a in z)
    res = max(abs(a[1]).upper() for a in z).sqrt()
    print("inverse infinity",inv,"residual",res,flush=True)
    assert rr<arb(".01") and res<arb(".01")

    # Operator derivative bounds for the two real shape coefficients
    r = arb(".00003")
    a,b = envelope(f,arb(0),ell)
    g = ell.exp()+1
    assert g<arb("3.1") and f[0].real-a-r*g>arb("1.5") and b+r*g<arb("6.5")
    t = arb("6.5")
    R0 = arb("1.5")
    G = 2*t*g*(1+1/(4*R0**2))+t*t*g/(2*R0**3)
    W = 2*g*g*(1+1/(4*R0**2))+2*t*g*g/R0**3+3*t*t*g*g/(2*R0**4)
    gap = arb(".75")
    assert G*r<arb(".05")
    rate = inv*(2*arb(2).sqrt()*G*(res+G*r)/gap+W*r)
    Y = inv*(rr+res**2/(arb(".8")-rr))
    print("G W rate Y self radius",G,W,rate,Y,Y+rate*r,flush=True)
    assert Y+rate*r<r
    assert Y/(1-rate)<arb(".00002")
    F = dict(f)
    for p in (1,-1):
        F[p] += acb(arb(0,r))
    J = [p for p in F if p not in (0,1)]
    lower = F[1].real-sum(p*p*abs(F[p])*(2*ell*max(p-1,0)).exp() for p in J)
    def left(tau):
        return sum(((-1)**p)*F[p].real*(p*tau).exp() for p in F)
    I,O,A = left(arb(0)),left(ell),left(2*ell)
    print("axis certificate", lower, I,O,A,I+A,flush=True)
    assert lower>arb("2.8") and O>arb("1.5") and I+A<arb("-.20")
    print("distance bound",Y/(1-rate),flush=True)
    print("verified exact double meridian root in radius",r,flush=True)

if __name__=="__main__":
    check()
