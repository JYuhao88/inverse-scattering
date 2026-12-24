"""Search only. Independently certify each selected kernel before use."""
import math
import numpy as np
from scipy.optimize import linprog
from yukawa_probe_1539 import costs

r = np.r_[np.arange(0.005, 6.001, 0.025), np.arange(6.1, 20, 0.1)]
L = np.arange(0.5, 4.01, 0.125)
omega = np.arange(0.25, 3.51, 0.125)
g = np.maximum(1-r[:, None]/L, 0)
w = r[:, None]*omega
j0 = np.sin(w)/w
j1 = (np.cos(w)-j0)/r[:, None]
j2 = -(omega**2)*j0-2*j1/r[:, None]
funcs = [(g**2,j0), (-2*g/L,j1), (2*(g>0)/L**2,j2)]
N = len(L)+len(omega)
base = np.vstack([np.column_stack([m,n,-n[:,6],-np.tile(np.eye(3)[i], (len(r), 1))])
                  for i,(m,n) in enumerate(funcs)])
neg = base.copy()
neg[:,:N+1] *= -1
A = np.vstack([base, neg])
aeq = np.r_[2/L, np.zeros(len(omega)+4)][None,:]


def search(nu, cap, pos):
    s, m, p = costs(cap, nu)
    ta = math.sqrt(p*(p+cap))/(math.pi*2**(1/3))
    v = np.exp(-nu*r)
    f = (v-np.cos(r))/r
    fp = (-nu*v+np.sin(r)-f)/r
    fpp = (nu**2*v+np.cos(r)-2*fp)/r
    rhs = np.r_[f,fp,fpp]
    b = np.r_[-rhs,rhs]
    alpha, theta = 0.1, 0.45
    best = (100,)
    for i in range(8):
        cs, sn = math.cos(theta), math.sin(theta)
        cost = np.r_[np.zeros(N),ta*alpha/math.hypot(1,alpha),
                     s*cs**2, 2*math.sqrt(s*m)*cs*sn, m*sn**2]
        bounds = [(0, None)]*N+[(0,0 if not pos else 0.9)]+[(0,None)]*3
        sol = linprog(cost,A,b,aeq,[(1+nu**2)/2],bounds=bounds,method='highs')
        if not sol.success:
            raise ValueError(sol.message)
        coeff = sol.x
        a, d0,d1,d2=coeff[-4:]
        l = (s*d0+m*d2+math.hypot(s*d0-m*d2,2*math.sqrt(s*m)*d1))/2
        ret = (l+ta*math.hypot(1,a), nu, l, a, d0,d1,d2, i)
        if ret < best:
            best, arg = ret, coeff
        alpha,theta=0.6*alpha+0.4*a,0.65*theta+0.35*math.atan2(2*math.sqrt(s*m)*d1,s*d0-m*d2)/2
    return best,arg


if __name__ == "__main__":
    for pos in (False, True):
        print("using imaginary term", pos, flush=True)
        opts = []
        for nu in (0.4,0.5,0.6,0.7,0.8,0.9,1.0):
            best,arg = search(nu,0.8,pos)
            print("cost,nu,lambda,alpha,a,b,d,iteration",*(round(x,6) for x in best),flush=True)
            opts.append((best,arg))
        best,arg = min(opts, key=lambda z: z[0])
        print('Best profile',best)
        print("caps",[(float(w), a) for w,a in zip(L,arg) if a>1e-6])
        print("sinc",[(float(w), a) for w,a in zip(omega,arg[len(L):]) if a>1e-6],flush=True)
