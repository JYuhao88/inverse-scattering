"""Exploratory double precision search for a bound on the real single layer.

No interval claims. Only a finite mesh in radius is sampled here.
"""
import math
import numpy as np

r = np.r_[np.arange(0.001, 8, 0.002), np.arange(8.01, 33, 0.02)]
cosine, sine = np.cos(r), np.sin(r)


def cap(c, nu):
    return c * (1 + nu*c + (nu*c)**2/3)


def costs(c, nu):
    s = cap(c, nu)
    t = 0
    for _ in range(12):
        t -= (t*math.exp(t) - nu*s)/((t+1)*math.exp(t))
    m = s*s*math.exp(-t)/(2*nu)
    p = cap(c, math.hypot(nu, 1))
    return s, m, p


def trial(c, nu, a, b, d):
    s, m, p = costs(c, nu)
    x = (a*s + d*m + math.hypot(a*s-d*m, 2*b*math.sqrt(s*m)))/2
    return x+math.sqrt(p*(p+c))/(math.pi*2**(1/3)), x


def envelope(nu):
    ex = np.exp(-nu*r)
    f = (ex-cosine)/r
    fp = (-nu*ex+sine-f)/r
    fpp = (nu*nu*ex+cosine-2*fp)/r
    gamma = (1+nu**2)/2
    for scale in np.arange(0.95, 3.41, 0.025):
        h = np.maximum(1-r/scale, 0)
        for n in (2, 3, 4):
            g = f + gamma*scale/n*h**n
            gp = fp - gamma*h**(n-1)
            gpp = fpp + gamma*(n-1)/scale*h**(n-2)*(h > 0)
            yield (scale,n,np.abs(g).max(),np.abs(gp).max(),
                   max(np.abs(gpp).max(), np.abs(gp/r).max()))


if __name__ == '__main__':
    result = []
    for nu in np.arange(0.15, 0.831, 0.01):
        options = list(envelope(nu))
        for c in (0.616, 0.65, 0.68, 0.7, 0.72, 0.75, 0.8):
            best = min((*trial(c,nu,a,b,d), nu, scale,n,a,b,d)
                       for scale,n,a,b,d in options)
            result.append((c, best))
    print("Columns c, combined bound (want < 1), coercivity loss, nu, cutoff, power, three kernel suprema")
    for c in sorted(set(c for c, _ in result)):
        print(c, *(round(float(z),7) for z in min(v for k,v in result if k == c)))
