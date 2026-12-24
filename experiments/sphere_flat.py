"""Select a real latitude basis cancelling even input multipoles.
Only candidate selection, the solved LP weights are not used as a proof.
"""
from sphere_multilat import get_matrix,np,linprog,json
from scipy.linalg import qr
def run(C,lo,hi,L,H,keep):
    t=(lo+hi)/2+(hi-lo)/2*np.cos(np.pi*np.arange(721)/720)
    t[0],t[-1]=hi,lo
    rows=([0,1] if keep else [])+[j+2 for j in range(L,H+1,2)]
    mat=C@np.polynomial.legendre.legvander(np.r_[1.,t],C.shape[1]-1).T
    P=mat[rows]
    P/=abs(P).max(axis=1)[:,None]
    D=np.column_stack((P[:,1:],-P[:,1:]))
    out=linprog(np.ones(D.shape[1]),A_eq=D,b_eq=-P[:,0],method="highs-ds",
        options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
    sel=[]
    if out.success:
        w=out.x[:len(t)]-out.x[len(t):]
        sel=list(np.flatnonzero(abs(w)>0))
    if len(sel)<len(rows):
        # Complete or replace a deficient basis.
        residual=D[:,:t.size].copy()
        if sel:
            u=np.linalg.qr(D[:,sel])[0]
            residual-=u@(u.T@residual)
        sel.extend(qr(residual,pivoting=True)[2][:len(rows)-len(sel)])
    if len(sel)!=len(rows):return
    try:
        w=np.linalg.solve(D[:,sel],-P[:,0])
    except np.linalg.LinAlgError:return
    x=mat[:,0]+mat[:,1:][:,sel]@w
    x[rows]=0.
    print("basis",lo,hi,L,H,keep,"LP",out.success,"cond",np.linalg.cond(D[:,sel]),"tv",abs(w).sum(),
        "corr",x[:2],"max",abs(x[2:]).max(),"arg",abs(x[2:]).argmax(),"f2",np.linalg.norm(x[2:]),flush=True)
    print("cols",json.dumps([lo,hi,L,H,keep,t[sel].tolist()]),flush=True)
if __name__=="__main__":
    C=get_matrix()
    for L in (4,6,8,10,12,14):
        for keep in (True,False):
            run(C,-1.,.95,L,100,keep)
    for lo,hi in ((-.99,.99),(-.95,.95)):
        for L in (8,14):
            run(C,lo,hi,L,102,True)
