"""Independent Arb verification of the far contact inequalities in tail-1491.
Only use on orbenchtest via experiments/run_remote.py. No sampled tests.
"""
from flint import arb as R, acb as C, fmpq as Q, ctx
from math import comb, factorial as fac, prod
ctx.prec=384
I=C(0,1)
a=R.pi()
N=11
R0=R(643)/100
R1=R(23)/2

def need(test,label):
    if not test:
        raise ArithmeticError(label)

def norm(z):
    return z.real**2+z.imag**2

def dot(z,w):
    return z.real*w.real+z.imag*w.imag

def G(j,r):
    return sum(comb(2*i,i)*fac(j+i)/(fac(j-i)*(2*r)**(2*i)) for i in range(j+1))

def mass(j,r):
    return (2*j+1)*(G(j,r)/G(j,a)).sqrt()

def coeffs():
    # Direct finite Hankel polynomial with exp(i*pi)=-1, no forward recurrence.
    q,s=[],[]
    for j in range(N+1):
        rh=-(-I)**(j+1)*sum((I/(2*a))**v*fac(j+v)/(fac(v)*fac(j-v)) for v in range(j+1))
        q.append((2*j+1)*(-I)**(j+1)/rh)
        s.append(-I**j*rh.real*q[-1])
    return q,s

def published():
    tbl=[(-1000000,0,0,0),(-2724001,867076,867076,2724001),
         (-2492329,3419360,-2379999,3265248),(1579354,4332854,-2252295,820976),
         (3602619,-295164,-732457,60010),(-21329,-1935376,-121211,1336),
         (-746403,685,-11926,11),(12,225943,-788,0),(56749,0,-38,0),
         (0,-12222,-1,0),(-2307,0,0,0),(0,388,0,0)]
    return [C(x,y)/10**6 for x,y,_,_ in tbl],[C(x,y)/10**6 for _,_,x,y in tbl]

def elevate(b,n=N):
    while len(b)<=n:
        d=len(b)
        b=[b[0]]+[(b[j-1]*j+b[j]*(d-j))/d for j in range(1,d)]+[b[-1]]
    return b

def halves(b):
    left,right=[b[0]],[b[-1]]
    while len(b)>1:
        b=[(x+y)/2 for x,y in zip(b,b[1:])]
        left.append(b[0]);right.append(b[-1])
    return left,right[::-1]

def legendre(j):
    # Bernstein basis of P_j(2u-1), elevate and split [0,1] into eight.
    pieces=[elevate([R((-1)**(j-k)*comb(j,k)) for k in range(j+1)])]
    for _ in range(3): pieces=[v for b in pieces for v in halves(b)]
    return pieces

def hankel(r):
    # Bernstein in u=r*t. Each step multiplies by i*(2j+1)*u/r.
    T=[[C(1)],[C(1),1+I/r]]
    for j in range(1,N):
        a1=elevate(T[-2],j+1)
        a2=[C(0)]+[I*(2*j+1)*v*k/(r*(j+1)) for k,v in enumerate(T[-1],1)]
        T.append([v+w for v,w in zip(a1,a2)])
    T=[elevate(v) for v in T]
    minusdot=[elevate([(x-y)*N*r for x,y in zip(b,b[1:])]) for b in T]
    return T,minusdot

def polynomial(q,s,label):
    P=[legendre(j) for j in range(N+1)]
    H,D=hankel(R1)
    T,_=hankel(R(20))
    low=[None]*7
    def keep(h,i,where):
        need(h>0,(label,i,where,h))
        low[i]=h if low[i] is None else low[i].min(h)
    count=0
    for b in range(8):
        for i in range(N+1):
            x=[v[b][i] for v in P]
            f=R('3.11')+R('3.10')*x[1]+R('.76')*x[2]
            g=R('24.8')+R(8)/3+17*x[1]+R(16)/3*x[2]
            h=R('3.48')+R('3.4')*x[1]+R('1.6')*x[2]
            keep(f-R('.03')-abs(sum(z*y for z,y in zip(q,x))),0,(b,i))
            for j in range(N+1):
                for idx,c in enumerate([q,s]):
                    z=[v*w for v,w in zip(c,x)]
                    A=sum(t*H[k][j]*(k*(k+1)//2) for k,t in enumerate(z))
                    E=sum(t*D[k][j] for k,t in enumerate(z))
                    u=g-R('.30') if idx==0 else R('10.9' if b<7 else '34.9')
                    r=u*u-norm(A); t=u*u-norm(E)
                    need(u>0 and r>0 and t>0,(b,i,j,idx))
                    keep(r.min(t),1+idx,(b,i,j))
                    keep(r*t-dot(A,E).max(R(0))**2,3+idx,(b,i,j))
                    A0=sum(v*T[k][j] for k,v in enumerate(z))
                    u0=h-R('.02') if idx==0 else R('3.25' if b<7 else '8.29')
                    keep(u0-abs(A0),5+idx,(b,i,j))
                count+=1
    print(label,count,'positive minima f, qdiag, sdiag, qdet, sdet, q0, s0:',
          *(x.str(9) for x in low))

def tails():
    print('G11(11.5)',G(11,R1).str(10),'M12',mass(12,R1).str(10))
    need(mass(12,R1)<R('.00013') and G(11,R1)<R('2.84'),'M12 and G11')
    need(a<R('3.142') and a**13/prod(range(1,26,2))<1,'j12')
    ratio=R(14)/12*27/25*(25/R1+1)/(25/R('3.142')-1)
    need(ratio<R('.58'),'adjacent')
    need(R('.00013')/R('.42')<R('.00031'),'tail q')
    need(R('1.5')*156*R('.00013')/R('.42')<R('.073'),'tail derivative')
    need(2*R(1)/10**6*R('1.5')*2*sum(j*(j+1) for j in range(12))<R('.0035'),'rounding')
    print('majorant ratio',ratio.str(10))
    need(81*R('3.142')**39/prod(range(1,80,2))<R('2.6e-38'),'q40')
    for n,e,h,h2 in [(40,'2.75','2.5e-8','4.4e-5'),(45,'2.5','9e-10','2e-6'),(60,'2','4e-14','1.6e-10')]:
        need((R0**2/(n+1)).exp()<R(e),'exp')
        a0=R('.49')*(2*n+3)/(2*n+1)*(n+2)/n
        need(a0<R('.53') and a0*((R(n)+1)/n)**2<R('.56'),'ratio')
        T=R('3.142')*(2*n+1)*R(e)*R('.49')**n*n*(n+1)/R0**2
        print('tail',n,(T*R('2.14')).str(9),(T*R('2.3')*n*n).str(9))
        need(T*R('2.14')<R(h) and T*R('2.3')*n*n<R(h2),('N',n))

def contact():
    w=[G(j,a)/(2*j+1) for j in range(3)]
    f=[R('3.11'),R('3.10'),R('.76')]
    g=[R('24.8')+R(8)/3,R(17),R(16)/3]
    h=[R('3.48'),R('3.4'),R('1.6')]
    def energy(v):return sum(x*x*y for x,y in zip(v,w)).sqrt()
    for v,b in [(f,'3.66'),(g,'29.5'),(h,'4.14')]:
        print('energy',energy(v).str(9))
        need(energy(v)<R(b),'energy')
    for v,b in [(g,73),(h,R('8.1'))]:
        x,y,z=[p*q*s for p,q,s in zip(f,v,w)]
        need(y>3*z and x-3*y/4+z*11/32<b,'cross')
        print('cross at .75',(x-3*y/4+z*11/32).str(9))
    need(11+R('3.66')*R('29.5')<120 and 35+(R('3.66')*R('29.5')+73)/2<126,'contact')
    need(R1*(R1**2-1).sqrt()>131,'incident')
    need(R('3.26')+R('3.66')*R('4.14')<20 and R('8.30')+(R('3.66')*R('4.14')+R('8.1'))/2<20,'zero')

def grid():
    bounds="1 2.90 4.40 5 4.20 2.51 1.17 .48 .20 .088 .041 .020 .010 .005 .0025 .0012 .0006 .00030 .00015 .000075"
    c=list(map(R,bounds.split()))
    for j in range(1,20):
        need(mass(j,R0)<c[j],('C',j,mass(j,R0)))
    need(((2*a)**2/21).exp()<7,'20+')
    for d,b in [(0,[70,35,28,115,R('7.1'),14]),(2,[920,720,770,1780,94,102])]:
        sums=[R(0)]*6
        def term(j,s):
            return [v*s*j**d for v in [a,a*j/R0,a*j*(j+1)/R0**2,a*(1+(j+1)/R0),1/a,s/(2*j+1)]]
        for j,u in enumerate(c):
            sums=[v+w for v,w in zip(sums,term(j,u))]
        # terms decrease by at least 1/0.65 for j >= 20
        sums=[v+w/R('.35') for v,w in zip(sums,term(20,R(287)/2**20))]
        print('grid',d,*(v.str(8) for v in sums))
        for i,(v,w) in enumerate(zip(sums,b)):need(v<w,('grid',d,i,v,w))

if __name__=='__main__':
    q,s=coeffs()
    tq,ts=published()
    err=max(abs(v-w) for v,w in zip(q+s,tq+ts))
    print('max coefficient rounding',err.str(9))
    need(err<R('2e-6'),'table')
    polynomial(q,s,'exact input')
    polynomial(tq,ts,'published input')
    contact()
    tails()
    grid()
    print('PASS')
