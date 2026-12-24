"""Check mesh drift and the two-boundary sign test on selected actual fits."""
from argparse import Namespace
import json
import numpy as np
from scipy import linalg as la, special
import high_pair as hp
from high_jump import DIR,operators
from joint_torus import beams
from spectral_chart import modes
from torus_pair import normalized_layer


def points():
    path,=DIR.glob("*-9f98c04e.txt")
    for line in path.read_text().splitlines():
        if line.startswith("test "):
            e,k=[float(v) for v in line.split()[1:]]
        elif line.startswith("mix ") and (k==.0003 or k==3 or k==.003):
            d=json.loads(line[4:])
            yield int(e),k,np.array(d["z"]),np.array(d["c"])@np.array([1,1j])


def count(q):
    angles=np.pi*np.arange(360)/360
    vals=(q[:,None]*np.exp(-1j*angles[:,None])).real
    return (np.signbit(vals)!=np.signbit(np.roll(vals,1,axis=2))).sum(axis=2)


def read(z,c,n):
    x,y,_,_=hp.coordinates(z,[0.,1.],n)
    k=np.fft.fftfreq(n)*n
    zz=np.fft.ifft(np.fft.fft(y)*k,axis=1)
    t=np.r_[1.,np.linspace(.2,.9,13)]
    q=[]
    w=np.column_stack((np.eye(14)[:,0],np.r_[1.,c[2:]]))
    for i in (0,1):
        S,K=operators(x[i],y[i],zz[i],n+40)
        a,b,e=beams(x[i],t)
        y0=y[i,:,None]
        rhs=(b*y0.real+e*y0.imag-1j*a)@w
        q.append(la.solve(K-1j*S,rhs))
    U=(a@w-normalized_layer(x[1],x[0],n+40)[0]@q[0])/np.sqrt(x[1].real[:,None])
    print("truth",n,*la.norm(U,axis=0)/np.sqrt(n))
    j=modes(z)
    C=z[3::2]+1j*z[4::2]
    area=z[2]**2*np.expm1(2*z[1])+np.sum((1+j)*abs(C)**2*np.exp(-2*z[1]*np.maximum(j,0))*np.expm1(2*z[1]*(1+j)))
    bound=area*(1+.25/hp.star(z,z[1],1)[1]**2)/special.jn_zeros(0,1)[0]**2
    for i in (0,1):
        B=np.stack((q[0][:,i],q[1][:,i]))
        a,b=count(B)
        M=max(1+max(a.max(),b.max())/2,(a+b).max()/2)
        v=B/np.sqrt(abs(y))
        v/=la.norm(v,axis=1)[:,None]
        v=v.ravel()
        sigma=la.svdvals(np.column_stack((v.real,v.imag)))
        print("sign",i,bound,a.min(),a.max(),b.min(),b.max(),M,sigma[1]/sigma[0],flush=True)


def spectrum(z,e):
    i={0:1,2:9,3:16}[e]
    m=11 if e!=3 else 12
    for l,h,n in [(10,m,72),(16,m+6,128),(20,m+12,176)]:
        p=Namespace(l=l,m=h,n=n,steps=144,i=i,both=True,inner=False)
        ev=la.eigvalsh(hp.radial(z,p)[0],subset_by_index=(i-1,i+2))
        print("spectrum",l,h,n,*ev,flush=True)


if __name__=="__main__":
    for e,k,z,c in points():
        print("test",e,k)
        read(z,c,192)
        if e==3 or k==.0003:
            spectrum(z,e)
