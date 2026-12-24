"""Two planar free walls. Phase slaving, outgoing Hankel expansion, complex dark nodes.
Floating point exploration only. Use experiments/run_remote.py from the repository root.
"""
import os
for name in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[name] = "1"
import numpy as np
import scipy.linalg as la
from scipy.special import jn_zeros, hankel1

a, b = jn_zeros(1, 2)

def row(*data):
    print(*[v if isinstance(v, str) else "%.9g" % v for v in data], flush=True)

class Model:
    def __init__(self, N, L):
        self.N, self.L = N, L
        self.M = M = N//2
        self.K = K = 2*L + 1
        self.h = h = np.arange(-L, L+1)
        self.m = 1 + h
        self.psi = p = np.arange(1, M+1)*2*np.pi/N
        self.ang = np.r_[0.,p,-p]
        self.ha = hankel1(self.m,a)
        self.weight = np.sqrt(np.sin(p))
        self.mat = np.eye(2*K + 3*M, dtype=complex)
        self.dc, self.da, self.dp = self.split(self.mat)

    def split(self, x):
        K, M = self.K, self.M
        return (x[:K]+1j*x[K:2*K], x[2*K:2*K+M]+1j*x[2*K+M:2*K+2*M], x[-M:])

    def wall(self, t, radius, c, alpha, phase, deriv):
        N = self.N
        v = np.exp(1j*phase)
        amp = np.r_[1.,alpha*v,alpha/v] / (1j*N)
        if deriv:
            up = v[:,None]*(self.da+1j*alpha[:,None]*self.dp)
            down = (self.da-1j*alpha[:,None]*self.dp)/v[:,None]
            damp = np.vstack((0.*up[:1],up,down))/(1j*N)
        eta = np.cos(t[:,None]-self.ang)
        rot = np.exp(1j*np.outer(t,self.h))/self.ha
        r = np.full(len(t),radius)
        for j in range(18):
            beam = np.exp(1j*(r[:,None]*eta - t[:,None]))
            x = hankel1(self.m,r[:,None])*rot
            u = beam @ amp + x @ c
            ux = (beam*(1j*eta)) @ amp + (x*(self.m/r[:,None]) -
                    hankel1(self.m+1,r[:,None])*rot) @ c
            if np.max(abs(u.real)) < 6.e-15 or j == 17:
                break
            if min(abs(ux.real)) < .00001:
                raise ArithmeticError("radial")
            dr = u.real/ux.real
            if max(abs(dr))>.45:
                raise ArithmeticError("large step")
            r -= dr
        if max(abs(u.real))>2.e-11 or min(abs(ux.real))<.00001:
            raise ArithmeticError("slaving")
        if not deriv:
            return r, u, np.exp(1j*t)*ux
        du = beam @ damp + x @ self.dc
        return u.imag, du.imag-(ux.imag/ux.real)[:,None]*du.real

    def far(self, c, phase):
        p = self.psi
        T = -4j*(1j)**(-self.m)/self.ha
        f1 = np.exp(1j*(np.outer(p,self.m)-phase[:,None]))*T
        f2 = np.exp(-1j*(np.outer(p,self.m)-phase[:,None]))*T
        val, grad = (f1+f2) @ c/2, 1j*((f2-f1) @ c)/2
        return val, grad, (f1+f2) @ self.dc/2 + grad[:,None]*self.dp

    def eq(self, z):
        c, al, dt = self.split(z)
        alpha, phase = 1+al, self.psi+dt.real
        t = np.arange(self.K*3)*(2*np.pi/(self.K*3))
        A = np.outer(np.arange(1,self.L+1),t)
        F = np.vstack([np.ones(len(t)),np.sqrt(2)*np.cos(A),np.sqrt(2)*np.sin(A)])/len(t)
        w, dw = self.wall(t, a, c, alpha, phase, True)
        v, dv = self.wall(t, b, c, alpha, phase, True)
        f,g,df = self.far(c, phase)
        return (np.r_[F@w,F[1:]@v,f.real,f.imag],
                np.vstack((F@dw,F[1:]@dv,df.real,df.imag)))

    def tv(self,z):
        _, al, _ = self.split(z)
        alpha=1+al
        return (self.weight @ abs(alpha),
                ((alpha.conj()/abs(alpha))[:,None]*self.da).real)

    def correct(self,z):
        for i in range(15):
            e,J = self.eq(z)
            U,s,V = la.svd(J,full_matrices=False)
            if la.norm(e,np.inf)<3.e-14:
                return z,i,s,V
            if s[-1]<1.e-13:
                raise ArithmeticError('rank')
            dz = -V.T @ ((U.T @ e)/s)
            if la.norm(dz)>.7:
                raise ArithmeticError('step')
            z=z+dz
        raise ArithmeticError('newton')

    def watch(self,z):
        c, al, dt = self.split(z)
        alpha, phase = 1+al, self.psi+dt.real
        t = np.arange(6*self.K+1)*(2*np.pi/(6*self.K+1))+.027
        R,inner,q = self.wall(t,a,c,alpha,phase,False)
        S,outer,h = self.wall(t,b,c,alpha,phase,False)
        real = np.r_[q,h]
        sig = la.svdvals(np.c_[real.real,real.imag])
        f,fp,_ = self.far(c, phase)
        return [max(abs(inner)),max(abs(outer)),max(abs(f)),min(abs(fp)),
                max(abs(c/self.ha)),sig[1]/sig[0],max(abs(R-a)),max(abs(S-b)),
                min(S-R),min(abs(alpha))]

def seed(m,s):
    phase=(1+s*np.exp(-2j*m.psi))/(1+s)
    return np.r_[np.zeros(2*m.K),abs(phase)-1,np.zeros(m.M),np.angle(phase)]

def sweep(N,L):
    m=Model(N,L)
    z=seed(m,0.)
    for s in (.88,.94,.97,.98,.99,.995,.998,.999,.9995):
        x=seed(m,s)
        try:
            y,nit,q,V=m.correct(x)
            tv,da=m.tv(y)
            drift=(seed(m,s+1e-6)-seed(m,s-1e-6))/2e-6
            speed=drift-V.T@(V@drift)
            a0,a1=[abs(1+m.split(r)[1]) for r in (z,y)]
            inner,outer,f,slope,rad,col,dev1,dev2,gap,amp=m.watch(y)
            row('ok',N,L,s,nit,tv,max(a1-a0),max(da@speed),q[-1],la.norm(x-y),inner,
                outer,f,slope,rad,col,dev1,dev2,gap,amp)
            z=y
        except ArithmeticError as exc:
            row('skip',N,L,s,str(exc))
print('ok N L s nit tv max_amplitude_increment max_projected_speed sigma_min '
      'correction inner outer nodes phase_slope rad column_ratio inner_dev outer_dev gap min_amplitude')
for N,L in ((25,29),(25,34),(27,32),(27,36)):
    sweep(N,L)
