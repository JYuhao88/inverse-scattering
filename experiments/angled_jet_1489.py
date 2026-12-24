"""Numerical exploration only. Joint phase constraints on off-centre contacts.
Use orbenchtest via experiments/run_remote.py. No acceptance via samples.
"""
import os
for key in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'):
    os.environ[key]='1'
import numpy as np
from scipy.special import spherical_jn, spherical_yn, eval_legendre, eval_jacobi
from scipy.optimize import minimize, minimize_scalar

n = np.arange(37)
m = 2*n+1
L = n*(n+1)
C = np.sqrt(m)
X = np.sqrt(m*L/2)
Y = np.sqrt(m*L*(L-2)/8)
A = np.stack([(1j**n).real,(1j**n).imag],-1)
J = np.array([[0.,-1.],[1.,0.]])

def profile(a,par):
    alpha,u,v=par
    M=np.array([[1+u,v],[v,1-u]])
    y=spherical_yn(n,a)/spherical_jn(n,a)
    N=M@J
    P=alpha*np.eye(2)-0.5*(N+N.T)-y[:,None,None]*(J.T@N)
    if np.min(np.linalg.eigvalsh(P))<=0 or u*u+v*v>1:
        return None
    Z=np.linalg.inv(P)
    lin=A@(N-alpha*np.eye(2))
    cnt=np.einsum('ni,nij->nj',lin,Z)/2
    E=np.sum(m[:,None]*cnt*lin)/2
    return Z, cnt[:,0]+1j*cnt[:,1], E

def geo(r,z,p,q,t):
    # n_out=p radial + q meridional towards d. Hessian constraint nn + t n
    # uses the lower curvature estimate t, with a nonnegative excess.
    s=np.sqrt(max(0,1-z*z))
    az=p*z+q*s
    bz=-q*z+p*s
    ep=np.exp(1j*r*z)
    j=spherical_jn(n,r)+1j*spherical_yn(n,r)
    h=spherical_jn(n,r,True)+1j*spherical_yn(n,r,True)
    g=-2*h/r+(L/r**2-1)*j
    w=np.zeros((4,len(n),3),complex)
    w[0,:,0]=C*j
    w[1,:,0]=-q*C*h
    w[1,:,1]=p*X*j/r
    w[3,:,0]=p*C*h
    w[3,:,1]=q*X*j/r
    w[2,:,0]=C*(p*p*g+q*q*(h/r-L*j/(2*r*r)))
    w[2,:,1]=2*p*q*X*(h/r-j/r**2)
    w[2,:,2]=q*q*Y*j/r**2
    w[2]+=t*w[3]
    b=ep*np.array([1,1j*bz,-az**2+1j*t*az,1j*az])
    pol=np.zeros((len(n),3))
    pol[:,0]=C*eval_legendre(n,z)
    pol[1:,1]=C[1:]*s*(n[1:]+1)*eval_jacobi(n[1:]-1,1,1,z)/(2*np.sqrt(L[1:]/2))
    pol[2:,2]=C[2:]*s**2*(n[2:]+1)*(n[2:]+2)*eval_jacobi(n[2:]-2,2,2,z)/(8*np.sqrt(L[2:]*(L[2:]-2)/8))
    rows=np.stack([w.real,-w.imag,w.imag,w.real],1).reshape(4,2,2,len(n),3)
    rows=rows.transpose(0,1,3,4,2).reshape(8,len(n),3,2)
    return b,np.einsum('lnk,nk->ln',w,pol),rows

def residual(data,ell):
    b,mean,rows=data
    Z,cen,E=ell
    rhs=(b+mean@cen).view(float)
    G=np.einsum('lnki,nij->lnkj',rows,Z).reshape(8,-1)@rows.reshape(8,-1).T
    a=np.linalg.solve(G[:4,:4],rhs[:4])
    d=rhs[4:]-G[4:,:4]@a
    e=E-a@rhs[:4]
    H=G[4:,4:]-G[4:,:4]@np.linalg.solve(G[:4,:4],G[:4,4:])
    return e/E,d/np.sqrt(E),H

def ratio(res,h):
    e,d,H=res
    x=d[:2]+h*d[2:]
    R=H[:2,:2]+h*(H[:2,2:]+H[2:,:2])+h*h*H[2:,2:]
    return x@np.linalg.solve(R,x)-e

def scalar(res):
    e,d,H=res
    a,b,c=H[0,0],H[0,2]+H[2,0],H[2,2]
    x,y,z=d[:2]@d[:2],2*d[:2]@d[2:],d[2:]@d[2:]
    hs=np.roots([z*b-c*y,2*z*a-2*x*c,y*a-b*x])
    return min([(x/a-e,0.),(z/c-e,1.e8)]+[((x+h*(y+h*z))/(a+h*(b+h*c))-e,h) for h in hs.real[np.isreal(hs)] if h>0])

def ball(R,l,c=0):
    r=np.sqrt(R**2+c**2+2*R*c*l)
    return geo(r,(c+R*l)/r,(R+c*l)/r,-c*np.sqrt(max(0,1-l*l))/r,2/R)

def cyl(x,z,side):
    r=np.hypot(x,z)
    if side: return geo(r,z/r,x/r,-z/r,1/x)
    return geo(r,z/r,abs(z)/r,np.sign(z)*x/r,0.)

def tests(a,pts):
    amin=-1/np.tan(a)
    grid=np.geomspace(0.2,12.,19)
    ells=[profile(a,(amin+y,0,0)) for y in grid]
    out=[]
    for x,g in pts:
        score,h,alpha=max((*scalar(residual(g,el)),amin+y) for el,y in zip(ells,grid))
        out.append((score,x,h,alpha))
    return min(out)

if __name__=='__main__':
    for a in (2.5,2.6,2.7,2.8,2.9,3.0):
        for c in (-.5,0,.3,.6):
            worst=tests(a,[(t,ball(4.493,t,c)) for t in np.linspace(-1,1,81)])
            print("ball",a,c,*(round(y,4) for y in worst),flush=True)
        for tag,pts in [('side',[(t,cyl(3.94,t,True)) for t in np.linspace(-6,7,91)]),
                       ('up',[(t,cyl(t,-5.3,False)) for t in np.linspace(0,4,31)]),
                       ('down',[(t,cyl(t,6.55,False)) for t in np.linspace(0,4,31)])]:
            print(tag,a,*(round(y,4) for y in tests(a,pts)),flush=True)

