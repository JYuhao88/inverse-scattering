"""Independent pressure tests of points projected onto a meridian Ritz cluster."""
import json
from pathlib import Path
from argparse import Namespace
import numpy as np
from numpy import sqrt, pi
from scipy import linalg as la
import spectral_torus as st
from spectral_chart import star, coords
from torus_pair import normalized_layer, rms, incident
from outer_layer import outer_pressure

LOG = Path(__file__).resolve().parent/"devcloud"/"fit-1408"


def endpoints():
    path, = LOG.glob("*-71cbe2b7.txt")
    width = None
    for line in path.read_text().splitlines():
        if line.startswith("width "):
            width = int(line.split()[1])
        if line.startswith("end "):
            yield width,np.asarray(json.loads(line[4:])["z"])


def evaluate(z, p, width):
    st.coordinates = lambda z,s,n: coords(z,s,n,width)
    st.guard = lambda z,e: star(z,e,width)
    # Use the same stretched metric as the original search for the correction.
    st.scales = lambda z: original(z)*np.r_[1.,1.,1.,np.full(len(z)-3,p.stretch)]
    z1 = st.correct(z,p)
    if z1 is None:
        print("correction failed")
        return
    print("change", la.norm(z1-z), "geometry", *st.guard(z1,z1[1]))
    z = z1
    b,T,G,_,F,val,X = st.eblock(z,p,True)
    x, y, dx, dy = [v[0] for v in st.coordinates(z,[1.],p.n)]
    g,_,cs,_ = outer_pressure(x,y,dx,dy,p.steps)
    c = la.lstsq(G,g)[0]
    def second(v):
        a = la.svdvals(np.column_stack((v.real, v.imag)))
        return a[1]/la.norm(a)
    print("angles",rms(g-G@c)/rms(g),second(g),second(G@c),second(F@c),cs)
    # Compare pressure reconstructed with a harmonic test function to the
    # derivative of the sine basis, retaining all angular grid frequencies.
    s,w,Y,r,f,d0,d1 = st.basis(p.l,p.m,p.n)
    u,d,_,_ = st.coordinates(z,s,p.n)
    ell = z[1]
    mass = abs(d)**2
    B = mass*(1+.25/u.real**2)
    q = X.reshape(p.l,2*p.m+1,2)
    h = pi*np.arange(1,p.l+1)
    t = pi*2*np.arange(p.n)/p.n
    m = np.arange(1,p.m+1)
    phi = t[:,None]*m
    trig = np.column_stack([np.ones(p.n),sqrt(2)*np.cos(phi),sqrt(2)*np.sin(phi)])
    dtrig = np.column_stack([np.zeros(p.n),-sqrt(2)*m*np.sin(phi),sqrt(2)*m*np.cos(phi)])
    V = (Y@X).reshape(len(s),p.n,2)
    du = np.einsum("ij,kl,jla->ika",sqrt(2)*h*np.cos(s[:,None]*h)/ell,trig,q,optimize=True)
    dt = np.einsum("ij,kl,jla->ika",sqrt(2)*np.sin(s[:,None]*h),dtrig,q,optimize=True)
    Vy = (du*d.imag[:,:,None]+dt*d.real[:,:,None])/mass[:,:,None]
    k = abs(np.fft.fftfreq(p.n)*p.n)
    lift = np.full((len(s),p.n),0.)
    lift[:,0] = s
    lift[:,1:] = np.sinh(s[:,None]*ell*k[1:])/np.sinh(ell*k[1:])
    G2 = -np.fft.ifft(np.einsum("ij,ijk->jk",lift*ell*w.reshape(len(s),-1)*p.n,
                         np.fft.fft(V*B[:,:,None],axis=1)),axis=0).real
    print("pressure check",la.norm(G-G2)/la.norm(G2),la.norm(G2@la.lstsq(G2,g)[0]-g)/la.norm(g))
    # Integration measure for half densities is |w F'|^2 du dtheta.
    H = np.empty_like(V,dtype=complex)
    for j in range(len(s)):
        S = normalized_layer(u[j],x,p.steps,abs(y),offset_t=ell*(1-s[j]))
        H[j] = S@G2
    W = (ell*mass*w.reshape(len(s),-1)).ravel()
    U = V.reshape(-1,2)
    H = H.reshape(-1,2)
    E = Vy.reshape(-1,2)
    A = U.T@(W[:,None]*U)
    inv = la.inv(la.cholesky(A,lower=False))
    Z = inv.T@((U-1j*E).T@(W[:,None]*H))@inv
    R = (sqrt(W)[:,None]*(H-U))@inv
    rhs = incident(u.ravel())
    f = la.lstsq(sqrt(W)[:,None]*H,sqrt(W)*rhs)[0]
    werr = la.norm(sqrt(W)*(H@f-rhs))/la.norm(sqrt(W)*rhs)
    print("matrix",*la.svdvals(Z), "R",*la.svdvals(R), "room", werr,
          "projderiv", la.norm(inv.T@(U.T@(W[:,None]*E))@inv))
    xi = z[0]+.1*(x[::4]-z[0])
    print("interior",rms(normalized_layer(xi,x,p.steps)[0]@g-incident(xi))/rms(incident(xi)))


if __name__ == "__main__":
    original = st.scales
    for i,(width,z) in enumerate(endpoints()):
        for l,m,n,steps in [(10,9,64,96),(16,14,100,144)]:
            print("case", i,width,l,m,n,steps)
            evaluate(z,Namespace(l=l,m=m,n=n,steps=steps,stretch=1 if i<2 else .6),width)
