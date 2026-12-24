"""Explore common Dirichlet roots at orders 1 and 5, and the equator germ."""
import numpy as np
from numpy.polynomial import legendre as pol
from scipy.special import spherical_jn as J,spherical_yn as Y
from scipy.optimize import brentq,linprog
def ab(x):
    l=2*np.pi+x
    p=l/np.tan(x)-1
    a=2*p/((l*l+4*p)**.5+l)
    return a,a+l
def h(n,x):
    return J(n,x)+1j*Y(n,x)
def test(x):
    a,b=ab(x)
    return (h(5,b)/h(5,a)).imag
x=brentq(test,.09,1.4)
a,b=ab(x)
def R(n,r):
    return a*a*(J(n,a)*Y(n,r)-Y(n,a)*J(n,r))
def m(n):
    return (a/b)**2/(h(n,b)/h(n,a)).real
print('root',x,a,b,a/b,test(x),m(1),m(5),flush=True)
def coeff(n):
    return np.r_[np.zeros(n),1.]
def Dt(n,r,r0,r1,der):
    def f(r,d):
        return J(n,r,d)*Y(n,r1)-Y(n,r,d)*J(n,r1)
    return f(r,der)/f(r0,False)
def val(j,isouter,t,r,der=0,theta=0):
    out=0.
    for n in (1,5):
        u=pol.legmul(coeff(n),coeff(j))
        q=(m(n) if isouter else 1)*(1j if n==5 else 1)
        for i,e in enumerate(u):
            if e==0:continue
            c=pol.legval(t,pol.legder(coeff(i),theta))
            out=out-q*e*c*Dt(i,r,*((b,a) if isouter else (a,b)),der)
    return out
def jets(j,k):
    t=[]
    for r in [a,b]:
        for l in [0,2,4]:
            z=val(j,k,0,r,True,l)
            t.extend([z.real,z.imag])
    return t
def study(L):
    runs=[(j,k) for j in range(1,L+1,2) for k in (0,1)]
    A=np.array([jets(*p) for p in runs]).T
    for q in (2,4,6):
        K=A[np.r_[0:q,6:6+q],:2*q]
        if K.shape[1]==2*q:
            print('matrix',L,q,np.linalg.det(K),np.linalg.svd(K,compute_uv=False),flush=True)
    r=np.linspace(a+.0001,b-.0001,2501)
    def test(r):
        D=R(1,r)+1j*15/8*R(5,r)
        return np.array([(val(j,k,0,r)/D).imag for j,k in runs]).T
    W=test(r)
    W=np.vstack([W,A[1]-15/8*A[0],(m(1)*A[7]-m(5)*15/8*A[6])/(m(1)**2+(15/8*m(5))**2)])
    print('endpoint',L,W[-2:,:4],flush=True)
    for case in [0,1,2,3]:
        r0=(a+b)/2
        z0=test(r0)
        V=W.copy()
        Eq=None
        if case==1:
            Eq=z0[None,:]
            V[:(len(r)-1)//2]*=-1
            V[-2]*=-1
            V=V[np.r_[np.abs(r-r0)>.1,[True,True]]]
        if case==2:
            Eq=W[-2:-1]
            V=V[np.r_[r>a+.15,[False,True]]]
        if case==3:
            Eq=W[-2:]
            V=V[np.r_[np.minimum(r-a,b-r)>.15,[False,False]]]
        E=linprog(np.ones(2*len(runs)),A_eq=None if Eq is None else np.c_[Eq,-Eq],
              b_eq=None if Eq is None else np.zeros(len(Eq)),
              A_ub=np.c_[-V,V],b_ub=-np.ones(len(V)),method='highs')
        if not E.success: print('no',L,case,E.message,flush=True);continue
        v=E.x[:len(runs)]-E.x[len(runs):]
        print('fit',L,case,abs(v).sum(),[(runs[i],q) for i,q in enumerate(v) if q],flush=True)
        y=W@v
        print('check',y.min(),y.max(),y[-2:], 'roots',r[:-1][y[:-3]*y[1:-2]<0],flush=True)
for L in (3,7,11,17):
    study(L)
