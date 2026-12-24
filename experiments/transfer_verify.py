"""Independent fixed-shape resolution study of the two retained floating doublets.
Deliberately do not retune a single geometric parameter. Run on DevCloud.
"""
import transfer_torus as tt
from transfer_torus import np, la, SimpleNamespace, row, eblock
from transfer_skew import report
from pathlib import Path

def fixed(z,p):
    f,T=eblock(z,p)
    return la.svdvals(T[:,[1,5,6]])[-1],la.norm(f)
tt.adjust=fixed
base=Path(__file__).parent/'devcloud'/'transfer-1428'
def lines(tail,prefix):
    f,=base.glob('*'+tail+'.txt')
    s,=[s for s in f.read_text().splitlines() if s.startswith(prefix)]
    return np.array(s.split()[2:],float)
x=lines('581f6dcb','z 17 ')
z=np.r_[x[:3],x[21:31]]
print("l m n l2 l3 score guard clearance sig err cond0 cond1 condO probe min max ratio radial axial purePressure pureProjected pureTrace")
for y in [lines('379400be','z 16 9.'),z]:
    row("input",*y)
    for l,m,n in [(12,17,144),(17,17,160),(17,22,192),(18,28,224),(18,34,256)]:
        p=SimpleNamespace(l=l,m=m,n=n,steps=n+32)
        b,T=eblock(y,p)
        row("check",l,m,n,*b[:2],*report(y.copy(),p))
