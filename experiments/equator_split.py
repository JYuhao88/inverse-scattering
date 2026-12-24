"""Explicit pressure-null tangent and preliminary zero isolation."""
from equator_seed import *
for L in (5,7,9,11,15):
    runs=[(j,k) for j in range(1,L+1,2) for k in (0,1)]
    A=np.array([jets(*p) for p in runs]).T[[0,1,6,7]]
    r=np.linspace(a+.01,b-.01,4096)
    D=R(1,r)+1j*15/8*R(5,r)
    W=np.array([(val(j,k,0,r)/D).imag for j,k in runs]).T/((r-a)*(r-b))[:,None]**2
    V=np.r_[-np.linalg.solve(A[:,:4],A[:,4:]),np.eye(len(runs)-4)]
    if L==5:
        print('V',V,flush=True)
    for j,u in enumerate(V.T):
        y=W@u
        Q=r[:-1][y[:-1]*y[1:]<0]
        if L==5 or j>=len(runs)-6:print('split',L,j,len(Q),Q,'range',y[0],y[-1],flush=True)
