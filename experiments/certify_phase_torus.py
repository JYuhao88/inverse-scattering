"""Arb check of pressure-to-phase separation for a finite pair.
Launch with experiments/run_remote.py. Uses the earlier spectral checker.
"""
import certify_ray_pair as base
from certify_ray_pair import arb, acb, PI, ell, f, BITS, M, L, np, envelope
from scipy.optimize import linprog

if not __debug__:
    raise RuntimeError('need Python assertions')

# Retain exactly the dyadic coefficients used by the spectral check.
_original=base.trials
saved=[]
def capture(*args):
    a=_original(*args)
    saved.extend(a)
    return a
base.trials=capture
# Use the interval objects before display rounding. Do not accept the
# wider sanity thresholds of the standalone spectral checker.
seen=[]
def spectral_readout(label,*args,**kwargs):
    if label=="upper P":
        assert args[0]<arb("39.62")
        seen.append("cap")
    if label=="inverse infinity":
        assert args[1]=="residual" and args[2]<arb(".00076")
        seen.append("res")
    print(label,*args,**kwargs)
base.print=spectral_readout
base.check()
assert seen==["cap","res"]
print("spectral thresholds checked",flush=True)
assert len(saved)==3

def pressure(c):
    c=[[arb(int(x))/(2**BITS) for x in l] for l in c]
    norm=sum(x*x for l in c for x in l).sqrt()
    return [sum((-1)**j*j*PI*arb(2).sqrt()*line[m] for j,line in enumerate(c,1))
              /(ell*norm) for m in range(2*M+1)]

def evaluate(coeff,t):
    co=[arb(1)]+[arb(2).sqrt()*(j*t).cos() for j in range(1,M+1)]
    co+=[arb(2).sqrt()*(j*t).sin() for j in range(1,M+1)]
    return sum(a*b for a,b in zip(coeff,co))

G=[pressure(c) for _,c in saved[1:]]
for g in G:
    norm=sum(x*x for x in g).sqrt()
    print("pressure norm",norm,flush=True)
    assert norm<12
nt,nf=288,1024
ht,hf=arb('.09'),arb('.024')
main=f[1].real*ell.exp()
width=sum(abs(x)*(ell*j).exp() for j,x in f.items() if j not in (0,1))
assert main-width>arb('6.1') and main+width<arb('6.4')
assert envelope(f,ell-ht,ell+ht)[1]<arb('7.2')
assert arb('7.2')*ht<arb('.65')
assert arb('22.4')*(2*hf).exp()*hf<arb('.57')
# h>=1.4 on the real torus, all complex displacements have norm <.65.
# Hence Re(squared distance) >= (1.4-.65)^2-.65^2, Im distance <= .65
assert (arb('1.4')-arb('.65'))**2-arb('.65')**2>arb('.13')
assert PI*5*arb('.65').exp()/arb('.13').sqrt()*12*arb(2*M+1).sqrt()*(M*ht).exp()<12000
err=24000*(1/((nt*ht).exp()-1)+1/((nf*hf).exp()-1))
print('quadrature error bound',err,flush=True)
assert err<arb('1e-5')

data=[]
for j in range(nt):
    t=2*PI*j/nt
    y=sum(x*acb(k*ell,k*t).exp() for k,x in f.items())
    data.append((y.real,y.imag,[evaluate(g,t)*y.real.sqrt()*PI/nt for g in G]))
q=[4*(PI*j/nf).sin()**2 for j in range(nf//2+1)]
def ring(x,y):
    a=acb(0)
    b=acb(0)
    for r,z,(u,v) in data:
        h=(r-x)**2+(z-y)**2
        d=r*x
        total=acb(0)
        for j,s in enumerate(q):
            t=(h+d*s).sqrt()
            total+=(acb(0,t).exp()/t)*(1 if j==0 or 2*j==nf else 2)
        a+=total*u
        b+=total*v
    rot=acb(0,-y).exp()/nf
    return a*rot,b*rot

rows=[]
for r in (arb('2'),arb('4.7')):
    for j in range(12):
        t=PI*j/6
        x,y=16+r*t.cos(),r*t.sin()
        a,b=ring(x,y)
        row=[a.real,b.real,-a.imag,-b.imag]
        rows.append([x+arb(0,err) for x in row])
        print("phase",float(r),j,*[float(x.mid()) for x in row],flush=True)
# Positive combinations reaching each of the 8 signed coordinate directions.
V=np.array([[float(x.mid()) for x in a] for a in rows])
n=len(rows)
margin=arb(100)
lower=[]
for e in np.vstack((np.eye(4),-np.eye(4))):
    res=linprog(np.r_[np.zeros(n),-1.],A_eq=np.block([[V.T,-e[:,None]],
                [np.ones((1,n)),np.zeros((1,1))]]),b_eq=[0.,0.,0.,0.,1.],bounds=(0,None))
    assert res.success
    c=[max(0,int(round(x*2**36))) for x in res.x[:-1]]
    h=sum(c)
    assert h>0
    w=[sum(k*r[j] for k,r in zip(c,rows))/h for j in range(4)]
    i=int(np.argmax(abs(e)))
    assert sum(abs(v) for j,v in enumerate(w) if j!=i)<arb(".0001")
    m=w[i]*int(e[i])-sum(abs(v) for j,v in enumerate(w) if j!=i)
    print("axis",i,int(e[i]),'margin',m,'weights',[(i,x) for i,x in enumerate(c) if x],flush=True)
    margin=min(m.lower(),margin)
    lower.append(m.lower())
print('unit vector negative margin',margin/2,flush=True)
assert margin>arb('.15')
print('Verified phase separation for dyadic columns with integration tails',flush=True)
# Use all coordinate estimates and bound the continuum errors.
b=1/sum(1/min(lower[j],lower[j+4])**2 for j in range(4)).sqrt()-arb(".0001")
print("unit vector simultaneous margin",b,flush=True)
assert b>arb('.09')
delta=arb('.00008')
dell=arb('.000001')
assert arb(40)*dell*ell**2+delta<arb('.00011')
assert ell**2*(40+arb('.00076'))<22
res=arb('.00076')+delta+22*dell
assert res/arb('.79')<arb('.00110')
assert res<arb('.00087')
tail=arb('.42')*(res+40*arb('.00110'))+12*dell
print("pressure error",tail,flush=True)
assert tail<arb('.019')
# Bound of averaged Green function on meridian samples including pi sqrt(rho').
op=PI/(2*arb(11).sqrt())*(2*arb(21*23).sqrt()/arb('1.39')).asinh()
print("single layer bound",op,flush=True)
assert op<arb('2.1')
change=arb('.0001')*(1+1/arb('1.39')+1/arb(18))*op
assert change<arb('.0004')
budget=b-arb(2).sqrt()*(tail*op+change*12)
print("guaranteed separation after pressure and geometry errors",budget,flush=True)
assert budget>arb('.025')
