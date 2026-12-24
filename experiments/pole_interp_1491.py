"""Interpolate witnesses. Pilot tests are not exhaustive."""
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

@lru_cache(maxsize=30000)
def point(r,t,k,effort=1):
    rb=(r,r); tb=(t,t); kb=None if k is None else (k,k)
    data=witness(rb,tb,kb,effort)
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
    if norm>R('.925') and effort==1:
        return point(r,t,k,2)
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

def test(rb,tb,kb):
    k2=(None,) if kb is None else kb
    corners={t:point(*t) for t in product(rb,tb,k2)}
    norm=upper(el[0] for el in corners.values())
    L=[upper(p[1][j] for p in corners.values()) for j in range(3)]
    D,P=fields(rb,tb)
    B=[upper(eu(p[3][j]) for p in corners.values()) for j in range(5)]
    def row(m,j,ii):
        if ii is None or (kb is None and j==2): return R(0)
        if ii==-1: return m[2][0]+m[3][0] if j==2 else R(0)
        if j<2: return m[j][ii]
        return upper((1-b)*m[2][ii]+b*m[3][ii] for b in kb)
    errs=[]
    for i in range(3):
        if i==2 and kb is None: errs.append(R(0)); continue
        dx=(rb[1]-rb[0],pi*(tb[1]-tb[0]),0 if not kb else kb[1]-kb[0])[i]
        pairs=[]
        for loc,p in corners.items():
            w=list(loc); w[i]=(rb,tb,k2)[i][1]
            if list(loc)!=w: pairs.append((p,corners[tuple(w)]))
        delta=[upper(eu([p[2][b][j]-q[2][b][j] for b in (0,1)]) for p,q in pairs) for j in range(3)]
        def error(X,u,w):
            return sum((dx**2*L[j]*row(X,j,w)/8+dx*delta[j]*row(X,j,u)/4) for j in range(3))
        em=error(D,[1,3,-1][i],[2,4,None][i])
        ep=error(P,[1,None,-1][i],[2,None,None][i])
        ea=R(0)
        if i==1:
            for j in range(1,6):
                da=upper(eu([x-y for x,y in zip(p[3][j-1],q[3][j-1])]) for p,q in pairs)
                ea+=iB[j]*(dx**2*B[j-1]*j*j/8+dx*da*j/4)**2
        errs.append(((2*em)**2+(qmax*em+ep)**2+ea).abs_upper().sqrt())
    # Apply uniform tails after interpolating truncated polynomials
    tol=2*TAIL*sum(L)
    total=norm+sum(errs)+(3+qmax)*tol
    return total<LIMIT.sqrt(),errs,norm


def runbox(task):
    r0,r1,t0,t1,lim=task
    start=monotonic()
    todo=[((r0,r1),(t0,t1),None,0)]
    cnt=Counter()
    mass=Q(0)
    worst=0
    first=None
    before=point.cache_info().misses
    while todo:
        rb,tb,kb,lv=todo.pop()
        worst=max(lv,worst)
        ok,err,norm=test(rb,tb,kb)
        if ok:
            if first is None: first=(rb,tb,kb,float(norm))
            cnt['pair' if kb is None else 'all']+=1
            mass+=Q(1,2**lv)
            if sum(cnt.values())>=lim: break
            continue
        if kb is None and (norm>R('.95') or sum(err)<R('.12')):
            todo.append((rb,tb,(Q(0),Q(1)),lv)); continue
        require(lv<40,('depth',rb,tb,kb,norm,err))
        dim=int(np.argmax([float(e) for e in err]))
        cells=[rb,tb,kb]
        for b in split(cells[dim]):
            cells[dim]=b; todo.append((*cells,lv+1))
    return task,cnt,worst,str(mass),round(monotonic()-start,3),point.cache_info().misses-before,first

if __name__=='__main__':
    initialize()
    tasks=[(Q(r,100),Q(r+10,100),Q(t,24),Q(t+1,24),100)
           for r in (643,745,1030) for t in (0,2,3,4,7,12,19,23)]
    with get_context("fork").Pool(12) as pool:
        for ans in pool.imap_unordered(runbox,tasks):
            print(*ans,flush=True)
    print('PILOT. No global claim.')
