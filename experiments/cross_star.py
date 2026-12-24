"""Continue from descent receipt past the triangle inequality test, remotely."""
from cross_descent import stepdir, guard
from cross_impedance import (np, linalg, modes, grids, project, evaluate, report,
                             check, json, scale, margin)
from pathlib import Path


def star(z):
    m=modes(z)
    b=z[3::2]+1j*z[4::2]
    k=np.r_[1,m]
    lower=[]
    for t in [0,2]:
        e=np.r_[z[2],b*np.exp(z[1]*(t*(m-1)-2*np.maximum(m-1,0)))]
        d=abs(k-1)
        nu=abs(k)
        w=abs(e)
        fmt=[w.sum(),d@w,(d*d)@w]
        gp=[nu@w,(d*nu)@w,(d*d*nu)@w]
        bound=fmt[0]*gp[2]+2*fmt[1]*gp[1]+fmt[2]*gp[0]
        n=1024
        v=np.zeros(n,dtype=complex)
        v[k-1]=e
        h=np.fft.fft(v)
        v[k-1]=k*e
        f=np.fft.fft(v)
        lower.extend([z[2]-abs(e[1:]).sum(),z[0]-np.exp(t*z[1])*fmt[0],
                      (h.conj()*f).real.min()-.5*(np.pi/n)**2*bound])
    return np.array(lower)


def run(tag,z):
    p,q=grids(2*int(tag[0])-1+int(tag[1]))
    z=project(z,p)
    y=evaluate(z,p)
    report('start',tag,y)
    print('star',tag,*star(z),*margin(z)[:2],flush=True)
    for j in range(16):
        a,pred,grad=stepdir(y,z)
        for h in 2.**(-np.arange(10)):
            if min(star(z+h*a))<.04:
                continue
            try:
                w=project(z+h*a,p)
                if min(star(w))<.04:
                    continue
                yy=evaluate(w,p)
            except (ArithmeticError,ValueError):
                continue
            if yy[3][4]>.04 and yy[3][5]>.00015 and (
                    y[3][0]**2-yy[3][0]**2>.08*pred*h):
                z,y=w,yy
                report('iter',tag,y)
                print('step',tag,j+1,h,pred,grad,*star(z),guard(z)[0],flush=True)
                break
        else:
            print('stopped',tag,j,pred,grad,*star(z),flush=True)
            break
    print('point',tag,json.dumps(z.tolist()),flush=True)
    print('diff',tag,check(z,p,y))
    report('frozen',tag,evaluate(z,q))
    w=project(z,q)
    print('shift',tag,linalg.norm(w-z),*star(w),guard(w)[0],flush=True)
    report('refine',tag,evaluate(w,q))
    print('finepoint',tag,json.dumps(w.tolist()),flush=True)


if __name__=='__main__':
    print('key tag err trace inner impedance ratio gap projection defect condS condJ shape rho jac grad R ell a')
    data=Path('experiments/devcloud/descent-1449/20261222T203313Z-5c6408df.txt').read_text().splitlines()
    seeds={row.split()[1]:json.loads(row.split(' ',2)[2]) for row in data if row.startswith('point ')}
    for tag in ['61a','50b','51a','41a']:
        try:
            run(tag,np.array(seeds[tag]))
        except (ArithmeticError,ValueError) as ex:
            print('aborted',tag,ex,flush=True)
    print('done')
