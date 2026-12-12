"""Certified all-probability value/gradient screens by two 1D projections.

Use via experiments/run_remote.py on orbenchtest.  Arb encloses all inputs.
Only the generation of prospective Gram factors uses eigendecompositions.
"""
import os
os.environ["OPENBLAS_NUM_THREADS"]="1"
os.environ["OMP_NUM_THREADS"]="1"

from functools import lru_cache
from collections import Counter
from math import comb
import numpy as np
from flint import acb,acb_poly,arb,arb_mat,fmpq as Q,ctx

ctx.prec=200
K=arb.pi()
I=acb(0,1)
BOX=acb(arb(0,1),arb(0,1))
B=1<<22
N,J=32,68
L,JQ=18,40
Cq=Q(33,5)


def angular(n,jtotal,even=False):
    # L_l and sin(theta) L'_l/c_l = -(d/dtheta)L_l/c_l.
    M=(jtotal-n)//2
    assert n-1<=2*M and 2*M+n-1<jtotal
    c=[M+1-abs(j) for j in range(-M,M+1)]
    w=[sum(a*b for a,b in zip(c,c[m:])) for m in range(n)]
    z=[[(2*I*K*m*j/jtotal).exp()*w[0]/w[m] for m in range(n)]
       for j in range(jtotal//2+1 if even else jtotal)]
    A,D=[],[]
    for l in range(n):
        u=[arb(Q(comb(2*i,i)*comb(2*l-2*i,l-i),4**l)) for i in range(l+1)]
        A.append([sum(a*y[abs(2*i-l)].real for i,a in enumerate(u)) for y in z])
        root=arb(l*(l+1)//2).sqrt()
        if not l:
            D.append([arb(0) for y in z])
        else:
            D.append([sum(a*abs(2*i-l)*y[abs(2*i-l)].imag for i,a in enumerate(u))/root for y in z])
    return A,D


def prepare():
    C=arb(1)
    g=[]
    p=[]
    q=[]
    b=[]
    for l in range(N):
        z=[acb(1)]*(l+1)
        for j in range(l,0,-1):
            z[j-1]=z[j]*(-I)*(2*j)*K/((l+j)*(l-j+1))
        z1=sum(z)
        w=(2*l+1)/z1
        H=acb_poly([acb(0)]+[w*a for a in z])
        p.append(H*(1/(4*K)))
        b.append((2*l+1)/(4*C*C*abs(z1)**2))
        if l<L:
            q.append(-(I**l)*w/C)
        if l==L:
            eq=arb(2*(2*L+1))/C
        if l<24:
            g.append(H*(I**l)*(-C*z1.imag/K))
        if l==24:
            ef=arb(1000*25**3)/C
        C*= (2*l+1)/K
    ep=3*(N+1)*(4*K*K/(N+1)).exp()/(4*K*2**N)
    return p,b,q,g,ep,eq,ef


def angular_energy(U):
    return arb_mat(U).transpose()*arb_mat([[v*b[l] for v in row] for l,row in enumerate(U)])


def intlower(G):
    return np.array([int((a.lower()*B).floor().unique_fmpz()) for a in G.entries()],
        dtype=np.int64).reshape(G.nrows(),G.ncols())


def gram(G):
    if G is None:
        return False
    lo=intlower(G)
    assert int(lo.max())<2**36 and int(lo.min())>-(2**36)
    if lo.diagonal().min()<10:
        return False
    D=lo/B-.00002
    X=D.copy()
    for step in range(50):
        e,v=np.linalg.eigh(X)
        U=v[:,e>0]*np.sqrt(e[e>0])
        Z=U@U.T
        if (D-Z).min()>-.00001:
            R=np.rint(U*B).astype(np.int64)
            assert int(R.max(initial=0))<1<<26 and int(R.min(initial=0))>-(1<<26)
            assert len(R)<128
            if int(np.min(lo*B-R@R.T))>0:
                return True
        X+=np.minimum(2*Z-X,D)-Z
    return False


def dot(u):
    a=arb_mat([[z.real for z in u]])
    d=arb_mat([[z.imag for z in u]])
    return a.transpose()*a+d.transpose()*d


def checkq():
    Z,_=angular(L,JQ,True)
    v=[sum(q[l]*u[l] for l in range(L))+BOX*eq for u in zip(*Z)]
    assert gram(angular_energy(Z)*arb(Cq**2)-dot(v)), "q bound"
    print("PASS q",Cq,flush=True)


def projection():
    A,D=angular(N,J)
    T=angular_energy(A)+angular_energy(D)
    px=[sum((p[l]*u[l] for l in range(N)),acb_poly([])) for u in zip(*A)]
    tx=[sum((p[l]*(u[l]*arb(l*(l+1)//2).sqrt()) for l in range(N)),
           acb_poly([])) for u in zip(*D)]
    return T,px,tx


def bounds_on(lo,hi,u,du):
    # A shifted polynomial for each initial block reduces dependency loss.
    center=arb((lo+hi)/2)
    shift=acb_poly([center,1])
    pp=[v(shift) for v in px]
    tt=[v(shift) for v in tx]
    area=0
    stack=[(Q(0),(hi-lo)/2,0)]
    leaves=depth=0
    while stack:
        mid,hw,j=stack.pop()
        x=arb(mid,hw)
        P=[a(x)+BOX*ep for a in pp]
        if (gram(T*arb(u**2)-dot(P)) and
             (du is None or gram(T*arb(du**2)-dot([a(x)+BOX*ep*(N+1) for a in tt])))):
            leaves+=1
            depth=max(depth,j)
            area+=2**(16-j)
        else:
            if j>=12:
                print("FAILED bound",lo,hi,u,du,mid,flush=True)
                return False
            stack.extend((mid+z*hw/2,hw/2,j+1) for z in (1,-1))
    assert area==2**16
    print("PASS bound",lo,hi,u,du,leaves,depth,flush=True)
    return True


p,b,q,g,ep,eq,ef=prepare()
T,px,tx=projection()
ranges=[
    (Q(0),Q(1,7),Q(87,1000),None),
    (Q(1,7),Q(1,6),Q(96,1000),Q(22,100)),
    (Q(1,6),Q(1,5),Q(116,1000),Q(265,1000)),
    (Q(1,5),Q(1,4),Q(144,1000),Q(335,1000)),
    (Q(1,4),Q(3,10),Q(176,1000),Q(415,1000)),
    (Q(3,10),Q(7,20),Q(212,1000),Q(475,1000)),
    (Q(7,20),Q(2,5),Q(248,1000),Q(56,100)),
    (Q(2,5),Q(9,20),Q(30,100),Q(69,100)),
    (Q(9,20),Q(1,2),Q(35,100),Q(81,100))]



def screen(row):
    lo,hi,cp,cd=row
    scale=arb(Cq*cp)
    center=arb((lo+hi)/2)
    shift=acb_poly([center,1])
    # Form radial polynomials summed against each monomial in t.
    poly=[acb_poly([1]),acb_poly([0,1])]
    for l in range(1,len(g)-1):
        poly.append(((2*l+1)*poly[l]*poly[1]-l*poly[l-1])*arb(Q(1,l+1)))
    coeff=[a(shift) for a in g]
    rows=[sum((coeff[l]*poly[l][j] for l in range(j,len(g))),acb_poly([]))
          for j in range(len(g))]
    @lru_cache(None)
    def correction(mid,h):
        p=acb_poly([f(arb(mid,h)) for f in rows])
        return p,p.derivative()
    def ok(mid,h,t,v):
        x=arb(mid,h)+center
        y=arb(t,v)
        B,D=correction(mid,h)
        f=B(y)+BOX*ef
        if abs(f)+scale<1:
            return True
        if cd is None:
            return False
        sd=arb(Cq*cd)
        z=(1-y*y).nonnegative_part().sqrt()
        u=D(y)+BOX*ef
        if z*(K/x-abs(u))>sd:
            return True
        a=-(I*K*(y-1)/x).exp()
        return abs(a-f)>scale or z*abs(I*K*a/x-u)>sd
    def chart(mid,h,t,v,j):
        if ok(mid,h,t,v):
            return 1
        if j==7:
            return 0
        count=0
        for a in (-1,1):
            for b in (-1,1):
                rest=chart(mid+a*h/2,h/2,t+b*v/2,v/2,j+1)
                if not rest:
                    return 0
                count+=rest
        return count
    result=[]
    for j in range(40):
        count=chart(Q(0),(hi-lo)/2,Q(2*j-39,40),Q(1,40),0)
        result.append(count)
    print("screen",lo,hi,"".join("+" if n else "x" for n in result),sum(result),flush=True)
    return result

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    checkq()
    expected=[(0,0),(0,0),(0,1),(1,1),(1,1),(2,2),(3,5),(7,8),(10,13)]
    for row,(left,right) in zip(ranges,expected):
        assert bounds_on(*row)
        result=screen(row)
        assert all(result[left:40-right])
    print("PASS all listed continuous exclusion regions")
