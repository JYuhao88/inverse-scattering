"""Heuristic diagonal moment bounds on contact. No certification."""
from pole_contact_1491 import *
from scipy.special import eval_legendre, eval_jacobi

def mat(r,theta,k):
    z,s=np.cos(theta*np.pi),np.sin(theta*np.pi)
    C=np.sqrt(m)
    v=C*eval_legendre(l,z)
    w=(l+1)/2*eval_jacobi(l-1,1,1,z)
    w[0]=0
    w=m*s*w/(C*np.sqrt(np.maximum(1,L/2)))
    n=np.sqrt(np.maximum(0.,m-v*v-w*w))
    h0=h(r)
    dH=h(r,True)
    f=ac*h0
    ep=np.exp(1j*r*z)
    u=legval(z,f)+ep
    u1=s*(legval(z,legder(f))/r+1j*ep)
    u2=legval(z,L*f)/r**2+(s*s+2j*z/r)*ep
    ur=legval(z,ac*dH)+1j*z*ep
    q=np.stack((v,w,n),1)*(qc/m)[:,None]
    p=np.zeros(q.shape,dtype=complex)
    p[:,0]=C*h0/ha
    t=np.zeros_like(p)
    t[:,1]=np.sqrt(L/2)*p[:,0]/r
    v=p/u
    t=t-u1*v
    y=np.zeros_like(p)
    if k is not None:
        y[:,0]=C*((1-k)*L/r**2*h0+k*dH)/ha
        y-=((1-k)*u2+k*ur)*v
    columns=np.array([v.real,v.imag,q.real,q.imag,t.real,t.imag,y.real,y.imag])
    return np.einsum("klj,mlj->lkm",columns,columns)

def bound(par,blocks):
    b,rho=par
    shift=rho**(l.astype(float)-5)*(l>=5)
    shift[0]=-shift.sum()
    W=Bc+b*shift
    G=np.einsum("l,lij->ij",m/W,blocks)
    G=G[:4,:4]-G[:4,4:]@np.linalg.pinv(G[4:,4:])@G[4:,:4]
    return np.max(np.linalg.eigvals(G[::-1]).real)*0.5
def solve(r,theta,k):
    blocks=mat(r,theta,k)
    def cost(par):
        if par[0]+par[1]>=.9999: return 1e3
        return bound(par,blocks)
    res=minimize(cost,[0.15,.48],method="Nelder-Mead",bounds=[(.0001,.95),(.30,.80)],options=dict(maxiter=90))
    return res.fun,res.x
if __name__=="__main__":
    for r in [6.43,7.,8.,9.,10.,12.,16.,20.]:
        for k in [None,0,.1,.3,.5,1]:
            vals=[solve(r,t/24,k)[0] for t in range(25)]
            print(r,k,round(float(max(vals)),3),np.argmax(vals),' '.join("%.2f"%v for v in vals[::3]),flush=True)
