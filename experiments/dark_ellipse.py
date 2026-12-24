"""Ellipse sweep with projection onto the same finite nonlinear equations as dark_nodes.
The base file is the archived first run. Only load definitions to avoid rerunning it.
"""
from pathlib import Path
source=Path(__file__).with_name('dark_nodes.py').read_text()
exec(compile(source[:source.index('print("point N L')],'dark_nodes.py','exec'))

def seed(m,s):
    phase=(1+s*np.exp(-2j*m.psi))/(1+s)
    return np.r_[np.zeros(2*m.K),abs(phase)-1,np.zeros(m.M),np.angle(phase)]

def sweep(N,L):
    m=Model(N,L)
    z=seed(m,0.)
    for s in (0.,.05,.12,.2,.3,.4,.5,.6,.7,.8,.88,.94,.97,.99):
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
for N,L in ((23,26),(23,31),(25,29),(25,34),(27,32),(27,36)):
    sweep(N,L)
