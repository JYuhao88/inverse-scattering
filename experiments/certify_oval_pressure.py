"""Single-wall exclusion for a non-circular level box. Run on DevCloud."""
from oval_wall import trial,cone,np
from flint import arb as A, acb as C, ctx
from scipy.optimize import linprog
from math import comb
if not __debug__: raise RuntimeError("requires assertions")
ctx.prec=128
pi=A.pi()
R=17
S=A(7)/4
a=A("4.155633295092")*S
b=A("0.002920775081642")/S
c=A("0.30")/(S*S)
r=a*A(".63")
m,k,N,P=88,6,384,720
radius=A("5e-9")
radii=[radius*S,radius/S,A("1e-11")/(S*S)]
budget=A(".05")

def cis(t):return C(0,t).exp()

def bounds():
    u=A(".23")
    shift=budget*sum(radii)/radius
    realgap=a-r-b-c-(a+b)*(u.cosh()-1)-c*((2*u).cosh()-1)-shift*(2*u).exp()
    im=(a+b)*u.sinh()+c*(2*u).sinh()+shift*(2*u).exp()
    assert realgap>im
    top=R+(a+b)*u.cosh()+c*(2*u).cosh()+shift*(2*u).exp()
    assert 2*R>top
    D=pi*((R+r)*top).sqrt()*im.exp()/(realgap**2-im**2).sqrt()
    h=N//2
    x=(-u).exp()
    full=1+2*x*(1+x)/(1-x)**3
    tail=4*D*x**h*(h*h/(1-x)+2*h*x/(1-x)**2+x*(1+x)/(1-x)**3)
    p=A(".075")
    realgap=a-r-b-c-shift
    high=R+a+b+c+shift
    low=2*R-high
    im=shift+2*(R+r).sqrt()*(high.sqrt()*(p/2).sinh()
                                 +shift/(2*low.sqrt())*(p/2).cosh())
    assert realgap>im
    H=pi*((R+r)*high).sqrt()*im.exp()/(realgap**2-im**2).sqrt()
    quad=2*H/((p*P).exp()-1)
    q=radius/budget
    E=(1+q)*(tail+N**3*quad)+D*full*q*q/(1-q)
    print('bounds',D,tail,H,quad,E,flush=True)
    return E

def setup():
    e=[cis(2*pi*j/N) for j in range(N)]
    y=[(R+(a+b)*u.real+c*v.real,(a-b)*u.imag-c*v.imag,
        [u.real,u.real,v.real],[u.imag,-u.imag,-v.imag]) for u,v in zip(e,[t*t for t in e])]
    w=[4*z*z for z in ((pi*q/P).sin() for q in range(P//2+1))]
    K=[[None]*m for _ in range(4)]
    for i in range(m//2+1):
        t=cis(2*pi*i/m)
        X,Z=R+r*t.real,r*t.imag
        row=[[] for _ in K]
        for Y,W,dY,dW in y:
            gap=(X-Y)*(X-Y)+(Z-W)*(Z-W)
            assert gap>0 and X*Y>0
            L=X*Y
            val=vg=vl=C(0)
            for j,h in enumerate(w):
                d=(gap+h*L).sqrt()
                f=(1 if j in (0,P//2) else 2)*cis(d)/d
                fy=f*(C(0,d)-1)/(2*d*d)
                val+=f; vg+=fy; vl+=h*fy
            norm=pi*L.sqrt()/P
            row[0].append(norm*val)
            for j in range(3):
                grad=2*((Y-X)*dY[j]+(W-Z)*dW[j])
                row[j+1].append(norm*radii[j]*(vg*grad+(vl*X+val/(2*Y))*dY[j]))
        for T,V in zip(K,row):
            T[i]=V
            if i and 2*i<m:T[-i]=[V[(-j)%N] for j in range(N)]
        if i%10==0:print('row',i,flush=True)
    inc=[((R+r*t.real)/R).sqrt()*cis(r*t.imag) for t in (cis(2*pi*i/m) for i in range(m))]
    return K,inc,e

def run():
    tail=bounds()
    coeff=trial(R,float(a),float(b),float(c),float(r),m,k,384)[0]
    K,inc,e=setup()
    p=[]; errs=[]; cost=[]
    for n in range(-k,k+1):
        X=[C(float(t.real),float(t.imag)) for t in coeff[:,n+k]]
        p.append(sum(w*v for w,v in zip(X,inc)))
        l=sum(abs(w) for w in X)
        err=l*tail
        for h,T in enumerate(K):
            V=[sum(w*line[j] for w,line in zip(X,T))-(e[n*j%N] if h==0 else 0) for j in range(N)]
            for mode in range(-N//2,N//2):
                b0=sum(V[j]*e[(-mode*j)%N] for j in range(N))/N
                err+=max(mode*mode,1)*abs(b0)
        errs.append(6*err)
        cost.append(l)
    err=max(t.upper() for t in errs)
    l=max(t.upper() for t in cost)
    low=max(abs(t).upper() for t in p[k-1:k+2])
    print("trial",k,low,"error-factor",err,"cost",l,flush=True)
    assert err<1
    tol=A("1e-7")
    H=(low+l*tol)/(1-err)
    eps=l*tol+err*H
    ngrid=120
    rot=[cis(2*pi*i/ngrid) for i in range(ngrid)]
    best,theta,Q=cone(np.array([complex(u) for u in p]),k)
    sigma=A(float(best*.88))
    print("hull",best,"phase",theta,"input tolerance",tol,"moment error",eps,
          "cone ratio",float(2*(2*k-1)*eps/sigma),flush=True)
    assert sigma>0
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
            target=np.eye(3)[t]*s*float(sigma)
            sol=linprog(np.zeros(ngrid),A_eq=np.vstack([Q.T,np.ones(ngrid)]),
                        b_eq=np.r_[target,1.],method="highs")
            assert sol.success
            a0=[A(max(0.,float(x))) for x in sol.x]
            tot=sum(a0)
            assert tot>0
            for j in range(3):
                val0=sum(x*val[j] for x,val in zip(a0,values))/tot
                assert abs(val0-(s*sigma if j==t else 0))<sigma/100
    # Errors in each coordinate are <= (2k-1)*eps.
    ratio=3*((2*k-1)*eps+sigma/100)/sigma
    print('final ratio',ratio,flush=True)
    assert ratio<1
    print('certified')


if __name__=="__main__":run()
