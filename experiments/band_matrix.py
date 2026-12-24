"""Discrete layer derivative, two-objective restart. Remote, exploratory."""
from band_triple import fit, chamber, scaling, pressure, solve, grids, star, certify
from spectral_torus import coordinates
from torus_pair import normalized_layer, rule
from joint_torus import response, beams
from cross_tangent import grid
from scipy import special, optimize, linalg
from pathlib import Path
import numpy as np
import json


def layer_diff(x, steps):
    # Returns coefficients of dS with respect to the two coordinates
    # of the observation point. The source coefficients are transposes.
    # Differentiate the diagonal speed separately.
    n = len(x)
    a = x.real[:, None]
    p, q = a-a.T, x.imag[:, None]-x.imag[None, :]
    H = p*p+q*q
    L = 2*np.sqrt(a*a.T)
    i = np.arange(n)
    b = L**2/(H+L**2)
    e = np.sqrt(b)*special.ellipe(b)
    Dh = -.5*e/np.where(H==0, 1., H)
    Dl = e.copy()
    Dh[i,i], Dl[i,i] = 0., 1.
    Dh, Dl = Dh.astype(complex), Dl.astype(complex)
    for t,w in zip(*rule(steps)):
        r = np.sqrt(H+L**2*t)
        u = np.expm1(1j*r)
        d = w*L*(1j*r*(u+1)-u)/(2*r**3)
        Dh += d
        Dl += w*L*u/r+2*t*L**2*d
    chord = abs(-np.expm1(2j*np.pi*i/n))
    chord[0] = 1.
    series = -.5/np.maximum(1.,abs(np.fft.fftfreq(n)*n))
    series[0] = 0.
    corr = (np.log(chord)-np.fft.fft(series).real)[(i[:,None]-i[None,:])%n]
    for j in range(steps//2):
        theta = np.pi*(j+.5)/steps
        c, t = np.cos(theta), np.sin(theta)**2/L**2
        u = np.sqrt(H)*c
        v = 1./np.sqrt(1+H*t)
        Cv = np.cos(u)*v**3
        Dh -= (c*c*np.sinc(u/np.pi)*v+t*Cv)*corr/steps
        Dl += 2*H*t*Cv*corr/steps
    return (2*p*Dh+.5*Dl/a)/n, 2*q*Dh/n


def diff(z, data, n=144, steps=220):
    f,g,c,items,p,A=data
    t = np.r_[1., .5+.35*np.cos(np.pi*np.arange(161)/160)]
    Z = z.copy()
    Z[1] = 0.
    out = response(Z,z[1],t,n,steps)
    (x,y),(a,b),(dx,dy),(da,db) = coordinates(z,[0.,1.],n)
    Sr,Sz = layer_diff(x,steps)
    _,Tr,Tz = normalized_layer(x,y,steps)
    B,Br,Bz = beams(x,t)
    weight = np.sqrt(abs(b)/n)/items[-1]

    def derivative(u):
        q = out['q']@u
        dS = ((Sr@q)[:,None]*dx.real+(Sz@q)[:,None]*dx.imag
                + Sr.T@(q[:,None]*dx.real)+Sz.T@(q[:,None]*dx.imag)
                - q[:,None]*(da/a[:,None]).real/n)
        dq = out['solve']((Br@u)[:,None]*dx.real+(Bz@u)[:,None]*dx.imag-dS)
        dV = ((out['gr']@u)[:,None]*dy.real+(out['gz']@u)[:,None]*dy.imag
              -Tr.T@(q[:,None]*dx.real)-Tz.T@(q[:,None]*dx.imag)-out['Y']@dq)
        return (dV+.5*(out['V']@u)[:,None]*(db/b[:,None]).real)*weight[:,None]

    r = p-A@c
    first=np.zeros_like(t)
    first[0]=1.
    tau=(linalg.svdvals(A)[0]/items[3])**2
    return (r.conj()@derivative(np.r_[1.,-c])-.001**2*p.conj()@derivative(first)).real/(tau*linalg.norm(c)**2)


def step(z,p,y,data,dF):
    v,W,Z,_=y
    s=scaling(z)
    T=chamber(z,p)[1]
    N=s[:,None]*linalg.null_space(T*s)
    P=v@W@linalg.lstsq(Z,N)[0]/linalg.norm(v)
    D=dF@N
    print('grad',linalg.norm(P),linalg.norm(D),P@D/linalg.norm(P)/linalg.norm(D),
          linalg.norm(D-data[1]@N)/linalg.norm(D))
    h=grid(z)
    J=np.stack([(grid(z+1.e-5*u)-grid(z-1.e-5*u))/2.e-5 for u in N.T],axis=1)
    # The zero vector is feasible. Use a box inside the radius-.42 ball.
    A=np.vstack((-J,D/linalg.norm(D),P/linalg.norm(P)))
    A=np.column_stack((A,np.r_[np.zeros(len(h)),1.,1.]))
    b=np.r_[h-.90*np.minimum(.055,h),0.,0.]
    rad=.42/np.sqrt(len(D))
    ans=optimize.linprog(np.r_[np.zeros(len(D)),-1.],A,b,
            bounds=[(-rad,rad)]*len(D)+[(0.,None)], method='highs')
    if not ans.success or ans.x[-1]<1.e-7:
        raise ArithmeticError(ans.message)
    d=ans.x[:-1]
    return N@d,-P@d,-D@d


def run():
    src=Path('experiments/devcloud/move-1453/20261222T222718Z-c44da186.txt')
    line,=[v for v in src.read_text().splitlines() if v.startswith('point final ')]
    a=np.array(json.loads(line.split(' ',2)[2]))
    p,q=grids(9)
    p.base=q.base=9
    z=solve(a,p)
    y=pressure(z,p)[0]
    data=fit(z,.001)
    for i in range(19):
        print('iter',i,*y[3][:8],np.exp(data[0]),*data[3],min(star(z)))
        if i==18:
            break
        dF=diff(z,data)
        try:
            u,P,D=step(z,p,y,data,dF)
        except ArithmeticError as exc:
            print('lpstop',exc)
            break
        if i%6==0:
            h=1.e-4
            fd=(fit(z-h*u,.001)[0]-fit(z+h*u,.001)[0])/(2*h)
            print('check',i,D,fd,-data[1]@u,fd/D-1)
        for h in 2.**(-np.arange(9)):
            try:
                w=solve(z+h*u,p)
                m=pressure(w,p)[0]
                rp=(y[3][0]-m[3][0])/(h*P)
                if rp<.05 or m[3][1]<.1:
                    continue
                b=fit(w,.001)
                rd=(data[0]-b[0])/(h*D)
                if rd<.05:
                    continue
            except (ArithmeticError,ValueError):
                continue
            print('move',i,h,rp,rd)
            z,y,data=w,m,b
            break
        else:
            print('backtrack',i)
            break
    w=solve(z,q)
    print('end',json.dumps(w.tolist()))
    certify('end',json.dumps(w.tolist()))
    print('pressure',pressure(w,q)[0][3])
    a=fit(w,.001,384,400)
    print('fine',np.exp(a[0]),*a[3],linalg.norm(a[4]-a[5]@fit(w,.001)[2]))
    print('done')


if __name__=='__main__':
    run()
