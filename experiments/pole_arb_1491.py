"""Check positive-measure exclusion by two-row contraction.
Only the search uses scipy. Proof data enter as Arb constants afresh.
Run via experiments/run_remote.py on orbenchtest. See proof notes.
"""
from positive_fit_1491 import fit,np,lru_cache,get_context
from flint import arb as R, acb as C, fmpq as Q, ctx
from time import monotonic
import sys
from collections import Counter
N=45
GRID=256
AX=12
SCALE=2**21
TAIL=Q(1,10**8)
I=C(0,1)

def require(ok,msg):
    if not ok: raise ArithmeticError(msg)
def ball(lo,hi):
    return R((lo+hi)/2,(hi-lo)/2)
def integer(x):
    z=x*SCALE
    c=round(float(z))
    e=int((z-c).abs_upper().ceil().unique_fmpz())
    require(abs(c)+e<2**50,'quantization')
    return c,e
def quantize(T):
    arr=np.array([[integer(x) for x in row] for row in T],dtype=np.int64)
    a,b=arr[:,:,0].copy(),arr[:,:,1].copy()
    return a,b,int((np.abs(a)+b).max())
def ranges(A,B):
    a,r,s=A; b,t,u=B
    require(a.shape[1]*s*u<2**62,'range')
    c=a@b
    err=r@np.abs(b)+(np.abs(a)+r)@t
    return (c-err).min(axis=1),(c+err).max(axis=1)

def leg(u):
    z,w=u.cos(),u.sin()
    p=[R(1),z]
    d=[R(0),w]
    for j in range(1,N-1):
        p.append(((2*j+1)*z*p[j]-j*p[j-1])/(j+1))
        d.append(d[j-1]+(2*j+1)*w*p[j])
    return p,d

def setup():
    global pi,Qc,Pc,Sc,iB,AXES,LIMIT,grid,XQ,gridbasis
    ctx.prec=750
    pi=R.pi()
    j=[pi.sin()/pi,pi.sin()/pi**2-pi.cos()/pi]
    y=[-pi.cos()/pi,-pi.cos()/pi**2-pi.sin()/pi]
    for i in range(1,N-1):
        for h in (j,y): h.append((2*i+1)*h[i]/pi-h[i-1])
    H=[C(j[i],y[i]) for i in range(N)]
    Qc=[-I*(2*i+1)*I**i/(pi**2*H[i]) for i in range(N)]
    Pc=[(2*i+1)*(-I)**(i+1)/H[i] for i in range(N)]
    Sc=[-j[i]*I**i*Pc[i] for i in range(N)]
    iB=[abs(pi*H[i])**2/(2*i+1) for i in range(6)]
    ctx.prec=130
    AXES=[((pi*i/AX).cos(),(pi*i/AX).sin()) for i in range(AX)]
    LIMIT=(pi/(2*AX)).cos()**2
    ctx.prec=220
    grid=[leg(pi*i/GRID) for i in range(GRID+1)]
    ctx.prec=95
    gridbasis=[]
    for i in range(1,6):
        p,d=([b[k][i] for b in grid] for k in range(2))
        rad=pi**2/(8*GRID**2)*i*(i+1)/2
        gridbasis.extend(([v+R(0,rad) for v in p],[v+R(0,rad*i) for v in d]))
    XQ=quantize(complex_rows(Qc,False)+gridbasis[::2])

def complex_rows(coef,odd):
    err=pi**2/(8*GRID**2)*sum(i*(i+1)//2*(i if odd else 1)*abs(c) for i,c in enumerate(coef))
    e=R(0,err+TAIL)
    v=[sum(c*x for c,x in zip(coef,row[int(odd)])) for row in grid]
    return [[a.real+e for a in v],[a.imag+e for a in v]]

@lru_cache(maxsize=256)
def radial(rb):
    t=1/ball(*rb)
    T=[C(1),1+I*t]
    W=[C(0),-I*t*t]
    for l in range(1,N-1):
        T.append(T[-2]+I*(2*l+1)*t*T[-1])
        W.append(W[-2]+I*(2*l+1)*t*(W[-1]-t*T[-2]))
    # All original physical rows multiplied by exp(-ir).
    cols=[[t*f for f in T],[t*t*f for f in T],
           [i*(i+1)*t**3*f for i,f in enumerate(T)],
           [t*(g+(I-t)*f) for f,g in zip(T,W)]]
    SP=[[c*x for c,x in zip(row,Sc)] for row in cols]
    rows=[]
    for j,col in enumerate(cols):
        rows+=complex_rows([c*x for c,x in zip(col,Pc)],j==1)
    rows+=gridbasis
    # two semi-circles; use signs on odd rows.
    def odd(j):
        return j in (2,3) or (j>=8 and j%2==1)
    B=quantize(rows)
    mc,rad,maxval=B
    sig=np.array([(-1 if odd(j) else 1) for j in range(len(rows))],dtype=np.int64)
    return SP,(np.hstack((mc,sig[:,None]*mc)),np.hstack((rad,rad)),maxval)

@lru_cache(maxsize=2048)
def angle(tb):
    th=pi*ball(*tb)
    z,s=th.cos(),th.sin()
    p,d=leg(pi*(tb[0]+tb[1])/2)
    eps=pi*(tb[1]-tb[0])/2
    for j in range(1,N):
        r=R(0,j*(j+1)*eps/2)
        p[j]+=R(0,eps*min(R(j),abs(d[j]+r).abs_upper()))
        d[j]+=r
    return z,s,p,d

@lru_cache(maxsize=2048)
def center(rb,tb):
    z,s,p,d=angle(tb)
    r=ball(*rb)
    t=1/r
    a=(I*(r*(z-1))).exp()
    J=[a,I*s*a,(s*s+2*I*z*t)*a,I*z*a]
    e=R(0,TAIL)
    for j,row in enumerate(radial(rb)[0]):
        J[j]+=sum(c*x for c,x in zip(row,d if j==1 else p))+C(e,e)
    return J

def witness(rb,tb,kb,effort=1):
    r,theta=[float(sum(b)/2) for b in (rb,tb)]
    k=None if kb is None else float(sum(kb)/2)
    L,A=fit(r,theta,k,n=17 if effort==1 else 25,effort=effort)
    # convert witnesses to exact dyadics; scale the three rows by exp(ir_mid).
    def dy(v):
        return R(Q(round(float(v)*2**32),2**32))
    phase=(I*dy(r)).exp()
    ls=[[C(dy(v[i]),-dy(v[i+1]))*phase for i in range(0,6,2)] for v in L]
    a=[[[dy(f) for f in row] for row in v] for v in A]
    return ls,a

def check(rb,tb,kb,data):
    J=center(rb,tb)
    z,s,p,d=angle(tb)
    k=ball(*kb) if kb is not None else R(0)
    # Real row encoded by complex coefficient l with action Re(l*field).
    L,A=data
    L=[[a,b,c*(1-k),c*k] for a,b,c in L]
    M=[sum(x*y for x,y in zip(row,J)) for row in L]
    # M is a complex pair, its real matrix row is (-Im M,Re M)
    X=[]; P=[]; thresh=[]
    for f,g in AXES:
        m=f*M[0]+g*M[1]
        a=f+m.imag
        b=g-m.real
        en=(2*a-f)**2+(2*b-g)**2
        if not en<LIMIT: return False
        xq=[a,b]
        lp=[]
        for j in range(4):
            h=f*L[0][j]+g*L[1][j]
            lp.extend((h.real,-h.imag))
        for j in range(1,6):
            u,v,w=[f*h+g*l for h,l in zip(A[0][j],A[1][j])]
            xq.append(-u)
            lp.extend((-v,-w))
            en+=iB[j]*(u**2+v**2+(j*(j+1)//2)*w**2+2*u*(p[j]*v+d[j]*w))
        if not en<LIMIT: return False
        X.append(xq); P.append(lp); thresh.append(LIMIT-en)
    ql,qh=ranges(quantize(X),XQ)
    pl,ph=ranges(quantize(P),radial(rb)[1])
    for i,V in enumerate(thresh):
        peak=max(-int(ql[i])-int(pl[i]),int(qh[i])+int(ph[i]))
        if not V>Q(peak**2,SCALE**4): return False
    return True

def mid(b): return sum(b)/2
def split(b):
    u=mid(b)
    return (b[0],u),(u,b[1])
def score(rb,tb,kb):
    r,t=map(float,(mid(rb),mid(tb)))
    z=np.cos(np.pi*t)
    return [float(rb[1]-rb[0])*(.4+1-z),
            float(tb[1]-tb[0])*np.pi*(3+r*np.sin(np.pi*t)),
            0 if kb is None else float(kb[1]-kb[0])*2.5]
def run(task):
    start=monotonic()
    rb,tb,cap=task
    todo=[(rb,tb,None,0)]
    cnt=Counter()
    worst=0; volume=Q(0)
    while todo:
        rb,tb,kb,level=todo.pop()
        worst=max(level,worst)
        data=witness(rb,tb,kb)
        if check(rb,tb,kb,data):
            cnt['two' if kb is None else 'three']+=1
            volume+=Q(1,2**level)
            continue
        if kb is None and max(score(rb,tb,kb))<.40:
            todo.append((rb,tb,(Q(0),Q(1)),level))
            continue
        if level>=28:
            if check(rb,tb,kb,witness(rb,tb,kb,2)):
                cnt['refine']+=1; volume+=Q(1,2**level); continue
            if level>=43: raise RuntimeError(('depth',rb,tb,kb))
        b=[rb,tb,kb]
        i=np.argmax(score(*b))
        for c in split(b[i]):
            b[i]=c
            todo.append((*b,level+1))
        if sum(cnt.values())>=cap: break
    return task,cnt,worst,str(volume),round(monotonic()-start,3)
if __name__=='__main__':
    setup()
    print('setup',N,GRID,AX,flush=True)
    tasks=[((Q(r,100),Q(r+8,100)),(Q(t,24),Q(t+1,24)),150)
           for r in (643,745,1030) for t in (0,2,3,4,7,12,19,23)]
    with get_context("fork").Pool(12) as pool:
        for ans in pool.imap_unordered(run,tasks):
            print(*ans,flush=True)
    print("PILOT ONLY. No global conclusion.",flush=True)

