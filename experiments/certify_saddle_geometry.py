"""Recheck both phases and the geometry of the archived centre graphs.
Use the printed decimal coefficients, not bounds on any true root."""
from pathlib import Path
import json
from flint import arb
import certify_saddle as cs
assert cs.aa>0 and cs.bb>0
print('both phases certified')
log=Path(__file__).resolve().parent/'devcloud/saddle-1414/20261222T044417Z-2816b953.txt'
cases=[]
for line in log.read_text().splitlines():
    if not line.startswith("result "):continue
    data=json.loads(line[7:],parse_float=str)
    n=data['n']
    R=arb(data['R'])
    z=list(map(arb,data['z']))
    assert len(z)==4*n+3 and R>arb("1e16")
    info=[]
    for i,r in enumerate([cs.a,cs.b]):
        s=z[i*(2*n+1):(i+1)*(2*n+1)]
        mag=[2*(x*x+y*y).sqrt() for x,y in zip(s[1:n+1],s[n+1:])]
        shift=abs(s[0])+sum(mag)
        slope=sum((k+1)*v for k,v in enumerate(mag))
        assert shift<arb('.002') and slope<arb('.02')
        info.extend([shift,slope,mag[2]])
    print('geometry',data['R'],n,*(a.str(6) for a in info))
    if n==19 and R<arb('1e17'):
        assert info[2]>arb('.00004')
        print('inner radial third harmonic proves noncircle')
    cases.append((data['R'],n))
assert len(set(cases))==12
print('geometry bounds only, not field or stationarity enclosures')
