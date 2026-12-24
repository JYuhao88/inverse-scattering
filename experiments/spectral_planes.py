"""Try matching both real pressure subspaces in the surface-area metric."""
import argparse
import json
import numpy as np
from scipy import linalg as la
import spectral_torus as st
from spectral_chart import coords, star, base_scale, base_start, map_to_double
from outer_layer import outer_pressure


def projector(A,dA):
    B = la.pinv(A)
    P = A@B
    H = np.einsum('ijk,jl->ilk',dA,B,optimize=True)
    # Keep the projection in factored form.
    R = H.reshape(len(A),-1)
    H = (R-A@(B@R)).reshape(H.shape)
    return P,H+H.transpose(1,0,2)


def evaluated(z,p):
    b,T,G,dG,F,val,X = st.eblock(z,p,True)
    x,y,dx,dy = [v[0] for v in st.coordinates(z,[1.],p.n)]
    q,dq,cond,err = outer_pressure(x,y,dx,dy,p.steps)
    A = np.column_stack((q.real,q.imag))
    dA = np.stack([dq.real,dq.imag],axis=1)
    # dS = 2*pi*rho*|y| dtheta and q includes sqrt(rho)*|y|.
    w = 1/np.sqrt(abs(y))
    dw = -.5*w[:,None]*(dy/y[:,None]).real
    dA = w[:,None,None]*dA+A[:,:,None]*dw[:,None,:]
    dG = w[:,None,None]*dG+G[:,:,None]*dw[:,None,:]
    A = w[:,None]*A
    G = w[:,None]*G
    P,dP = projector(A,dA)
    S,dS = projector(G,dG)
    r = ((S-P)*.5).ravel()
    J = ((dS-dP)*.5).reshape(-1,len(z))
    c = la.lstsq(G,w*q)[0]
    amp = la.svdvals(np.column_stack([c.real,c.imag]))
    wind,jump = st.winding(F@c)
    cosine = la.svdvals(la.orth(G).T@la.orth(A))
    rel = la.norm(w*q-G@c)/la.norm(w*q)
    vals = [*val, cond, err, rel, amp[1]/amp[0], wind, jump, *st.guard(z,z[1]),*cosine]
    return b,T,r,J,vals


def experiment(width,label,i,circle,stretch,limit):
    st.coordinates = lambda z,s,n: coords(z,s,n,width)
    st.guard = lambda z,e: star(z,e,width)
    st.scales = lambda z: base_scale(z)*np.r_[1.,1.,1.,np.full(len(z)-3,stretch)]
    p = argparse.Namespace(n=64,steps=96,l=10,m=9)
    z = base_start(label,i)
    z /= map_to_double(z,width)[1]
    if circle:
        z[3:] = 0.
    z = st.correct(z,p)
    print("plane",width,label,i,circle,stretch)
    if z is None:
        print("bad seed")
        return
    t = .45
    for j in range(limit+1):
        b,T,r,J,vals = evaluated(z,p)
        if j==0:
            v = st.scales(z)*np.random.default_rng(1408).normal(size=len(z))
            h = 1.e-5
            diff = (evaluated(z+h*v,p)[2]-evaluated(z-h*v,p)[2])/(2*h)
            print("derivative",la.norm(diff-J@v)/la.norm(J@v))
        scale = st.scales(z)
        N = scale[:,None]*la.null_space(T*scale)
        Y = J@N
        g = Y.T@r
        val = la.norm(r)
        if j==0 or j%5==0:
            print("q",j,*["%.7g"%x for x in (val,*vals[6:],la.norm(g),t)])
        if j==limit or la.norm(g)<1.e-9:
            break
        u,s,vh = la.svd(Y,full_matrices=False)
        while t>1e-5:
            reg = 1e-5
            while True:
                dz = -vh.T@((u.T@r)*s/(s*s+reg))
                if la.norm(dz)<=t:
                    break
                reg *= 3.
            y = st.correct(z+N@dz,p)
            if y is not None:
                new = evaluated(y,p)
                if new[4][4]<1.e5 and la.norm(new[2]) < val-1e-11:
                    z = y
                    t = min(.8,t*1.35)
                    break
            t *= .5
        else:
            break
    print("final",j,val,*vals)
    print("end",json.dumps(dict(z=z.tolist())))
    fine = argparse.Namespace(l=16,m=14,n=100,steps=144)
    y = st.correct(z,fine)
    if y is not None:
        b,T,r,J,vals = evaluated(y,fine)
        print("fine",la.norm(r),*vals)
    else:
        print("fine correction failed")


if __name__ == "__main__":
    for row in [(1,"718767b2",0,False,1.), (1,"4832c34a",4,True,.6),
                (2,"4832c34a",0,True,.6), (1,"4832c34a",0,True,.6)]:
        experiment(*row,30)
