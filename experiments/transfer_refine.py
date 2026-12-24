"""Repair a poorly conditioned choice of three controls by using the whole tangent.
Run on DevCloud. Discretization study only.
"""
from transfer_torus import np, la, seed, row, SimpleNamespace, eblock
from transfer_skew import report
from pathlib import Path
def step(z,p):
    w=np.array([0,.025,.1,.1,.1,.5,.5,.25,.25,.2,.2,.15,.15])
    f,A=eblock(z,p)
    B=A*w
    s=la.svdvals(B)[-1]
    if la.norm(f)<1.e-10:
        return None
    u=la.lstsq(B,f)[0]
    for j in range(10):
        x=z-w*u/2**j
        if la.norm(eblock(x,p)[0])<la.norm(f)*(1-.2/2**j):
            row('step',p.l,la.norm(f),s,la.norm(u),j)
            return x
    raise ValueError("line search")

def tryrefine(z):
    for l in [6,7,8,10,13,16]:
        n=8*l+16
        p=SimpleNamespace(n=n,l=l,m=l,steps=n+64)
        try:
            for i in range(18):
                u=step(z,p)
                if u is None:
                    break
                z=u
            else:
                raise ValueError("iteration")
            row("z",l,*z)
            row("check",l,*report(z.copy(),p))
        except (ValueError,ArithmeticError,la.LinAlgError) as ex:
            print("failure",l,str(ex),flush=True)
            return

if __name__=="__main__":
    print("check l score guard clearance sig err cond0 cond1 condO probe min max ratio radial axial purePressure pureProjected pureTrace")
    base=Path(__file__).parent/"devcloud"/"transfer-1428"
    f,=base.glob("*-ab225354.txt")
    for line in f.read_text().splitlines():
        if line.startswith("geometry"):
            tryrefine(np.array(line.split()[4:],dtype=float))
    for b in [.1,.2,.3]:
        tryrefine(seed(5.5,18.,b,.02))
