"""Rigorous right half-plane inner-wall collision for the two remaining
joint_budget endpoints, including Laurent tails. Run on DevCloud only."""
from joint_inner import seeds
from joint_tube import A,C,geometry,comb
ctx_tol=A('0.000001')

def certify(tag,payload):
    R,d,b,c,h,p=geometry(payload)
    d+=1
    p=[c.get(m,C(0))+c.get(-m,C(0)).conjugate() if m else 2*R
       for m in range(-d,d+1)]
    rad,ang={'50b-4':('2.2875','1.0779'),'50b-0':('2.1069','1.0752')}[tag]
    u=A(rad)*C(0,A(ang)).exp()
    for _ in range(3):
        u=u-sum(a*u**j for j,a in enumerate(p))/sum(j*p[j]*u**(j-1) for j in range(1,len(p)))
        u=C(u.real.mid(),u.imag.mid())
    eps=ctx_tol
    r=A('0.0000001')
    q=[sum(p[k]*comb(k,j)*u**(k-j) for k in range(j,len(p))) for j in range(len(p))]
    gain=abs(q[1])*r-abs(q[0])-2*eps*(abs(u)+r)**d-sum(abs(a)*r**j for j,a in enumerate(q) if j>=2)
    assert gain>0
    z=u+C(A(0,r),A(0,r))
    T=abs(z)
    a=z/T
    M=(b+eps)**2*T
    print('axis',tag,z,T,gain,M,flush=True)
    assert T>1 and M<8 and T<2.5 and b-eps>1
    def F(t):return R+sum(v*a**m*t**m for m,v in c.items())
    def H(t):return R+sum((v*a**m).conjugate()*t**(-m) for m,v in c.items())
    def DF(t):return sum(m*v*a**m*t**(m-1) for m,v in c.items())
    def DH(t):return sum(-m*(v*a**m).conjugate()*t**(-m-1) for m,v in c.items())
    print('slope',tag,abs(DF(T)),abs(DH(T)),flush=True)
    assert abs(DF(T))>eps and abs(DH(T))>abs(DF(T))+2*eps
    def test(lo,hi,func,dep=18):
        x=(lo+hi)/2
        t=x+A(0,abs(hi-lo)/2)
        if func(t): return 1
        if dep==0: raise ArithmeticError(str(t))
        return test(lo,x,func,dep-1)+test(x,hi,func,dep-1)
    print('positive',test(A(1),M,lambda t:F(t).real>50+eps),flush=True)
    D=sum(abs(v) for v in c.values())
    n=2048
    nodes=[sum(v*w**m for m,v in c.items())
        for w in [C(0,2*j*A.pi()/n).exp() for j in range(n)]]
    err=sum(abs(m*v) for m,v in c.items())*A.pi()/n
    def clear(t):
        x=F(t)-R
        return abs(x)>D+2*eps or all(abs(x-y)>err+2*eps for y in nodes)
    print('separation',test(b-eps,M,clear),flush=True)
    for j in (6,5,4,7,8,9,10,3,2):
        T0=T-A(j)/100
        try:
            i1=test(A(1),T0,lambda t:H(t).real>-50+eps*T**2)
            i2=test(T0,M,lambda t:DF(t).real>eps)
            i3=test(T0,T,lambda t:(DF(t)+DH(t)).real<-(1+T**2)*eps)
            print('verified',tag,eps,T0,i1,i2,i3,flush=True)
            return
        except ArithmeticError as ex:
            print('try',tag,j,str(ex),flush=True)
    raise ArithmeticError("no split")

if __name__=='__main__':
    ok=[]
    for tag,payload in seeds():
        try:
            certify(tag,payload)
            ok.append(tag)
        except (AssertionError,ArithmeticError) as ex:
            print('unverified',tag,ex,flush=True)
    print('complete',ok)
