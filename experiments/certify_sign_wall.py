"""Second meridian mode obstruction from a SINGLE physical wall.
Arb certification of moment reconstruction and positive cone tests.
Run on orbenchtest with run_remote.py, assertions enabled.
"""
from flint import arb as A, acb as C, ctx
from scipy.optimize import linprog
from scipy.spatial import ConvexHull
from sign_wall import dual, np
from math import comb
ctx.prec=144
pi=A.pi()
if not __debug__:
    raise RuntimeError("assertions required")
M,N=48,192
d=A(1)/10**22


def cis(t):
    return C(0,t).exp()


def setup(R,a,r):
    # Angular strip of the wall (real source latitude).
    ht=A("0.54")
    gap=a*a+r*r-2*a*r*ht.cosh()
    assert gap>0 and R>a*ht.cosh()
    bound=pi*((R+a*ht.cosh())*(R+r)).sqrt()*(a*ht.sinh()).exp()/gap.sqrt()
    # Azimuthal strip, only used at REAL quadrature angles.
    L=((R+a)*(R+r)).sqrt()
    hp=(a-r)*A(".84")/L
    im=2*L*(hp/2).sinh()
    assert (a-r)>im
    U=pi*L*im.exp()/((a-r)**2-im**2).sqrt()
    P=2*int(31/float(hp))+4
    quad=2*U/((hp*P).exp()-1)
    assert quad<A("1e-20")
    h=N//2
    x=(-ht).exp()
    # True tail both signs, plus DFT alias. Nyquist also in the tail.
    tail=4*bound*x**h*(h*h/(1-x)+2*h*x/(1-x)**2+x*(1+x)/(1-x)**3)
    print("bounds",R,a,r,P,bound,quad,tail,flush=True)
    s=[4*z*z for z in ((pi*q/P).sin() for q in range(P//2+1))]
    e=[cis(2*pi*j/N) for j in range(N)]
    y=[(R+a*u.real,a*u.imag) for u in e]
    inc=[]
    K=[None]*M
    for i in range(M//2+1):
        u=cis(2*pi*i/M)
        X,Z=R+r*u.real,r*u.imag
        line=[]
        for Y,W in y:
            gap=(X-Y)*(X-Y)+(Z-W)*(Z-W)
            assert gap>0 and X*Y>0,(X,Z,Y,W,gap)
            H=X*Y
            val=C(0)
            for j,sj in enumerate(s):
                t=(gap+sj*H).sqrt()
                val+=(1 if j in (0,P//2) else 2)*cis(t)/t
            assert abs(val)<10**8,(X,Z,Y,W,val)
            line.append(pi*H.sqrt()*val/P)
        K[i]=line
        if i and 2*i<M:
            K[-i]=[line[(-j)%N] for j in range(N)]
    for i in range(M):
        u=cis(2*pi*i/M)
        inc.append(((R+r*u.real)/R).sqrt()*cis(r*u.imag))
    return K,inc,e,tail+N**3*quad


def proof(R,a,r,k,tol,data):
    K,inc,e,tail=data
    # Floats only give the trial coefficients and convex combination.
    coeff=dual(R,float(a),float(r),M,k,192,200)[0]
    p=[]
    errs=[]
    cost=[]
    for n in range(-k,k+1):
        X=[C(float(t.real),float(t.imag)) for t in coeff[:,n+k]]
        p.append(sum(w*v for w,v in zip(X,inc)))
        V=[sum(w*line[j] for w,line in zip(X,K))-e[n*j%N] for j in range(N)]
        l=sum(abs(w) for w in X)
        err=l*tail
        for m in range(-N//2,N//2):
            b=sum(V[j]*e[(-m*j)%N] for j in range(N))/N
            err+=max(m*m,1)*abs(b)
        assert err<10**9,(err,V[:4])
        errs.append(6*err)
        cost.append(l)
    err=max(t.upper() for t in errs)
    l=max(t.upper() for t in cost)
    low=max(abs(t).upper() for t in p[k-1:k+2])
    print("trial",R,k,"low",low,"error-factor",err,"cost",l,flush=True)
    if not err<1: return False
    H=(low+l*tol)/(1-err)
    eps=l*tol+err*H
    ngrid=120
    rot=[cis(2*pi*i/ngrid) for i in range(ngrid)]
    j=np.arange(1-k,k)
    freq=np.array([comb(2*k-2,int(k-1+x))/comb(2*k-2,k-1) for x in j])
    T=np.exp(-2j*np.pi*np.arange(ngrid)[:,None]*j/ngrid)*freq
    v=np.array([complex(u) for u in p])
    best=-1
    for z in range(48):
        y=np.exp(1j*np.pi*z/48)*v
        h=(y+np.conj(y[::-1]))/2
        B=(T@np.column_stack((h[k+j],(h[k+j+1]+h[k+j-1])/2,
                                    (h[k+j+1]-h[k+j-1])/(2j)))).real
        rad=min(-ConvexHull(B).equations[:,-1])
        if rad>best:
            best=rad
            theta=z
            Q=B.copy()
    sigma=A(float(best*.88))
    print("hull",best,"phase",theta,"input tolerance",tol,"moment error",eps,
          "cone ratio",float(2*(2*k-1)*eps/sigma),flush=True)
    if not (sigma>0 and 2*(2*k-1)*eps<sigma): return False
    z=cis(pi*theta/48)
    h=[(z*u+(z*p[-i-1]).conjugate())/2 for i,u in enumerate(p)]

    def test(i):
        y=[C(0),C(0),C(0)]
        for m in range(1-k,k):
            c=rot[(-i*m)%ngrid]*comb(2*k-2,k-1+m)/comb(2*k-2,k-1)
            y[0]+=c*h[m+k]
            y[1]+=c*(h[m+k+1]+h[m+k-1])/2
            y[2]+=c*(h[m+k+1]-h[m+k-1])/C(0,2)
        return [v.real for v in y]

    values=[test(i) for i in range(ngrid)]
    for t in range(3):
        for s in (-1,1):
            b=np.eye(3)[t]*s*float(sigma)
            sol=linprog(np.zeros(ngrid),A_eq=np.vstack([Q.T,np.ones(ngrid)]),
                        b_eq=np.r_[b,1.],method="highs")
            assert sol.success
            a0=[A(max(0.,float(x))) for x in sol.x]
            tot=sum(a0)
            assert tot>0
            for j in range(3):
                m=sum(x*val[j] for x,val in zip(a0,values))/tot
                assert abs(m-(s*sigma if j==t else 0))<sigma/100
    # Errors in each coordinate are <= (2k-1)*eps.
    return 3*((2*k-1)*eps+sigma/100)<sigma


if __name__=="__main__":
    count=0
    for num,R,a,r,Kmax in [(1,14,"3.83170597020751231561444","2",6),
                           (2,14,"7.01558666981561875353705","3.64",9),
                           (1,6,"3.83170597020751231561444","2",7)]:
        a=A(a)
        assert (a-d).bessel_j(1)*(a+d).bessel_j(1)<0
        data=setup(R,a+A(0,d),A(r))
        passed=False
        for k in (Kmax,5,4,8,9,10):
            for j in (6,8):
                if proof(R,a,A(r),k,A(10)**(-j),data):
                    print("certified",num,R,k,j,flush=True)
                    passed=True
                    break
            if passed: break
        count+=int(passed)
    print("passed",count,flush=True)
    assert count==3
