"""Compare the physical annulus with the optional doubled chart.

Reuses the same eigenspace optimizer in a rescaled coordinate chart.
"""
import argparse
import numpy as np
import spectral_torus as st
from spectral_torus import order

base_coords = st.coordinates
base_start = st.start
base_scale = st.scales


def modes(z):
    d = order(z)
    return np.r_[np.arange(-d,-1),np.arange(1,d+1)]


def map_to_double(z, width):
    a = np.r_[np.zeros(3),np.repeat((2-width)*np.maximum(modes(z),0),2)]
    factor = np.exp(z[1]*a)
    y = z*factor
    return y, factor, a*y


def coords(z,s,n,width):
    y,f,dl = map_to_double(z,width)
    x,v,dx,dv = base_coords(y,s,n)
    for d in (dx,dv):
        a = d@dl
        d *= f
        d[:,:,1] += a
    return x,v,dx,dv


def star(z,ell,width):
    j = modes(z)
    c = z[3::2]+1j*z[4::2]
    n = 256
    t = 2j*np.pi*np.arange(n)/n
    vals = []
    dr = []
    for b in (0,width):
        a = c*np.exp(ell*(b*j-width*np.maximum(j,0)))
        E = np.exp(t[:,None]*j)
        X = z[2]+E@a
        L = z[2]+E@((j+1)*a)
        # Half mesh spacing times a uniform derivative bound.
        slope = np.pi/n*abs(j)@abs(a)
        vel = np.pi/n*abs(j)@abs((1+j)*a)
        r = min(X.real)-slope
        normx = z[2]+abs(a).sum()
        norml = z[2]+abs((j+1)*a).sum()
        dot = min((L*X.conj()).real)-normx*vel-norml*slope
        vals += [r,dot/max(normx,.01)]
        dr += [z[0]+np.exp(b*ell)*(min((np.exp(t)*X).real)-np.pi/n*norml)]
    return min(vals),min(dr)


def case(width, label, index, circle, stretch, limit):
    st.coordinates = lambda z,s,n: coords(z,s,n,width)
    st.guard = lambda z,e: star(z,e,width)
    st.scales = lambda z: base_scale(z)*np.r_[1.,1.,1.,np.full(len(z)-3,stretch)]
    def prepare(s,i):
        z = base_start(s,i)
        z /= map_to_double(z,width)[1]
        return z
    st.start = prepare
    print("width",width, "stretch", stretch)
    p = argparse.Namespace(source=label,index=index,n=64,steps=96,l=9,m=8,
                           circle=circle,test=True,limit=limit,radius=.32)
    st.go(p)


if __name__ == "__main__":
    for width, label, i, circle, stretch in [
        (2,"718767b2",0,False,1.),
        (1,"718767b2",0,False,1.),
        (1,"4832c34a",4,True,.6),
        (2,"4832c34a",0,True,.6),
        (1,"4832c34a",0,True,.6),
    ]:
        case(width,label,i,circle,stretch,35)
