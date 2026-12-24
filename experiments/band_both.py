"""Joint two-criterion descent after the single-criterion comparison.
Only endpoint geometry is certified. Run remotely with run_remote.py."""
from band_triple import fit, file, chamber, pressure, certify, grids, solve, star, scaling
from cross_tangent import grid
from scipy import linalg, optimize
import numpy as np
import json


def combine(z, p, vals, data):
    v, W, Z, _ = vals
    s = scaling(z)
    T = chamber(z,p)[1]
    N = s[:,None]*linalg.null_space(T*s)
    # Transport the already tangential projected-pressure derivative.
    V = linalg.lstsq(Z, N)[0]
    assert linalg.norm(Z@V-N)<1.e-7
    P = v@W@V/linalg.norm(v)
    D = data[1]@N
    eps = 1.e-5
    h = grid(z)
    A = np.stack([(grid(z+eps*u)-grid(z-eps*u))/(2*eps) for u in N.T],axis=1)
    angle = (P@D)/(linalg.norm(P)*linalg.norm(D))
    print('gradients', linalg.norm(P), linalg.norm(D), angle, h.min())
    d = D/linalg.norm(D)
    b = P/linalg.norm(P)
    rad = .40
    # Maximize the smaller of both predicted decreases, with a ball and two walls.
    R = np.vstack((A,-d,-b))
    R = np.column_stack((R,np.r_[np.zeros(len(h)),-1.,-1.]))
    a = np.r_[h-.080,0.,0.]
    ii = a <= 2*rad*linalg.norm(R,axis=1)
    R, a = R[ii], a[ii]
    con = [dict(type='ineq',fun=lambda x: rad**2-x[:-1]@x[:-1],
                jac=lambda x: np.r_[-2*x[:-1],0.]),
           dict(type='ineq',fun=lambda x: R@x+a, jac=lambda x:R)]
    y = np.zeros(N.shape[1]+1)
    g = y.copy()
    g[-1] = -1.
    ans = optimize.minimize(lambda x:-x[-1],y,jac=lambda x:g,method='SLSQP',
            constraints=con,options=dict(maxiter=150,ftol=2.e-11))
    if not ans.success or ans.x[-1]<=1.e-7:
        raise ArithmeticError((ans.message, ans.x[-1]))
    d = ans.x[:-1]
    return N@d,-P@d,-D@d


def run():
    line, = [r for r in file.read_text().splitlines() if r.startswith('endpointfine 50b0 ')]
    start = np.array(json.loads(line.split(' ', 2)[2]))
    p, q = grids(9)
    p.base = q.base = 9
    z = solve(start,p)
    f = lambda z:fit(z,.001,208,278)
    data = f(z)
    val = pressure(z,p)[0]
    for i in range(13):
        print('iter', i, *val[3][:8], np.exp(data[0]), *data[3],min(star(z)))
        if i==12:
            break
        try:
            u, P, D = combine(z,p,val,data)
        except ArithmeticError as e:
            print('qpstop',e)
            break
        if i in (0,6):
            h=1.e-4
            aa, bb = f(z+h*u)[0], f(z-h*u)[0]
            print('difference',i, D,(bb-aa)/(2*h))
        for h in 2.**(-np.arange(8)):
            try:
                a=solve(z+h*u,p)
                w=pressure(a,p)[0]
                rp=(val[3][0]-w[3][0])/(h*P)
                if rp<.05 or w[3][1]<.1:
                    continue
                r=f(a)
                rd=(data[0]-r[0])/(h*D)
                if rd<.05:
                    continue
            except (ArithmeticError,ValueError):
                continue
            print('step',i,h,P,D,rp,rd)
            z,val,data=a,w,r
            break
        else:
            print('stop',i)
            break
    for name, a in [('start',start),('final',solve(z,q))]:
        ss=json.dumps(a.tolist())
        print('point', name, ss)
        certify(name,ss)
        print('projection', name, pressure(a,q)[0][3])
        fine=fit(a,.001,384,400)
        print('fine',name,np.exp(fine[0]),*fine[3],
              linalg.norm(fine[4]-fine[5]@f(a)[2]))
        # Compare continuum shape derivatives against discretized finite differences.
        s=scaling(a)
        T=chamber(a,q)[1]
        N=s[:,None]*linalg.null_space(T*s)
        d=fine[1]@N
        u=N@(d/linalg.norm(d))
        for n,k in [(144,220),(208,278),(288,342),(384,400)]:
            h=1.e-4
            g=fit(a,.001,n,k)[1]@u
            lo=fit(a-h*u,.001,n,k)[0]
            hi=fit(a+h*u,.001,n,k)[0]
            print('compare',name,n,g,(hi-lo)/(2*h),(hi-lo)/(2*h*g)-1.)
    print('done')


if __name__=='__main__':
    run()
