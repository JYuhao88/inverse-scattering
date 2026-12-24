"""Local two-objective search from a projected near match. DevCloud only."""
import gram_shell as gs
from gram_shell import (spectrum, measure, report, linalg, np, argparse, vector,
                        starlike, Path, sqrt, json, project)


def model(a,p,free):
    J,r = a['J'],a['r']
    N,z,c = a["N"],a["z"],a["c"]
    j = N.shape[1]
    if free:
        basis = linalg.null_space(vector(a['C'])[None,:])*.3*linalg.norm(a['C'])
        B = basis[:2]+1j*basis[2:]
        G = spectrum(z,p,True)[3]
        freq = abs(np.fft.fftfreq(p.n)*p.n)
        w = np.exp(p.width*freq)/(p.n*sqrt(22))
        DG = vector(np.fft.fft(G@B,axis=0)*w[:,None])
        J = np.column_stack((J[:,:j],DG,J[:,j+1:]))
    else:
        B = np.zeros((2,1))
    size = J.shape[1]
    grad = np.r_[np.zeros(size-2*len(c)),vector(c)/linalg.norm(c)]
    wall = np.zeros(size)
    if min(starlike(z,z[1])) < .13:
        def guard(x):
            return min(starlike(x,x[1]))
        for k,vec in enumerate(N.T):
            wall[k] = (guard(z+1.e-6*vec)-guard(z-1.e-6*vec))/2.e-6
    return J,r,grad,wall,B


def direction(a,p,free,reg):
    J,r,grad,wall,B = model(a,p,free)
    n = J.shape[1]
    L = linalg.cho_factor(J.T@J+reg*np.eye(n))
    def inv(y):
        return linalg.cho_solve(L,y)
    u = J.T@r
    G = np.column_stack((u,grad))
    if linalg.norm(wall)>1.e-10:
        x = inv(wall)
        G = G-wall[:,None]*((x@G)/(wall@x))
    d = [inv(g)/sqrt(g@inv(g)) for g in G.T]
    angle = d[1]@G[:,0]/sqrt(G[:,0]@inv(G[:,0]))
    v = -d[0]-d[1]
    v /= max(linalg.norm(v),1.e-15)
    maximum = min(1.,-.9*(u@v)/linalg.norm(J@v)**2)
    return v,B,maximum,angle,u@v,grad@v


def move(a,v,B,p,free):
    N,z,c = a["N"],a["z"],a["c"]
    j = N.shape[1]
    x = project(z+N@v[:j],p)
    delta = v[-2*len(c):].reshape(2,-1)
    C = a['C']
    if free:
        b = C+B@v[j:j+3]
        C = b*linalg.norm(C)/linalg.norm(b)
    return measure(x,c+delta[0]+1j*delta[1],p,(a['X'],C),0. if free else .3*v[j])


def run(p):
    src, = (Path(__file__).parent/"devcloud/double-1440").glob("*52642497.txt")
    row = [x for x in src.read_text().splitlines() if x.startswith("point ")][2]
    z,b,_ = map(np.array,json.loads(row[6:]))
    c = b[:49]+1j*b[49:]
    start = measure(project(z,p),c,p)
    report("start",start)
    gs.check(start,p)
    for free in (False,True):
        a = start
        reg = 1.e-7
        print("free",free,flush=True)
        for j in range(p.limit):
            accepted = False
            for trial in range(4):
                v,B,h,angle,df,dc = direction(a,p,free,reg)
                if j==0:
                    print("initial differential",h,angle,df,dc)
                while h>=1.e-6:
                    try:
                        t = move(a,h*v,B,p,free)
                        if all(t["vals"][k]<a["vals"][k] for k in (0,1,2)) and t["vals"][6]>.04:
                            a = t
                            report(j+1,a)
                            accepted = True
                            break
                    except ArithmeticError:
                        pass
                    h *= .45
                if accepted:
                    break
                reg *= 10
            if not accepted:
                print("end",angle,df,dc,reg)
                break
            if h<.01:
                reg = min(1.e-2,reg*2.5)
        gs.check(a,p)


if __name__ == "__main__":
    run(argparse.Namespace(n=84,m=15,l=13,steps=106,count=96,deg=48,limit=25,width=.14,equal=False))
