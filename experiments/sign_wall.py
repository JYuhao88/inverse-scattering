"""One-wall pressure tests against the whole second Dirichlet eigenspace class.
Floating reconnaissance, DevCloud only. Independent of the unknown other wall.
"""
import numpy as np
from scipy.spatial import ConvexHull
from scipy.linalg import lstsq
from torus_pair import normalized_layer


def dual(R,a,r=2.1,m=40,k=9,N=128,steps=140):
    t=2*np.pi*np.arange(m)/m
    y=R+a*np.exp(2j*np.pi*np.arange(N)/N)
    x=R+r*np.exp(1j*t)
    # Normalization: V=sqrt(rho/R)U, q=sqrt(rho/R) |y'| du/dn.
    K=normalized_layer(x,y,steps)[0]*N
    b=np.exp(1j*x.imag)*np.sqrt(x.real/R)
    A=np.fft.fft(K)/N
    d=np.arange(-k,k+1)
    # columns synthesize exp(i*d*theta), moment q[-d]
    w=abs(np.fft.fftfreq(N)*N)
    w[w<1]=1
    C=A.T
    D=np.eye(N)[:,d%N]
    X=lstsq(C*w[:,None]**2,D*w[:,None]**2,cond=1e-14)[0]
    res=np.sum(w[:,None]**2*abs(C@X-D),axis=0)
    return X,b@X,res


def diagnose(R,a,r=2.1,m=40,k=9):
    X,p,res=dual(R,a,r,m,k)
    # If h(theta)=Re(exp(i beta) q(theta)) has at most two sign changes,
    # there is a nonzero affine separator c such that c*h>=0.
    # Test this against positive translates of (1+cos t)^(k-1).
    t=2*np.pi*np.arange(160)/160
    w=(1+np.cos(t))**(k-1)
    w=w/w.mean()
    g=np.fft.fft(w)/len(t)
    j=np.arange(-k+1,k)
    H=g[j][None,:]*np.exp(-1j*t[:,None]*j)
    best=[-1.]
    for z in np.exp(1j*np.pi*np.arange(48)/48):
        h=(z*p+np.conj(z*p[::-1]))/2
        B=H@np.column_stack((h[k+j],(h[k+j+1]+h[k+j-1])/2,
                                    (h[k+j+1]-h[k+j-1])/(2j)))
        hull=ConvexHull(B.real)
        rad=min(-hull.equations[:,-1])
        if rad>best[0]:
            best=[float(rad),float(np.angle(z)),float(np.max(abs(B.imag)))]
    print('row',R,a,r,m,k,*best,float(max(res)),float(np.max(np.sum(abs(X),axis=0))),
          float(max(abs(p[k-1:k+2]))),flush=True)


if __name__=='__main__':
    for R in (5.,7.,10.,13.,18.,25.,40.):
        diagnose(R,3.8317)
    for a in (1.,1.5,2.,2.5,3.,3.5,4.,4.5,5.,6.,7.):
        diagnose(14.,a,a*.52)
    for k in (4,5,6,7,8,10,12):
        diagnose(14.,3.8317,2.,48,k)
    print('complete')
