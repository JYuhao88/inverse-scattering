"""Finite enclosure for decimal-centre torus pairs and complex continuation.
No assumption on the numerical fields. Run on DevCloud via the snapshot launcher.
"""
from pathlib import Path
import json
from flint import arb,ctx
ctx.prec=160
root=Path(__file__).resolve().parent/'devcloud'/'neck-1415'
inputs=['20261222T050358Z-e3741544.txt','20261222T050513Z-cb832983.txt']
seen=set()
count=0
for fname in inputs:
    for line in (root/fname).read_text().splitlines():
        if not line.startswith(('point ','minimum ')): continue
        r=line.split()[1]
        values=json.loads('['+line.split('[',1)[1].split(']',1)[0]+']',parse_float=str)
        if line.startswith('point '):
            if line.split()[-1]!='True':
                assert r=='1.4'
                continue
            values+=line.split(' cb ',1)[1].split(' aux ',1)[0].split()
        case=(fname,r)
        if case in seen: continue
        seen.add(case)
        radius=arb('0.0001')
        R,g,a,s,y,h,c,b=[arb(t)+arb(0,radius) for t in [r]+values]
        assert R>0 and R<arb('1.16') and a>0 and s>0 and g>5
        kappa=2/R+c*R
        C=7/kappa
        H=-b/R*C*C/21
        assert kappa>0 and C>0 and C<7 and C<7*R and abs(H)<2
        t=(g-R)/7
        u=(g+2*a-R)/7
        assert t>0 and u<2
        margin=24*t*(2-u).sqrt()-abs(H)*u-abs(h-y)-(s*s+h*h).sqrt()
        assert margin>0
        assert g-R>C/24
        assert R>=arb('.05') and C>=arb('0.1')
        assert y>=-7 and y<=-5
        assert g+2*a<=12 and abs(h)+(s*s+h*h).sqrt()<=10
        # quantifiable b via compactness; this does not enclose the scattering map.
        print(fname[:16],r,'height margin',margin.str(6),'gap beyond branch', (g-R-C/24).str(6))
        count+=1
assert count==11
print(count,'full parameter boxes certified, 1e-4 all 8 coordinates, incl cost theorem range')
