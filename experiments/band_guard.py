"""Audit stopping via the actual 1024-point guard. Geometry certificates only."""
from band_matrix import (np, json, Path, chamber, scaling, diff, fit, pressure,
                         solve, star, grids, optimize, linalg, certify, step)
from cross_impedance import modes


def wall(z):
    m = modes(z)
    k = np.r_[1,m]
    a = z[3::2]+1j*z[4::2]
    allrows = []
    for t in (0,2):
        n = 1024
        b = np.r_[z[2],a*np.exp(z[1]*(t*(m-1)-2*np.maximum(m-1,0)))]
        v = np.zeros(n,complex)
        v[k-1] = b
        w = np.fft.fft(v)
        v[k-1] = k*b
        r = (np.fft.fft(v)*w.conj()).real
        g = star(z)[3*(t//2):3*(t//2)+3]
        allrows.extend([g[:2], r-r.min()+g[-1]])
    f = np.concatenate(allrows)
    assert abs(f.min()-min(star(z)))<1.e-10
    return f


def guarded(z,p,y,dF):
    s = scaling(z)
    N = s[:,None]*linalg.null_space(chamber(z,p)[1]*s)
    v,W,Z,_ = y
    P = v@W@linalg.lstsq(Z,N)[0]/linalg.norm(v)
    D = dF@N
    print('cosine',P@D/linalg.norm(P)/linalg.norm(D))
    g = wall(z)
    J = np.stack([(wall(z+1.e-6*u)-wall(z-1.e-6*u))/2.e-6 for u in N.T],axis=1)
    A = np.vstack((-J,D/linalg.norm(D),P/linalg.norm(P)))
    A = np.column_stack((A,np.r_[np.zeros(len(g)),1.,1.]))
    b = np.r_[g-.028,0.,0.]
    rad = .42/np.sqrt(len(D))
    ans = optimize.linprog(np.r_[np.zeros(len(D)),-1.],A,b,
                     bounds=[(-rad,rad)]*len(D)+[(0.,None)],method='highs')
    if not ans.success or ans.x[-1]<1.e-7:
        raise ArithmeticError(ans.message)
    x = ans.x[:-1]
    return N@x,-P@x,-D@x


def run():
    src = Path('experiments/devcloud/move-1453/20261222T223104Z-dc9a0da2.txt')
    line, = [v for v in src.read_text().splitlines() if v.startswith('end ')]
    a = np.array(json.loads(line[4:]))
    p,q = grids(9)
    p.base = q.base = 9
    z = solve(a,p)
    y = pressure(z,p)[0]
    data = fit(z,.001)
    for i in range(11):
        print('iter',i,*y[3][:8],np.exp(data[0]),*data[3],min(star(z)))
        if i==10:
            break
        dF = diff(z,data)
        if i==0:
            u = step(z,p,y,data,dF)[0]
            print('old trial min guard',*[min(star(z+h*u)) for h in 2.**(-np.arange(9))])
        try:
            u,P,D = guarded(z,p,y,dF)
        except ArithmeticError as exc:
            print('lpstop',exc)
            break
        for h in 2.**(-np.arange(10)):
            try:
                w = solve(z+h*u,p)
                m = pressure(w,p)[0]
                rp = (y[3][0]-m[3][0])/(h*P)
                if rp<.05 or m[3][1]<.1:
                    continue
                b = fit(w,.001)
                rd = (data[0]-b[0])/(h*D)
                if rd<.05:
                    continue
            except (ArithmeticError,ValueError):
                continue
            print('move',i,h,rp,rd)
            z,y,data=w,m,b
            break
        else:
            print('backtrack',i)
            break
    w = solve(z,q)
    print('end',json.dumps(w.tolist()))
    certify('end',json.dumps(w.tolist()))
    print('pressure',pressure(w,q)[0][3])
    a = fit(w,.001,384,400)
    print('fine',np.exp(a[0]),*a[3],linalg.norm(a[4]-a[5]@fit(w,.001)[2]))
    print('done')


if __name__=='__main__':
    run()
