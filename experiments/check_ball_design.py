"""Low angular moments and the base transfer disk for the soft unit ball."""
from fractions import Fraction as Q
from math import comb
from check_ball_bernstein import power
from check_window_dyadic import D, K, horner, polys, scalar


def scan(a,b,c,d,tag,coeff):
    radial = [[[sum(z[k]*power(i+1,6,t,a,b) for i,z in enumerate(p))
                for k in (0,1)] for p in coeff] for t in range(7)]
    rows = []
    target = Q(21,100)
    for n in range(6):
        p = [power(i,5,n,c,d) for i in range(6)]
        leg = [sum(Q((-1)**j * comb(l,j)*comb(2*l-2*j,l), 2**l)*p[l-2*j]
                   for j in range(l//2+1)) for l in range(6)]
        row = []
        for t in range(7):
            u,v = (sum(z[k]*val for z,val in zip(radial[t],leg))/100000 for k in (0,1))
            x = power(1,6,t,a,b)
            v += Q(4,25)*x
            if tag=="abs":
                h = (1-target)**2-u*u-v*v
            elif tag=="cos":
                h = 1-(90-140*x)*(1-2*p[1]+p[2])+u-target
            elif tag=="sin":
                h = v-(Q(153,10)-18*x)*(1-p[1])-target
            row.append(h*10000//1)
        rows.append(row)
    print(a,b,c,d,tag)
    for row in rows:
        print(*row)
    return min(map(min,rows))


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("requires assertions")
    coeff = [[]]
    for l,p in enumerate(polys[1][1:6],1):
        row = []
        for z in p[1:]:
            z0,z1 = z.x.l*100000//D,z.y.l*100000//D
            assert z.x.h*100000<(z0+1)*D and z.y.h*100000<(z1+1)*D
            row.append((z0,z1))
        coeff.append(row)
    x0,x1=Q(7,20),Q(1,2)
    y0,y1=Q(9,10),Q(39,40)
    limits = []
    for c,d in [(Q(-1),Q(0)),(Q(0),y0),(y0,Q(1))]:
        limits.append(scan(Q(0),x1 if d<1 else x0,c,d,"abs",coeff))
    limits.append(scan(x0,x1,y0,y1,"cos",coeff))
    limits.append(scan(x0,x1,y1,Q(1),"sin",coeff))
    print("minima",limits)
    C = scalar(1)
    Ptotal,Qtotal = Q(),Q()
    qlow = plow = qhigh = phigh = Q()
    for l in range(17):
        w=polys[0][l][-1]*(4*K)
        qw=abs(w*C.inv()).h
        pw=abs(horner(polys[0][l],scalar(Q(1,2)))*(8*K)).h
        tau=sum(Q(comb(2*m,m)*comb(2*(l-m),l-m),4**l) for m in range(l+1) if abs(l-2*m)>6)
        q=(qw*10000+D-1)//D
        p=(pw*10000+D-1)//D
        h=-((-tau*10000)//1)
        print(l,q,p,h)
        if 1<=l<=6:
            qlow+=Q(q,10000)
            plow+=Q(p,10000)
        if 7<=l<=16:
            qhigh+=Q(q,10000)
            phigh+=Q(p,10000)
        Qtotal+=Q(q*h,10**8)
        Ptotal+=Q(p*h,10**8)
        C*=(2*l+1)/K
    print("q,p",Qtotal,Ptotal)
    print("low,high",qlow,plow,qhigh,phigh)
    assert min(limits)>0
    assert qlow+7*qhigh<21 and plow+7*phigh<28
    # Consecutive coefficients from l=16 have ratios <=1/8 for q, <=7/10 for P.
    assert Q(35,33)*Q(22,7)/(33-Q(22,7))<Q(1,8)
    assert Q(35,33)*(Q(33,2)+Q(22,7))/(33-Q(22,7))<Q(7,10)
    assert 64*Qtotal/63+Q(q,10000)/7 < Q(13,100)
    assert 64*Ptotal/63+Q(p,10000)*Q(7,3) < Q(425,1000)
    assert Q(21,100)-Q(13,1000)-Q(1,2000)>Q(196,1000)
    assert (Q(173,100)-Q(1,2))/(2*Q(314,100))<Q(196,1000)
    assert (Q(113,100)+Q(21,600))*(Q(1425,1000)+Q(28,600))<Q(173,100)
    print("PASS six-moment robust disk")
