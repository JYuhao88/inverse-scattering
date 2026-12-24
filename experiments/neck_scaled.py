"""Scaled axial double-zero search on sheared elliptical solid tori. Floating only."""
from neck_pole import *


def find(j, v):
    def f(v):
        a=axial(v,44,32)
        return a[:2].copy().view(float)/np.hypot(abs(a[2]),.03)
    w=optimize.least_squares(f,v,bounds=([1.6,.8,.8,-16,-4.],[16,8,9,16,4.]),
                             max_nfev=65,gtol=5.e-10)
    a=axial(w.x,96,72,True)
    print('fit',j,la.norm(w.fun),la.norm(a[:2]),'v',w.x.tolist(),
          'smin',la.svdvals(w.jac)[-1],'d2',abs(a[2]),'phase',np.imag(a[3]/a[2]),flush=True)


def start():
    rng=np.random.default_rng(1501)
    seeds=[]
    for j in range(640):
        v=np.r_[rng.uniform(2.,12),rng.uniform(1.,6),rng.uniform(1.,6),0.,rng.uniform(-3.,3.)]
        x,q,_=response(v,44,32)
        y=np.arange(-12.,12.,.16)
        a=pole(x,q,y)[:,:,0]
        score=la.norm(a[:,:2],axis=1)/np.hypot(abs(a[:,2]),.03)
        i=score.argmin()
        v[3]=y[i]
        seeds.append((score[i],j,v))
    from concurrent.futures import ProcessPoolExecutor
    with ProcessPoolExecutor(4) as pool:
        jobs=[pool.submit(find,j,v) for s,j,v in sorted(seeds)[:36]]
        for job in jobs:
            job.result()


if __name__=='__main__':
    start()
