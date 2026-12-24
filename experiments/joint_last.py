"""True star test using pointwise Re f bounds. Final two aperture stops."""
from joint_tube import A,C,Path,run,geometry

def realtest(tag,payload):
    R,d,b,c,h,p=geometry(payload)
    n=8192
    for r in (A(1),b):
        a={m:u*r**(m-1) for m,u in c.items()}
        a0,a1,a2=[sum(abs(u)*abs(m-1)**j for m,u in a.items()) for j in range(3)]
        b0,b1,b2=[sum(abs(u)*abs(m)*abs(m-1)**j for m,u in a.items()) for j in range(3)]
        loss=(A.pi()/n)**2/2
        rg=R-r*a0
        re=A(1000)
        star=A(1000)
        for j in range(n):
            w=C(0,2*j*A.pi()/n).exp()
            row=[(m,u*w**(m-1)) for m,u in a.items()]
            F=sum(q for m,q in row)
            G=sum(m*q for m,q in row)
            re=min(re,(F.real-loss*a2).lower())
            star=min(star,((G*F.conjugate()).real-loss*(a0*b2+2*a1*b1+a2*b0)).lower())
        print("wall",tag,r,re,rg,star,flush=True)
        assert re>0 and rg>0 and star>0
    print("physical",tag,flush=True)

def main():
    root=Path('experiments/devcloud/joint-1459')
    file,=root.glob('*f19e58af.txt')
    ok=[]
    for s in file.read_text().splitlines():
        if not s.startswith(("finepoint 50b-4 ","finepoint 50b-0 ")): continue
        _,tag,payload=s.split(' ',2)
        realtest(tag,payload)
        for j in range(3,8):
            if run(tag,payload,A(10)**(-j)):
                ok.append(tag)
                break
    print("complete",ok)
if __name__=="__main__":main()
