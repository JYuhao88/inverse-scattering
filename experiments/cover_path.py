"""Finite-radius double tori with an extra covering. Remote, floating point."""
import gram_shell as gs
from gram_shell import np, linalg as la, special as sp, json, coordinates
from band_front import modes, weights
from types import SimpleNamespace

gs.beams = modes


def solve(z, p):
    idx = [2, 11, 12]
    z = z.copy()
    for it in range(10):
        e, T = gs.spectrum(z,p,False)
        if la.norm(e)<3.e-10:
            return z
        z[idx] -= la.solve(T[:,idx],e)
    raise ValueError('spectral projection')


def one(z,p,level):
    x,s,a,b = [v[0] for v in coordinates(z,[level],p.n)]
    h = np.zeros(p.degree+1)
    _,_,Q,q,cond = gs.layer(x,s,a[:,:1],b[:,:1],p.steps,p,np.eye(len(h)),h)
    t,w = sp.roots_legendre(p.obs)
    out = np.exp(-1j*t[:,None]*x.imag)*sp.j0(np.sqrt(1-t*t)[:,None]*x.real)
    P = np.column_stack([q,Q])
    A = -(np.pi/p.n)*(out*(np.sqrt(w/2)[:,None]*np.sqrt(x.real)))@P
    return A,P,cond


def transfer(z,p):
    e,T,_,G,_,gap = gs.spectrum(z,p,True)
    A,_,ci = one(z,p,0.)
    B,P,co = one(z,p,1.)
    v = np.sqrt(2*np.arange(p.degree+1)+1)*weights(p)
    D = A-B
    C = P-G@(la.pinv(G)@P)
    print("check",*("%.9g"%x for x in [la.norm(e),gap,la.svdvals(T[:,[2,11,12]])[-1],
            ci,co,la.norm(D[:,0]),la.norm(C[:,0])/la.norm(P[:,0]),
            la.norm(D[:,0]-D[:,1:]@v)/la.norm(D[:,0])]),flush=True)
    return D,C,v


def regress(data,p,carry=None):
    D,C,v=data
    A = D[:,1:]/la.norm(D[:,0])
    b = D[:,0]/la.norm(D[:,0])
    U,S,V = la.svd(A,full_matrices=False)
    print("singular",*[float(S[j]) for j in [0,3,8,16,24,32,40,55]],flush=True)
    controls=[]
    for j,alpha in enumerate((.003,.00003,.0000003,3.e-9,3.e-11)):
        if carry is None:
            h=-V.conj().T@((U.conj().T@b)*S/(S*S+alpha*alpha))
        else:
            h=np.pad(carry[j],(0,len(v)-len(carry[j])))
        controls.append(h)
        print("reg",*("%.9g"%x for x in [alpha,la.norm(A@h+b),la.norm(h)/la.norm(v),
            la.norm(h+v)/la.norm(v),la.norm(C[:,0]+C[:,1:]@h)/la.norm(C[:,0]),
            la.norm(h/weights(p))]),flush=True)
    return controls


if __name__ == "__main__":
    coarse = SimpleNamespace(n=76,m=13,l=11,degree=158,steps=336,sigma=.006,obs=188)
    fine = SimpleNamespace(n=136,m=18,l=14,degree=196,steps=560,sigma=.006,obs=248)
    z = np.zeros(25)
    z[:3]=[100.,.72,3.]
    z[3:5]=[.002,.0013]
    print("check eig gap jac ci co pureff purepressure cancelerr")
    print("reg alpha relff auxrel totalrel relpressure physical")
    for j in range(7):
        c = (.0045+.00043*j)*np.exp(1j*(.13+.21*j))
        z[17:19]=np.array([c.real,c.imag])*np.exp(6*z[1])
        print("start",j,c,flush=True)
        z=solve(z,coarse)
        print("center",json.dumps(z.tolist()),flush=True)
        hs=regress(transfer(z,coarse),coarse)
        if j in [0,3,6]:
            print("fixed")
            regress(transfer(z,fine),fine,hs)
            y=solve(z,fine)
            print("fine",la.norm(y-z))
            regress(transfer(y,fine),fine)
    print("done")
