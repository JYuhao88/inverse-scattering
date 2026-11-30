# Odd equatorial derivative and continuation for a sound-soft sphere

Let \(B_a(c)\) be the sound-soft inner obstacle and use coordinates centered at \(c\) with \(z\) the incident direction. Normalize the incident plane wave to \(e^{ikz}\), which only changes a constant phase from another choice of origin. Write
\[
 b=ka,\qquad t=kr,\qquad
 O(\rho,z)=\frac{u(\rho,z)-u(\rho,-z)}{2i},\qquad
 H(r)=\partial_z O(r,0).
\]
Here \(u\) is the total field of the ball and \(O\) has incident field \(\sin(kz)\).

For **every \(0<ka\le 12\)** and every exterior equatorial radius \(r>a\), the following lower bound holds:
\[
 \operatorname{Re} H(r)\ \ge\ \frac{k}{20}\left(1-\frac ar\right)>0. \tag{1}
\]
Consequently a smooth bounded sound-soft obstacle that strictly contains the closed ball, has connected exterior, and is invariant under reflection in \(z=0\) has a different far field for this plane wave. In fact, choose any equatorial ray from the center and its first exit point on the outer boundary, at radius \(r>a\). At that point the normal is fixed by reflection and the vertical vector is tangent. Equal far fields would make the trace of \(u\) vanish there and on the whole outer boundary, by Rellich and unique continuation. It would make \(\partial_z u=iH\) vanish at the exit point, contradicting (1). This test makes no axial or convexity assumption on the outer obstacle.

A separate [upstream bound](sphere-upstream-certificate.md) gives the same strict-enclosure exclusion through $ka=12$ for an outer body of arbitrary symmetry.

## Weak enclosure with contact

Suppose the comparison obstacle is connected and contains the open ball, with boundary contact allowed. The same conclusion holds through \(ka=12\) unless the obstacles coincide. At an equatorial exit with \(r=a\), use the punctured continuation below and the even analytic function \(G(\rho,z)=\operatorname{Re}(O(\rho,z)/z)\), defined on \(z=0\) by \(\operatorname{Re}H(\rho)\). The sphere is a zero sheet of \(G\) near the contact, so \(G(a,0)=0\). From (1), \(\partial_\rho G(a,0)\ge k/(20a)>0\). Equal far fields give \(O=0\) on the comparison boundary. They give \(G=0\) there off the equator and also at the equator by continuity, since the vertical tangent ensures nearby off-equator boundary points. The implicit function theorem now identifies the comparison boundary near contact with the sphere.

The matching boundary is analytic by the [analytic graph argument](analytic-boundary.md), using the punctured continuation to cover contacts. Thus the boundary component containing this spherical patch equals the sphere. Since the comparison obstacle is connected and contains the ball, it equals the ball. With disconnected comparisons this argument identifies the enclosing component. It leaves open components lying away from the equator.

## Exact radial mode formula

Use the outgoing partial wave expansion of the ball from [sphere-inner.md](sphere-inner.md), with \(\mu=z/\sqrt{\rho^2+z^2}\), and put
\[
 A_\ell(b,t)=\frac{t h_\ell^{(1)}(t)}{b h_\ell^{(1)}(b)},\qquad
 c_\ell=(2\ell+1)|P'_\ell(0)|,\qquad
 v_\ell(b)=\frac{c_\ell j_\ell(b)}b\quad(\ell\text{ odd}).
\]
At \(z=0\), \(\partial_z=r^{-1}\partial_\mu\) for the spherical representation. The odd mode \(\ell=2m+1\) has phase \(i^\ell\) and \(P'_\ell(0)\) has sign \((-1)^m\), from the derivative of the Legendre generating function at zero. Thus \(i^{\ell-1}P'_\ell(0)=|P'_\ell(0)|\). The incident expansion differentiated in \(\mu\) at \(t=b\) yields \(\sum_{\ell\ \mathrm{odd}} c_\ell j_\ell(b)=b\). With the factor \(1/i\) in \(H=\partial_z u/i\), this gives the exact identity
\[
 \frac{H(r)}k=1-\left(\frac bt\right)^2
                  \sum_{\ell\ \mathrm{odd}}v_\ell(b) A_\ell(b,t),
 \qquad \sum_{\ell\ \mathrm{odd}}v_\ell(b)=1. \tag{2}
\]
The series converge absolutely, including after one angular derivative, by factorial decay of \(j_\ell(b)\), the Hankel ratio bound below, and the polynomial bound \(\sup_{\mu\in[-1,1]}|P'_\ell(\mu)|\le\ell^2\). [DLMF plane-wave expansion](https://dlmf.nist.gov/10.60.E7) · [DLMF Legendre generating function](https://dlmf.nist.gov/18.12)

For the Hankel polynomials define
\[
 F_\ell(x)=x^2|h_\ell^{(1)}(x)|^2
   =\sum_{p=0}^{\ell} C_{\ell p}x^{-2p},\qquad
 C_{\ell p}=\frac{(2p)!(\ell+p)!}{4^p(p!)^2(\ell-p)!}.
\]
Every coefficient is positive and \(C_{\ell 0}=1\). If \(t\ge b\), write \(A_\ell(b,t)=R_\ell(t)e^{i\theta_\ell(t)}\) with \(R_\ell(b)=1,\ \theta_\ell(b)=0\). The radial amplitude is \(\sqrt{F_\ell(t)/F_\ell(b)}\le1\), and the Bessel Wronskian gives \(\theta'_\ell(t)=1/F_\ell(t)\in(0,1]\). Also
\[
 -R_\ell'(t)
 =\frac{\sum_{p=1}^\ell p C_{\ell p}t^{-2p-1}}{\sqrt{F_\ell(t)F_\ell(b)}}
 \ \le\ \sum_{p=1}^\ell p C_{\ell p} b^{-2p-1}.
\]
Use \(1-\cos s\le(147/200)s\) for \(s\ge0\) from [sphere-inner.md](sphere-inner.md). Since \(0\le\theta_\ell(t)\le t-b\) and \(0<R_\ell\le1\), we obtain
\[
 1-\operatorname{Re} A_\ell(b,t) \le (t-b)\Gamma_\ell(b),\qquad
 \Gamma_\ell(b)=\frac{147}{200}+
                 \sum_{p=1}^{\ell}p C_{\ell p} b^{-2p-1}. \tag{3}
\]
The function \(\Gamma_\ell\) is nonincreasing. [DLMF Hankel sum of squares](https://dlmf.nist.gov/10.49.iv) · [DLMF Wronskian](https://dlmf.nist.gov/10.50.E1)

Writing \(q_\ell=\max(0,-v_\ell)\), the nonnegative part of the weights in (2) can only increase the lower bound obtained by replacing each of its \(\operatorname{Re} A_\ell\) by \(1\). Thus, with
\[
 Q(b)=b\sum_{\ell\ \mathrm{odd}} q_\ell(b)\Gamma_\ell(b)
      =\sum_{\ell\ \mathrm{odd}}c_\ell\max(0,-j_\ell(b))\Gamma_\ell(b),
\]
we have
\[
 \operatorname{Re}(H/k)
  \ge\frac{(t-b)\big(t+b-bQ(b)\big)}{t^2}. \tag{4}
\]
Any \(Q(b)\le39/20\) gives (1), since \(t+b-bQ(b)\ge t-(19/20)b\ge t/20\). More generally, \(Q(b)<2\) is a sufficient pointwise frequency test. It is a finite sum at each \(b\), by the first-zero lower bound below.

## Signs and an exact rational certificate through \(ka=12\)

Write \(\alpha_\ell\) for the first positive zero of \(j_\ell\). The equation for \(v=xj_\ell(x)\) is \(v''+ (1-\ell(\ell+1)/x^2)v=0\), and \(v\) and \(v'\) start positive at the origin. Consequently \(\alpha_\ell>\sqrt{\ell(\ell+1)}\) for \(\ell\ge1\): as long as \(v>0\) below the turning radius, \(v''\ge0\), so the solution cannot reach zero. The first zeros strictly increase with \(\ell\) by the Wronskian comparison in [sphere-inner.md](sphere-inner.md), starting from \(\alpha_0=\pi\). Consecutive positive zeros for \(\ell\ge1\) are separated by more than \(\pi\), by integrating the same ODE between two zeros and applying the one-dimensional Dirichlet Poincaré inequality. In particular \(\alpha_9>9\), and at most one zero of \(j_9\) can occur before or at \(12\). The exact lower bound \(j_9(12)>1/10\) verified below excludes a zero there or earlier, since the zeros are simple. Thus only \(\ell=1,3,5,7\) can have negative \(j_\ell(b)\) for \(b\le12\). Their constants \(c_\ell\) are \(3,21/2,165/8,525/16\), obtained from \(z(1+z^2)^{-3/2}\), the derivative generating function at the equator. [DLMF spherical Bessel equation](https://dlmf.nist.gov/10.47.E1) · [DLMF behavior at zero](https://dlmf.nist.gov/10.52.E1)

For \(0<b\le\pi\), \(Q=0\). Since \(\alpha_3>\pi>3\) and the next zero is more than \(\pi\) farther out, \(j_3(6)>0\) also proves \(\alpha_3>6\). The sign at 6 is checked below. For \(\pi<b\le6\) only \(\ell=1\) can contribute. The formula \(j_1(b)=\sin b/b^2-\cos b/b\) gives \(c_1|j_1(b)|\le4/3\) for \(b\ge3\), and \(\Gamma_1(b)\le147/200+1/27<4/5\). Hence \(Q(b)<16/15\) on this range. [DLMF explicit low-order formulas](https://dlmf.nist.gov/10.49.E2)

For \(6\le b\le12\), use cells \([x,x+1/200]\) with \(x=6+i/200\) and \(0\le i<1200\). The Legendre integral of the plane wave gives
\[
 j_\ell(b)=\frac{1}{2i^\ell}\int_{-1}^1 e^{ib\mu}P_\ell(\mu)\,d\mu,\qquad
 |j'_\ell(b)|\le\tfrac12\int_{-1}^{1}|\mu|\,d\mu=\tfrac12 .
\]
Write \(L_\ell(x)\) for the spherical Bessel power series truncated after term indexed 25, including index 0. This is a lower bound at \(0<x\le12\). The absolute term ratio at index \(p\) is \(x^2/(2(p+1)(2\ell+2p+3))\), which is below \(1\) from \(p=25\) onward, and the first omitted term is positive. Hence each cell satisfies
\[
 Q(b)\ \le\
 \sum_{\ell\in\{1,3,5,7\}}
      c_\ell \max\{0,-L_\ell(x)+1/400\}\,\Gamma_\ell(x).
 \tag{5}
\]
All terms on the right are rational. The following checker uses only exact integer and rational arithmetic. Its six asserted caps apply on the consecutive unit intervals starting at 6. It also checks the two sign inputs. [DLMF spherical Bessel power series](https://dlmf.nist.gov/10.53.E1)

```python
from fractions import Fraction as Q
from math import factorial

def lower_j(ell, x):
    term = x**ell
    for d in range(1, 2 * ell + 2, 2):
        term /= d
    total = term
    for p in range(1, 26):
        term *= -x*x / (2*p*(2*ell + 2*p + 1))
        total += term
    return total

def gamma(ell, x):
    total = Q(147, 200)
    for p in range(1, ell + 1):
        coefficient = Q(
            factorial(2*p) * factorial(ell+p),
            4**p * factorial(p)**2 * factorial(ell-p),
        )
        total += p * coefficient / x**(2*p + 1)
    return total

weights = [(1, Q(3)), (3, Q(21, 2)), (5, Q(165, 8)), (7, Q(525, 16))]
caps = [Q(2, 5), Q(17, 20), Q(1), Q(5, 4), Q(8, 5), Q(39, 20)]
assert lower_j(3, Q(6)) > 0
assert lower_j(9, Q(12)) > Q(1, 10)

for i in range(1200):
    x = Q(6) + Q(i, 200)
    bound = sum(
        c * max(Q(0), -lower_j(ell, x) + Q(1, 400)) * gamma(ell, x)
        for ell, c in weights
    )
    assert bound < caps[i // 200]
```

Lean checks the passage from the signed-mode budget to (4)'s margin and the negative-weight estimate used on each cell, taking the expansion and mode loss bounds as inputs. [SphericalOddRay.lean](../InverseScattering/SphericalOddRay.lean)

The certificate proves (1) without the real-part bound for the even equatorial value. The general criterion (4) can be evaluated at higher frequencies, but the proof above does not establish its sufficient inequality for every \(b\).

## An all-frequency spherical continuation obstruction

For arbitrary \(b>0\), the partial wave series of the ball continues its total field as a real-analytic Helmholtz solution on all of \(\mathbb R^3\setminus\{c\}\). In fact (4) of [sphere-inner.md](sphere-inner.md) also gives the reverse-radius bound when \(0<t\le b\):
\[
 \left|\frac{h_\ell^{(1)}(t)}{h_\ell^{(1)}(b)}\right|
   = \frac bt\sqrt{\frac{F_\ell(t)}{F_\ell(b)}}\le (b/t)^{\ell+1},
\]
by bounding every factor \((b/t)^{2p}\) by \((b/t)^{2\ell}\). The factorial decay of \(j_\ell(b)\) dominates this geometric growth on each compact set avoiding the center. Local uniform convergence of the sums gives the Helmholtz equation in distributions, then interior regularity and analyticity apply. The singularity at \(c\) exceeds every uniform power bound. For every sufficiently large \(\ell\), \(j_\ell(b)>0\) by the first-zero lower bound. Its nonzero coefficient of \(h_\ell^{(1)}(t)\) is singular of order \(\ell+1\) at zero. Projecting any alleged uniform \(O(r^{-N})\) bound onto a fixed angular mode with \(\ell+1>N\) contradicts that singularity. [DLMF limiting forms at zero](https://dlmf.nist.gov/10.52.E2)

This gives the following local all-frequency exclusion. An exterior nodal patch of the ball field cannot lie on a sphere whose surface avoids \(c\), except for the original obstacle sphere itself. Indeed restriction to a sphere \(S\) avoiding \(c\) is real analytic, so a nodal patch would make all of \(S\) nodal.

- If \(c\) is outside the closed ball bounded by \(S\), the regular expansion about its center has only \(j_\ell\) radial modes. For all sufficiently large \(\ell\), \(j_\ell(k\operatorname{radius}(S))\ne0\), so the vanishing trace kills every such mode. The finite sum that remains is entire in the spatial variables, contradicting the singularity at \(c\) by unique continuation.
- If \(c\) is inside \(S\), the ball field restricted to its exterior is the direct total field of that ball by exterior uniqueness. Their continuations can coincide only if the two centers coincide, since a near-center punctured neighborhood of either distinct center would compare a singular field with a regular one. For concentric distinct radii, choose an angular order \(\ell\) so large that \(\ell(\ell+1)/r^2>k^2\) throughout the interval between the two radii. The radial equation for \(r\) times the degree-\(\ell\) mode, integrated against its conjugate with zero Dirichlet data at both radii, forces the mode to vanish. This is impossible because its regular incident coefficient is nonzero and the outgoing mode does not cancel it identically.

The argument recovers the two-ball comparison at every frequency and rules out a spherical patch of an enclosing boundary when its supporting sphere avoids \(c\). It does not classify closed nonspherical common nodal surfaces. For related sphere continuation arguments, see [C. Liu, ball identification for a plane wave](https://doi.org/10.1088/0266-5611/13/4/011) and [Hu–Liu, Lemma 2.1, singularity reflection for point-source experiments](https://www.wias-berlin.de/preprint/1952/wias_preprints_1952.pdf).

## A comparison boundary cannot pass through the ball center

At any \(k>0\), if a bounded smooth sound-soft comparison obstacle has connected exterior and the same far field as the reference ball, then the reference center lies strictly inside the comparison obstacle. A center in its open exterior is excluded by the isolated singularity above. To exclude contact at the center, it suffices to show that the continued ball field is unbounded in the exterior side of any smooth surface through the center. Here only \(C^1\) geometry and continuity of the comparison total field up to that surface are used.

Write \(h_\ell=h_\ell^{(1)}\), take the center as the origin, and let \(S(t,\mu)\) denote the continued scattered field, where \(t=k|x|\) and \(\mu=x_z/|x|\). Its series and reflected conjugate are
\[
 S(t,\mu)=-\sum_{\ell\ge0}(2\ell+1)i^\ell
     \frac{j_\ell(b)}{h_\ell(b)}h_\ell(t)P_\ell(\mu),
 \qquad S^\sharp(t,\mu)=\overline{S(t,-\mu)}.
\]
The coefficient \(i^\ell P_\ell(\mu)\) is unchanged under this operation, since \(\overline{i^\ell}P_\ell(-\mu)=i^\ell P_\ell(\mu)\). Taking the difference of the two Hankel quotients gives the exact identity
\[
 S-S^\sharp
 =-2i\sum_{\ell\ge0}(2\ell+1)i^\ell P_\ell(\mu)
    \frac{j_\ell(b)}{|h_\ell(b)|^2}
      \big(j_\ell(b)y_\ell(t)-y_\ell(b)j_\ell(t)\big). \tag{6}
\]
The incident wave is invariant under reflected conjugation as well.

**Growth estimates.** All constants below may depend on the fixed \(b>0\), and \(0<t\le\min(b,1)\). Use
\[
 |j_\ell(x)|\le e^{x^2/2}\frac{x^\ell}{(2\ell+1)!!},\qquad
 |h_\ell(b)|\ge \frac{(2\ell-1)!!}{b^{\ell+1}},\qquad
 \left|\frac{h_\ell(t)}{h_\ell(b)}\right|\le(b/t)^{\ell+1}. \tag{7}
\]
The first inequality follows by taking absolute values of the Bessel power series and bounding its normalized sum by \(e^{x^2/2}\). The second follows from the leading inverse-power term in \(F_\ell\), whose coefficient is \(((2\ell-1)!!)^2\). The last is the reverse-radius estimate above. Set \((-1)!!=1\). These inequalities hold also for \(\ell=0\).

In (6) the term containing \(j_\ell(t)\) is uniformly summable, since \(2|j_\ell(b)y_\ell(b)|\le |h_\ell(b)|^2\) and \(\sum_\ell(2\ell+1)|j_\ell(t)|\) is uniformly bounded for \(t\le1\). For the term containing \(y_\ell(t)\), use \(|y_\ell(t)|\le |h_\ell(t)|\). Its modulus is bounded by
\[
 2(2\ell+1)\frac{|j_\ell(b)|^2}{|h_\ell(b)|}
                    \left|\frac{h_\ell(t)}{h_\ell(b)}\right|
 \le C_b t^{-1}\frac{(b^4/t)^\ell}
    {(2\ell+1)!!\,((2\ell-1)!!)^2}
 \le C_b t^{-1}\frac{(b^4/t)^\ell}{(\ell!)^3}.
\]
Here \(|P_\ell|\le1\) on the real angular interval and each double factorial in the denominator is at least \(\ell!\). For \(X\ge0\), the series \(\sum_\ell X^\ell/(\ell!)^3\) is bounded above by \(\big(\sum_\ell X^{\ell/3}/\ell!\big)^3=e^{3X^{1/3}}\), since its terms are included in the cube. Thus (6) gives, uniformly in \(\mu\in[-1,1]\),
\[
 |S-S^\sharp|\le C_b\big(1+t^{-1}\exp(C_b t^{-1/3})\big). \tag{8}
\]

There is exponentially small error on truncating \(S(t,\cdot)\) at degree \(L=\lceil M/t\rceil\), for \(M>4 e b^2\). In fact (7) bounds the discarded tail by
\[
 C_b t^{-1}\sum_{\ell>L}\frac{(b^2/t)^\ell}{(2\ell-1)!!}
 \le C_b t^{-1}\sum_{\ell>L}\left(\frac{e b^2}{t\ell}\right)^\ell
 \le C_b t^{-1}4^{-L}. \tag{9}
\]
This uses \((2\ell-1)!!\ge\ell!\ge(\ell/e)^\ell\). Denote the truncated polynomial by \(p_t\).

In the other direction the full angular supremum grows exponentially in \(1/t\). From the exact Hankel coefficients,
\[
 \frac{C_{\ell,p-1}}{C_{\ell,p}}=
 \frac{2p}{(2p-1)(\ell+p)(\ell-p+1)}\le\frac{2}{\ell-p+1}
 \qquad(1\le p\le\ell).
\]
Hence \(C_{\ell,\ell-j}/C_{\ell,\ell}\le2^j/j!\), and
\(F_\ell(b)\le C_{\ell,\ell} b^{-2\ell} e^{2b^2}\). The leading term is a lower bound for \(F_\ell(t)\), which gives
\[
 \left|\frac{h_\ell(t)}{h_\ell(b)}\right|
 \ge e^{-b^2}(b/t)^{\ell+1}.
\]
At fixed \(b\), the first term of the alternating Bessel power series dominates the remainder for large \(\ell\). Its first absolute term ratio is \(b^2/(2(2\ell+3))\), and successive ratios decrease. Thus \(j_\ell(b)\ge b^\ell/[2(2\ell+1)!!]\) for large \(\ell\). The absolute degree-\(\ell\) Legendre coefficient of \(S(t,\cdot)\) is therefore at least
\[
 c_b t^{-1}\frac{(b^2/t)^\ell}{(2\ell-1)!!}.
\]
For \(t\) sufficiently small take \(\ell=\lfloor b^2/(4t)\rfloor\), so \((2\ell-1)!!\le(2\ell)^\ell\) makes this coefficient at least \(c_b t^{-1}2^\ell\). Orthogonality of the Legendre polynomials and \(|P_\ell|\le1\) bound its modulus above by \((2\ell+1)\sup_{[-1,1]}|S(t,\cdot)|\). Consequently there are constants \(c_b,c'_b>0\) such that
\[
 \sup_{[-1,1]}|S(t,\cdot)|\ge c_b\exp(c'_b/t)
 \qquad\text{for all sufficiently small }t>0. \tag{10}
\]
[DLMF Bessel power series](https://dlmf.nist.gov/10.53.E1) · [DLMF Hankel sum of squares](https://dlmf.nist.gov/10.49.iv) · [DLMF classical orthogonal polynomials](https://dlmf.nist.gov/18.3)

**Angular coverage from a smooth exterior side.** Suppose the comparison boundary passes through the reference center. Its open exterior then avoids the center and the reference field equals the comparison field throughout that connected exterior, by Rellich at infinity and analytic continuation. Hence \(S\) is bounded on the exterior side near the center. If \(n\) is the outward unit normal, this side contains all points \((t/k)\omega\) with \(n\cdot\omega\ge \epsilon(t)>0\) for some \(\epsilon(t)\to0\). To see this, write the boundary as a graph over its tangent space, with zero value and first derivative at the center. The heights of this graph for tangential displacements at most \(t/k\) are uniformly \(o(t/k)\). Take \(\epsilon(t)\) larger than that relative error. At latitude \(\mu\), the maximum of \(n\cdot\omega\) over the azimuth is
\[
 n_z\mu+|n_\perp|\sqrt{1-\mu^2}.
\]
The field \(S\) is independent of azimuth. If \(n_z\ne0\), it is therefore bounded on the half of the angular interval specified by \(n_z\mu\ge\epsilon(t)\). Formula (8) controls the opposite half with bound \(B_t=C_b(1+t^{-1}e^{C_b t^{-1/3}})\), after enlarging the constant. Thus \(p_t\) is bounded by \(B_t\), with another enlargement from (9), on \(|\mu|\ge\delta(t)=\epsilon(t)/|n_z|\). If \(n_z=0\), boundedness holds directly on \(|\mu|\le\sqrt{1-\epsilon(t)^2}\), which also gives the bound \(B_t\) for \(p_t\) there.

For an interval mapped affinely onto \([-1,1]\), a complex polynomial of degree \(d\) bounded by \(B\) on that interval is bounded at any outside point by \(B|T_d|\) at its rescaled coordinate, where \(T_d\) is the Chebyshev polynomial. For real polynomials this follows from alternating signs at the \(d+1\) Chebyshev extrema. A violation would let one subtract a multiple of the polynomial from \(T_d\), retain the alternating signs, and force one extra zero at the outside point. For complex polynomials take the real part after a phase rotation that makes the value at the outside point positive. Constant polynomials obey the same bound.

For the missing central interval \(|\mu|<\delta(t)\), split \(p_t(\mu)=Q_t(\mu^2)+\mu R_t(\mu^2)\) into its even and odd parts. The bounds on \(|\mu|\ge\delta\) give \(|Q_t|\le B_t\) and \(|R_t|\le B_t/\delta\) on \([\delta^2,1]\). Extrapolation onto \([0,\delta^2]\) rescales to points of absolute value at most \((1+\delta^2)/(1-\delta^2)=\cosh(2\operatorname{artanh}\delta)\). Each polynomial has degree at most \(L/2\), so the Chebyshev cost is at most \(\exp(2L\delta)\) for \(\delta\le1/2\), using \(\operatorname{artanh}\delta\le2\delta\). Within the gap the prefactor \(|\mu|\le\delta\) cancels the \(1/\delta\) in the odd part. The entire interval therefore has \(|p_t|\le2B_t\exp(2L\delta)\). For the missing endpoint intervals in the \(n_z=0\) case, apply Chebyshev directly. The largest rescaled coordinate has modulus \(1/\sqrt{1-\epsilon^2}=\cosh(\operatorname{artanh}\epsilon)\), so the bound is \(B_t\exp(2L\epsilon)\) for \(\epsilon\le1/2\).

In both cases the logarithm of the resulting global upper bound is \(o(1/t)\), since \(L=O(1/t)\), \(\epsilon,\delta\to0\), and \(\log B_t=O(t^{-1/3}+|\log t|)\). Adding the negligible tail (9) gives the same bound for \(S\), contradicting (10). This excludes center contact without a symmetry assumption on the comparison obstacle.
