"""Shape derivative at a spherical two-mode incident field, k=1.
Only floating diagnostics. Dispatch to orbenchtest with run_remote.py.
"""
import os
for k in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS"):
    os.environ[k]="1"
import numpy as np
from scipy import special as sf, optimize as so, linalg as la

def shells(L):
    def det(a):
        b=a+2*np.pi
        return sf.spherical_jn(L,a)*sf.spherical_yn(L,b)-sf.spherical_yn(L,a)*sf.spherical_jn(L,b)
    a=so.brentq(det,.03,3.*L,xtol=3e-15)
    return a,a+2*np.pi

def maps(L,N,eta=1.):
    a,b=shells(L)
    n=np.arange(N+3*L+3)
    def hankel(x):
        return sf.spherical_jn(n,x)+1j*sf.spherical_yn(n,x)
    D=hankel(b)/hankel(a)
    assert D[L].real<0 and abs(D[L].imag)<1e-12
    D[[0,L]]=D[[0,L]].real
    c=a/(b*D[L].real)
    s=n[1:]/np.sqrt(4*n[1:]**2-1.)
    X=np.diag(s,1)+np.diag(s,-1)
    P,Q=np.eye(n.size),X
    for j in range(2,L+1):
        P,Q=Q,((2*j-1)*X@Q-(j-1)*P)/j
    B=np.diag(D)+1j*eta*D[:,None]*Q
    C=(B.imag-eta*c*Q@B.real)/abs(D[:,None])
    C[0,:]=0.
    v=(1j**(n%4))*np.sqrt(2*n+1)*(sf.spherical_jn(n,b)-D*sf.spherical_jn(n,a))
    v[[0,L]]=0.
    T=np.linspace(-.95,.85,37)
    H=sf.eval_legendre(n[:,None],np.r_[1.,T][None,:])*v[:,None]
    F=np.column_stack((H,1j*H))
    M=(F.imag-eta*c*Q@F.real)/abs(D[:,None])
    return a,b,c,C[1:N+L+1,:N+1],M[1:N+L+1,:]

def probe(L,N,eta=1.):
    a,b,c,C,F=maps(L,N,eta)
    U,s,V=la.svd(C,full_matrices=True)
    Z=U[:,s.size:]
    G=Z.T@F
    pole=G[:,0]
    controls=np.delete(G,[0,F.shape[1]//2],axis=1)
    u,_,rank,d=la.lstsq(controls,-pole)
    u1,u2=np.split(u,2)
    print("L",L,"N",N,"eta",eta,"a",a,"c",c,"smax",s[0],"smin",s[-1],
          "gap",la.norm(pole),"rel",la.norm(pole)/la.norm(F[:,0]),"end",la.norm(Z[-3:,:]),
          "act",d[-1],"rank",rank,"tv",np.hypot(u1,u2).sum(),"defect",la.norm(controls@u+pole),
          flush=True)
if __name__=="__main__":
    for L in (3,4,5,6,8,10,14):
        for N in (28,52,84,112):
            probe(L,N)
    for eta in (.1,.3,3.,10.):
        probe(6,88,eta)
