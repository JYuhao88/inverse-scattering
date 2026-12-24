"""Diagnose inner-wall axis rays for the two remaining exact decimals."""
from joint_tube import A,C,Path,geometry,comb,np

def seeds():
    file,=Path('experiments/devcloud/joint-1459').glob('*f19e58af.txt')
    for s in file.read_text().splitlines():
        if s.startswith(("finepoint 50b-4 ","finepoint 50b-0 ")):
            _,tag,payload=s.split(' ',2)
            yield tag,payload

def check(tag,s):
    R,d,b,c,h,p=geometry(s)
    d+=1
    b=float(b)
    R=float(R)
    c={m:complex(t) for m,t in c.items()}
    c[0]=R
    p=[c.get(m,0)+c.get(-m,0).conjugate() for m in range(-d,d+1)]
    def F(z): return sum(v*z**m for m,v in c.items())
    print('geometry',tag,b,b*b,sum(abs(t) for m,t in c.items() if m))
    for w in np.roots(p[::-1]):
        t=abs(w)
        if t<=1:continue
        a=w/t
        X=np.linspace(b,t*b*b,900)
        Y=np.linspace(1,t,400)
        f=F(a*X)
        g=np.conj(F(a/Y))
        H=F(a*Y)+g
        u=F(a*np.linspace(t,t*b*b,512))
        T=np.linspace(0.,t*b*b,1800)
        T=T[T>=1]
        Z=F(a*T)
        print('root',round(t,4),round(np.angle(a),4),
            *[round(x,3) for x in (min(f.real),min(abs(f-R)),min(abs(f+R)),min(np.diff(u.real))*511/(t*b*b-t),
            min(H[:-1].real),max(f.real),min(abs(H[:-1])),min(abs((Z[:,None]+g[None,:])[T[:,None]>=Y[None,:]+.01])))])
if __name__=='__main__':
    for tag,s in seeds(): check(tag,s)
