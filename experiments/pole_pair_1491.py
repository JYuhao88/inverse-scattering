"""Bilinear witness interpolation with exact curvature pairing."""
from positive_pair_1491 import fit_pair
import pole_arb_1491 as v
from pole_arb_1491 import *
from itertools import product

def initialize():
    global qmax
    v.AX=16
    v.setup()
    globals().update({k:x for k,x in vars(v).items() if k in ['AX','AXES','LIMIT','XQ','iB','pi','Sc','Pc']})
    X,E,_=XQ
    z=(abs(X[:2])+E[:2])
    require(int(z.max())<2**29,'q size')
    qmax=R(int((z*z).sum(axis=0).max())).sqrt()/SCALE
    print('qmax',qmax.str(6),flush=True)

def upper(a):
    return max(x.abs_upper() for x in a)
def eu(t):
    return sum((abs(x).abs_upper()**2 for x in t),R(0)).sqrt()

def endpoint(r,t,k,data):
    rb=(r,r); tb=(t,t)
    J=center(rb,tb)
    z,s,p,d=angle(tb)
    k=R(k)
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
        X.append(xq); P.append(lp); thresh.append(en)
    ql,qh=ranges(quantize(X),XQ)
    pl,ph=ranges(quantize(P),radial(rb)[1])
    for i,V in enumerate(thresh):
        peak=max(-int(ql[i])-int(pl[i]),int(qh[i])+int(ph[i]))
        thresh[i]+=Q(peak**2,SCALE**4)
    norm=upper(thresh).sqrt()
    LL=data[0]
    return norm,tuple(eu(pair) for pair in zip(*LL)),LL,tuple((A[0][j][0],A[1][j][0]) for j in range(1,6))

@lru_cache(maxsize=500)
def bounds(rb):
    # bounds indexed by rows 0,1,2,3; orders 0,1,2 radial, 1,2 angular
    t=1/ball(*rb)
    T=[C(1),1+I*t]
    W=[C(0),-I*t*t]
    for l in range(1,N-1):
        T.append(T[-2]+I*(2*l+1)*t*T[-1])
        W.append(W[-2]+I*(2*l+1)*t*(W[-1]-t*T[-2]))
    SB=[[R(0)]*5 for _ in range(4)]
    PB=[[R(0)]*3 for _ in range(4)]
    for l in range(N):
        h=l*(l+1)
        Z=t*T[l]; U=t*W[l]-t*Z
        E=U+I*Z
        # Z'' follows from e^(-ir) h_l, E=e^(-ir) h_l'
        Ep=(-2*t-I)*E+(h*t*t-1)*Z
        V=Ep-I*U
        Epp=(-2*t-I)*Ep+2*t*t*E+(h*t*t-1)*U-2*h*t**3*Z
        modes=((Z,U,V),(t*Z,t*U-t*t*Z,t*V-2*t*t*U+2*t**3*Z),
               (h*t*t*Z,h*t*t*(U-2*t*Z),h*t*t*(V-4*t*U+6*t*t*Z)),
               (E,Ep,Epp))
        for j,vals in enumerate(modes):
            wt=l if j==1 else 1
            for i,Y in enumerate(vals):
                PB[j][i]+=wt*abs(Pc[l]*Y).abs_upper()
                SB[j][i]+=wt*abs(Sc[l]*Y).abs_upper()
            SB[j][3]+=abs(Sc[l]*vals[0]).abs_upper()*(h//2 if j==1 else l)
            SB[j][4]+=abs(Sc[l]*vals[0]).abs_upper()*(h//2)*(l if j==1 else 1)
    return SB,PB

@lru_cache(maxsize=12000)
def fields(rb,tb):
    S,P=bounds(rb)
    z,s=angle(tb)[:2]
    r=ball(*rb); t=1/r
    # incident amplitude bound and derivatives ignoring exp part
    amp=[(1,0,0,0,0),(abs(s),0,0,abs(z),abs(s)),
         (abs(s*s+2*I*t*z),abs(2*t*t*z),abs(4*t**3*z),
          abs(2*s*(z-I*t)),abs(2*(z*z-s*s-I*t*z))),
         (abs(z),0,0,abs(s),abs(z))]
    D=[]
    c=abs(z-1); d=abs(r*s)
    for (h,dr,ddr,du,ddu),row in zip(amp,S):
        load=[h,dr+c*h,ddr+2*c*dr+c*c*h,du+d*h,ddu+2*d*du+(d*d+abs(r*z))*h]
        D.append([(x+y).abs_upper() for x,y in zip(row,load)])
    return D,P


def dyint(v):
    return round(float(v)*2**32)

def convert(raw,r):
    L,A=raw
    def dy(x): return R(Q(dyint(x),2**32))
    phase=(I*R(r)).exp()
    ls=[[C(dy(row[i]),-dy(row[i+1]))*phase for i in range(0,6,2)] for row in L]
    a=[[[dy(f) for f in row] for row in m] for m in A]
    return ls,a

@lru_cache(maxsize=4000)
def dual(r,t,kb):
    # Last column pair forced identical even if optimizer outputs drift.
    n=23 if r<Q(71,10) and t<Q(1,4) else 17
    def solve_pair(n,e):
        x,y=fit_pair(float(r),float(t),float(kb[0]),float(kb[1]),rho=1.,n=n,effort=e)
        A,B=convert(x,r),convert(y,r)
        for m in (0,1): B[0][m][2]=A[0][m][2]
        return endpoint(r,t,kb[0],A),endpoint(r,t,kb[1],B)
    aa=solve_pair(n,1)
    if any(d[0]>R('.94') for d in aa) and kb[1]-kb[0]<=Q(1,2):
        bb=solve_pair(29,1.5)
        if upper(d[0] for d in bb)<upper(d[0] for d in aa): aa=bb
    return aa

def test_end(rb,tb,k,corners,D,P):
    norm=upper(el[0] for el in corners.values())
    L=[upper(p[1][j] for p in corners.values()) for j in range(3)]
    B=[upper(eu(p[3][j]) for p in corners.values()) for j in range(5)]
    def row(m,j,ii):
        if ii is None: return R(0)
        if j<2: return m[j][ii]
        return (1-k)*m[2][ii]+k*m[3][ii]
    errs=[]
    for i,dx in enumerate((rb[1]-rb[0],pi*(tb[1]-tb[0]))):
        pairs=[]
        for loc,p in corners.items():
            w=list(loc); w[i]=(rb,tb)[i][1]
            if list(loc)!=w: pairs.append((p,corners[tuple(w)]))
        delta=[upper(eu([p[2][b][j]-q[2][b][j] for b in (0,1)]) for p,q in pairs) for j in range(3)]
        def error(X,u,w):
            return sum(dx**2*L[j]*row(X,j,w)/8+dx*delta[j]*row(X,j,u)/4 for j in range(3))
        em=error(D,1+2*i,2+2*i)
        ep=error(P,1,2) if i==0 else R(0)
        ea=R(0)
        if i==1:
            for j in range(1,6):
                da=upper(eu([x-y for x,y in zip(p[3][j-1],q[3][j-1])]) for p,q in pairs)
                ea+=iB[j]*(dx**2*B[j-1]*j*j/8+dx*da*j/4)**2
        errs.append(((2*em)**2+(qmax*em+ep)**2+ea).abs_upper().sqrt())
    tol=2*TAIL*sum(L)
    total=norm+sum(errs)+(3+qmax)*tol
    return total,errs,norm

def runbox(task):
    r0,r1,t0,t1=task
    start=monotonic()
    kb=(Q(0),Q(1))
    initial=(split(kb) if r0<Q(7) and t0<Q(1,4) else (kb,))
    todo=[((r0,r1),(t0,t1),b,len(initial)-1) for b in initial]
    mass=Q(0); worst=0; peak=0.; count=0
    before=dual.cache_info().misses
    while todo:
        rb,tb,kb,lv=todo.pop()
        worst=max(lv,worst)
        wk=kb[1]-kb[0]
        data={p:dual(*p,kb) for p in product(rb,tb)}
        norm=upper(a[0] for d in data.values() for a in d)
        if wk>Q(1,8) and norm>R('.92'):
            dim=2
        else:
            D,P=fields(rb,tb)
            out=[test_end(rb,tb,k,{p:a[i] for p,a in data.items()},D,P) for i,k in enumerate(kb)]
            if all(a[0]<LIMIT.sqrt() for a in out):
                mass+=Q(1,2**lv)
                peak=max(peak,*(float(a[0]) for a in out))
                count+=1
                continue
            if norm>R('.975') and wk>Q(1,64): dim=2
            else: dim=int(np.argmax([max(float(a[1][j]) for a in out) for j in range(2)]))
        require(lv<32,('depth',rb,tb,kb,norm))
        cells=[rb,tb,kb]
        for b in split(cells[dim]):
            cells[dim]=b; todo.append((*cells,lv+1))
    require(mass==1,'coverage')
    return task,count,worst,round(peak,8),round(monotonic()-start,2),dual.cache_info().misses-before

if __name__=='__main__':
    initialize()
    r=[Q(643,100)]+[Q(i,4) for i in range(26,47)]
    t=[Q(j,12) for j in range(13)]
    tasks=[(a,b,c,d) for a,b in zip(r,r[1:]) for c,d in zip(t,t[1:])]
    require(r[0]==Q(643,100) and r[-1]==Q(23,2) and t[0]==0 and t[-1]==1,'endpoints')
    require(len(set(tasks))==252 and all(b>a and d>c for a,b,c,d in tasks),'partition')
    pending=set(tasks)
    pilot='--pilot' in sys.argv
    if pilot: tasks=[tasks[j] for j in [0,1,2,4,6,10,11,14,19,37,42,46,101,131,241,249]]
    n=0; start=monotonic()
    with get_context('fork').Pool(20) as pool:
        for ans in pool.imap_unordered(runbox,tasks):
            pending.remove(ans[0]); n+=ans[1]
            print(len(pending),*ans,flush=True)
    if pilot: print('PILOT ONLY',n,flush=True)
    else:
        require(not pending,'incomplete')
        print('PASS all 252 tasks',n,'leaves',monotonic()-start,flush=True)

