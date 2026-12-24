"""Continuation with unrestricted and retained chamber response. Floating only."""
from cover_path import solve, one, np, la, gs, weights, json, SimpleNamespace


def analyze(z, p):
    e, J, _, G, _, gap = gs.spectrum(z, p, True)
    A, P, co = one(z, p, 1.)
    B, _, ci = one(z, p, 0.)
    V = np.sqrt(2*np.arange(p.degree+1)+1)*weights(p)
    D = B-A
    C = la.pinv(G)@P
    S = P-G@C
    pure = la.svdvals(np.column_stack([C[:,0].real,C[:,0].imag]))
    print('checks',*('%.9g'%x for x in [la.norm(e),gap,la.svdvals(J[:,[2,11,12]])[-1],
         ci,co,la.norm(S[:,0])/la.norm(P[:,0]),la.norm(C[:,0]),pure[1]/pure[0],
         la.norm(P[:,0]-P[:,1:]@V)/la.norm(P[:,0])]),flush=True)
    for pin in (0,1):
        Z = la.null_space(C[:,1:]) if pin else np.eye(len(V))
        U,s,W = la.svd(S[:,1:]@Z/la.norm(S[:,0]),full_matrices=False)
        f = U.conj().T@(S[:,0]/la.norm(S[:,0]))
        print('pin',pin,*('%.8g'%s[j] for j in [0,7,16,24,32,40,50]))
        for a in [1e-3,1e-5,1e-7,1e-9,1e-11]:
            h = -Z@W.conj().T@(f*s/(s*s+a*a))
            x = np.r_[1., h]
            print('fit',*('%.9g'%u for u in [a,la.norm(S@x)/la.norm(S[:,0]),
                la.norm(D@x)/la.norm(D[:,0]),la.norm(h)/la.norm(V),la.norm(h/weights(p)),
                la.norm(C@x)/la.norm(C[:,0]),la.norm(C[:,1:]@h)/la.norm(C[:,0])]),flush=True)


if __name__=='__main__':
    p = SimpleNamespace(n=88,m=15,l=11,steps=168,degree=68,sigma=.075,obs=104)
    q = SimpleNamespace(n=156,m=22,l=16,steps=340,degree=90,sigma=.075,obs=182)
    z = np.zeros(25)
    z[:3] = [8.15,.72,3.]
    z[9:11]=[.26,.12]
    print('checks eig gap jac ci co purepressure amp phase cancelerr')
    print('fit alpha pressure far aux phys ampratio drift')
    for j in range(-5,6):
        z[7:9]=[.042*j,.015*j]
        z=solve(z,p)
        print('coarse',j,json.dumps(z.tolist()),flush=True)
        analyze(z,p)
        if j in (-5,0,1,5):
            y=solve(z,q)
            print('fine',j,json.dumps(y.tolist()),flush=True)
            analyze(y,q)
    print('done')
