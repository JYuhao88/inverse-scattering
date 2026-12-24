"""Conditioning of interior probes for the non-round continuation."""
from oval_wall import trial,cone,R,S,row,np

data=[(4.211739053726,.002246077080562,.15),(4.155633295092,.002920775081642,.3),(4.082772736607,.003065746328966,.45),(4.000001951954,.002996295312829,.60),(3.910211235544,.00284456281558,.75)]

if __name__=='__main__':
    for x in data:
        for side in (S,1):
            a,b,c=x[0]*side,x[1]/side,x[2]/side**2
            for h,m in [(.52,60),(.63,88),(.71,128),(.78,180)]:
                k=6
                X,p,e,l=trial(R,a,b,c,a*h,m,k,384)
                rad,z,_=cone(p,k)
                H=max(abs(p[k-1:k+2]))
                row('probe',x[2],side,h,m,k,rad,z,e,l,H,
                    ((.85*rad/3/(2*k-1))*(1-e)-e*H)/l)
    print('complete')
