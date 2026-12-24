"""Pure plane wave pressure fitting with feasible tangent inequalities. DevCloud."""
import axial_shell as ax
from axial_shell import np,la,optimize,argparse,json,show,report,evaluate,project


def step(z,p,x,radius):
    data,r,M,N = x[:4]
    H = M.T@M
    g = M.T@r
    rho = 1.e-9
    U,S,V = la.svd(M,full_matrices=False)
    while True:
        y = -V.T@((U.T@r)*S/(S*S+rho))
        if la.norm(y)<=radius:
            break
        rho *= 1.55
    # margin at every polar angle, curvature remainder depends on abs(coeff)
    m = len(z)//2
    j = np.arange(m+1)
    t = np.cos(np.arange(129)*np.pi/128)
    W = ax.legvander(t,m)*np.sqrt(2*j+1)
    d = np.eye(len(z))
    da,db = [np.column_stack(h) for h in zip(*(ax.coeff(k) for k in d))]
    D = np.vstack((W@da,W@(db-da),-W@db))
    margin = D@z+np.repeat([-.32,-.70,p.B-.70],len(W))
    if min(margin+D@N@y)>.08:
        return N@y
    C = D@N
    off = np.maximum(margin-.05,.42*margin)
    h = H+rho*np.eye(len(y))
    scale = max(la.norm(g),1.e-7)
    out = optimize.minimize(lambda v:(.5*v@h+g)@v/scale,np.zeros_like(y),
        jac=lambda v:(h@v+g)/scale,method="SLSQP",
        constraints=[dict(type="ineq",fun=lambda v:off+C@v,jac=lambda v:C),
                     dict(type="ineq",fun=lambda v:radius**2-v@v,jac=lambda v:-2*v)],
        options={"ftol":1.e-11,"maxiter":100})
    return N@(out.x if out.success else y)


def drive(p):
    a,b = ax.crossing(p.i,p.j)
    assert b-a<3*np.pi
    z = np.zeros(2*p.order+1)
    z[0],z[p.order+1] = a,b
    p.B = b+5.

    print("start",vars(p),a,b,flush=True)
    print("pressure eig gap inner shell outer qnorm qphase camp phase sigT sigJ grad qtail Gtail")
    z = project(z,p)
    x = evaluate(z,p)
    show("initial",x)
    radius = .6
    for l in range(p.count):
        while radius>2.e-5:
            dz = step(z,p,x,radius)
            try:
                trial = project(z+dz,p)
                u = evaluate(trial,p)
                if u[0][0]<x[0][0]-1.e-10 and u[0][9]>p.floor:
                    z,x = trial,u
                    show(l+1,u)
                    radius = min(1.45*radius,1.5)
                    break
                if u[0][9]<=p.floor:
                    print("phase limiting",l,u[0][9])
            except ArithmeticError as ex:
                print("reject",l,str(ex),radius,flush=True)
            radius *= .48
        else:
            print("stop",l,flush=True)
            break
        if (l+1)%20==0 and l+1<p.count:
            report(z,p,x)
    report(z,p,x)


if __name__=="__main__":
    parser = argparse.ArgumentParser()
    for name,value in dict(m=23,l=12,order=8,count=58,floor=.04).items():
        parser.add_argument("--"+name,type=type(value),default=value)
    p = parser.parse_args()
    for i,j in [(0,4),(2,6),(3,7),(1,5)]:
        p.i,p.j = i,j
        try:
            drive(p)
        except (ArithmeticError,ValueError) as exc:
            print("case failed",i,j,str(exc),flush=True)
