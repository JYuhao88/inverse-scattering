"""Interior Robin equation for checking physical pressures on a torus.
Floating test of normalization, jump sign and layer conditioning.
"""
from pathlib import Path
import json
import numpy as np
from scipy import linalg as la, special
from torus_pair import normalized_layer, rule, incident, rms
import high_pair as hp

DIR = Path(__file__).resolve().parent/"devcloud"/"high-1409"


def operators(x,y,z2,steps):
    rho=x.real
    n=len(x)
    ii=np.diag_indices(n)
    h=abs(x[:,None]-x[None,:])**2
    D=2*((x[:,None]-x[None,:]).conj()*y[:,None]).real
    L=2*np.sqrt(rho[:,None]*rho[None,:])
    DL=.5*L*(y.real/rho)[:,None]
    den=np.sqrt(h+L*L)
    h1=h.copy()
    h1[ii]=1.
    # K is the mean derivative of the trace, target only.
    K=(special.ellipe(L**2/(h+L**2))/den*(DL-.5*L*D/h1)).astype(complex)
    K[ii]=DL[ii]/L[ii]-.5*(z2/y).real
    s,w=rule(steps)
    for t,b in zip(s,w):
        r=np.sqrt(h+L**2*t)
        v=np.expm1(1j*r)
        g=(1j*r*(v+1)-v)/(2*r**3)
        K+=b*(DL*v/r+L*g*(D+2*L*DL*t))
    a=np.arange(n)
    chord=abs(np.expm1(2j*np.pi*a/n))
    chord[0]=1
    k=abs(np.fft.fftfreq(n)*n)
    freq=-.5/np.maximum(k,1.)
    freq[0]=0.
    C=(np.log(chord)-np.fft.fft(freq).real)[(a[:,None]-a)%n]
    dC=np.zeros_like(h)
    for j in range(steps//2):
        t=np.pi*(j+.5)/steps
        c,s=np.cos(t),np.sin(t)**2
        u=np.sqrt(h)*c
        root=np.sqrt(1+h*s/L**2)
        dC-=D*c*c*np.sinc(u/np.pi)/root
        dC-=np.cos(u)/root*s/(L**2+h*s)*(D-2*h*DL/L)
    K+=C*dC/steps
    S=normalized_layer(x,x,steps,abs(y))
    return S,.5*np.eye(n)+K/n

def verify(z,n,steps,verbose=True):
    x,y,_,_=hp.coordinates(z,[0.,1.],n)
    k=np.fft.fftfreq(n)*n
    Z=np.fft.ifft(np.fft.fft(y)*k,axis=1)
    qs=[]
    rows=[]
    for i in range(2):
        S,K=operators(x[i],y[i],Z[i],steps)
        q=incident(x[i])
        p=(.5*y[i].real/x[i].real+1j*y[i].imag)*q
        a=la.solve(S,q)
        A=K-1j*S
        b=la.solve(A,p-1j*q)
        rows.append((np.linalg.cond(S),np.linalg.cond(A),la.norm(a-b)/la.norm(b),
                     la.norm(K@a-p)/la.norm(p),la.norm(S@b-q)/la.norm(q)))
        qs.append(b)
    M,Mx,Mz=normalized_layer(x[1],x[0],steps)
    U=incident(x[1])-M@qs[0]
    u=(.5*y[1].real/x[1].real+1j*y[1].imag)*incident(x[1])
    dU=u-(y[1].real[:,None]*Mx+y[1].imag[:,None]*Mz)@qs[0]
    val=rms(U/np.sqrt(x[1].real))
    deriv=la.norm(dU-qs[1])/la.norm(qs[1])
    if verbose:
        for i,row in enumerate(rows):
            print("jump",i,n,*["%.8g"%v for v in row])
        print("actual",n,val,max(abs(U)/np.sqrt(x[1].real)),deriv,flush=True)
    return qs,val,deriv


def entries(label):
    path,=DIR.glob("*-"+label+".txt")
    for line in path.read_text().splitlines():
        if line.startswith("test "):
            row=line.split()[1:]
        elif line.startswith("end "):
            d=json.loads(line[4:])
            yield row,d["i"],np.asarray(d["z"])


if __name__=="__main__":
    import sys
    label=sys.argv[1] if len(sys.argv)>1 else "b3275835"
    for row,index,z in entries(label):
        print("endpoint",*row,"spectral",index+1)
        for n in (96,192):
            verify(z,n,n+48)
