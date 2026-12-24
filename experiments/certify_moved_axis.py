"""Interval test of the two-wall complex-axis obstruction. DevCloud only.
Radius-1e-6 analytic perturbations on 1/8 <= |w| <= 36 are included.
Raw geometry certificates from cross_finish are also repeated."""
from pathlib import Path
from math import comb
import json
import numpy as np
from flint import arb as A, acb as C, ctx
from cross_finish import certify

ctx.prec = 192
ETA = A(1)/10**6


def rows():
    base = Path('experiments/devcloud')
    for path in sorted((base/'move-1453').glob('*.txt')):
        for s in path.read_text().splitlines():
            if s.startswith(('point ', 'end ')):
                yield path.stem[-8:]+'-'+s.split(' [')[0].replace(' ', '-'), s[s.index('['):]
    for path in sorted((base/'triple-1450').glob('*.txt')):
        for s in path.read_text().splitlines():
            if s.startswith('doublepoint '):
                yield s.split(' [')[0].replace(' ', '-'), s[s.index('['):]


def test(tag, body):
    certify(tag,body)
    ctx.prec=192
    z=json.loads(body,parse_float=A,parse_int=A)
    d=(len(z)-1)//4
    n=d+1
    R,a,b=z[0],z[2],z[1].exp()
    Q=b*b*A(1,A(1)/10**8)
    modes=list(range(1-d,0))+list(range(2,d+2))
    assert len(modes)*2+3==len(z) and b>1 and a>0 and Q<8
    co={0:C(R), 1:C(a)}
    raw={m:C(z[h],z[h+1]) for m,h in zip(modes,range(3,len(z),2))}
    co.update({m:c*b**(-2*max(0,m-1)) for m,c in raw.items()})
    # Physical single-sheetedness and orientation on 1<=r<=Q.
    for r in (A(1),Q):
        h={m:v*r**(m-1) for m,v in co.items() if m!=0}
        B=sum(abs(v) for v in h.values())
        assert a> B-a+ETA and R>r*B+ETA
        U=sum(abs(v*m) for m,v in h.items())
        L=sum(abs(v*(m-1)) for m,v in h.items())
        W=sum(abs(v*m*(m-1)) for m,v in h.items())
        B2=sum(abs(v*(m-1)**2) for m,v in h.items())
        U2=sum(abs(v*m*(m-1)**2) for m,v in h.items())
        err=(B2*U+2*L*W+B*U2)*(A.pi()/1024)**2/2
        lo=None
        for j in range(1024):
            u=C(0,2*A.pi()*j/1024).exp()
            H=[(m,v*u**(m-1)) for m,v in h.items()]
            low=((sum(v for m,v in H)).conjugate()*sum(m*v for m,v in H)).real-err
            if lo is None or low.lower()<lo:
                lo=low.lower()
        net=lo-ETA*(U+10*B+10*ETA)
        print('perturbed',tag,float(r),float(net))
        assert net>0
    radius=sum(abs(c) for m,c in co.items() if m)+ETA
    p=[co.get(m,C(0))+co.get(-m,C(0)).conjugate() for m in range(-n,n+1)]
    guesses=np.roots([complex(q) for q in reversed(p)])

    def verify(guess):
        u=C(float(guess.real),float(guess.imag))
        r=A(1)/10**6
        shifted=[sum(p[l]*comb(l,j)*u**(l-j) for l in range(j,2*n+1)) for j in range(2*n+1)]
        rest=abs(shifted[0])+sum(abs(shifted[j])*r**j for j in range(2,2*n+1))
        v=u+C(A(0,r),A(0,r))
        T=abs(v)
        if not (T>1 and T<4 and Q*T<35): return 'range'
        if not abs(shifted[1])*r>rest+2*ETA*(abs(u)+r)**n: return 'rouche'
        lam=v/T
        fc=[(m,c*lam**m) for m,c in co.items()]
        gc=[(-m,q.conjugate()) for m,q in fc]
        def val(tab,t,der=False):
            if der:
                w=sum(m*c*t**(m-1) for m,c in tab if m)
                e=10*ETA
            else:
                w=sum(c*t**m for m,c in tab)
                e=ETA
            return w+C(A(0,e),A(0,e))
        df, dg=val(fc,T,True),val(gc,T,True)
        if not (abs(df)>0 and abs(dg)>0 and abs(abs(df)-abs(dg))>0): return 'ratio'
        # Separating projections used only near the corner.
        def proj(x,y):
            w=(x/abs(x)+y/abs(y)).conjugate()
            return C(float(w.real),float(w.imag))
        l1=proj(df,-dg)
        if not ((l1*df).real>0 and (-l1*dg).real>0): return 'sector'
        l2=proj(df,-df-dg)
        def box(lo,hi):
            return lo+(hi-lo)*A(.5,.5)
        # Exteriority before b follows from the actual embedding.
        def exterior(lo,hi,level):
            y=val(fc,box(lo,hi))
            if y.real>0 and abs(y-R)>radius: return 1
            if level==0: return 0
            h=(lo+hi)/2
            a1=exterior(lo,h,level-1)
            if not a1: return 0
            a2=exterior(h,hi,level-1)
            return a1+a2 if a2 else 0
        se=exterior(b,Q*T,17)
        if not se: return 'exterior'
        # w=t+h, h>=0. Overcover the triangle by rectangles in (w,t).
        def triangle(w0,w1,t0,t1,level):
            if w1<t0: return 1
            w,t=box(w0,w1),box(t0,t1)
            if abs(val(fc,w)+val(gc,t))>0: return 1
            if w0>T:
                hull=box(T,w1)
            elif w1<T:
                hull=box(w0,T)
            else:
                hull=box(w0,w1).union(T)
            hull=hull.union(t0).union(t1)
            ht=box(t0,T)
            if ((l2*val(fc,hull,True)).real>0 and
                (-l2*(val(fc,ht,True)+val(gc,ht,True))).real>0): return 1
            if level==0: return 0
            if float(w1-w0)>float(t1-t0):
                mid=(w0+w1)/2
                parts=[(w0,mid,t0,t1),(mid,w1,t0,t1)]
            else:
                mid=(t0+t1)/2
                parts=[(w0,w1,t0,mid),(w0,w1,mid,t1)]
            total=0
            for part in parts:
                count=triangle(*part,level-1)
                if not count: return 0
                total+=count
            return total
        st=triangle(A(1),Q*T,A(1),T,33)
        if not st: return 'triangle'
        if not (abs(df/dg)<A(1)/4): return 'large'
        return [float(u.real),float(u.imag),float(T),float(abs(df/dg)),se,st]
    for guess in sorted(guesses,key=lambda x:-x.real/abs(x)):
        if abs(guess)<1: continue
        ans=verify(guess)
        if isinstance(ans,list):
            print('success',tag,*ans)
            return True
        print('miss',tag,guess,ans)
    return False


if __name__=='__main__':
    done=[test(k,s) for k,s in rows()]
    print('certified',sum(done),'of',len(done))
    assert len(done)==13 and all(done)
