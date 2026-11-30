# An equatorial escape ray for a sound-soft ball

Let the inner obstacle be the ball \(B_a(c)\subset\mathbb R^3\), with \(a>0\), and illuminate it with the plane wave \(e^{ikd\cdot (x-c)}\), where \(k>0\) and \(|d|=1\). A plane wave referenced to another origin multiplies both total fields by the same nonzero constant phase. Write \(u\) for the total field of the ball. For every unit \(e\perp d\), the following bound holds:
\[
 0<ka\le 2\pi+\tfrac1{20},\quad r>a
 \quad\Longrightarrow\quad
 \operatorname{Re}u(c+re)
 \ \ge\ \frac{993}{251200}\left(1-\frac ar\right)>0.
 \tag{1}
\]
Consequently a bounded smooth sound-soft obstacle with connected exterior, continuous Dirichlet trace, and \(\overline{B_a(c)}\subset D_{\rm out}\) cannot have the ball's far field for this illumination and wavenumber. Indeed the ray from \(c\) has a first intersection with \(\partial D_{\rm out}\) at a finite radius \(r>a\). The exterior of \(D_{\rm out}\) is common to the scattering domains. Equality of far fields gives equality of the total fields there by Rellich and unique continuation. Taking the trace at that intersection forces \(u(c+re)=0\), contradicting (1). For instance \(ka=6\) works for an outer triaxial ellipsoid with semi-axes \(2a,3a,4a\). The proof uses no symmetry, convexity, or size bound on the outer obstacle.

This rules out the outer normal-trace match at a shell Dirichlet eigenvalue as well. Suppose a classical shell mode vanishes on both boundary components and its outer normal derivative equals that of the outer total field, using the same normal on both sides. Glue this mode to the outer total field across the interface. Equal values and normal derivatives cancel the interface terms in Green's identity. The glued field solves Helmholtz in the inner exterior, has zero inner Dirichlet trace, and has the prescribed incident wave and outgoing scattered field. Uniqueness of the direct Dirichlet problem identifies it with the ball field. Its vanishing outer trace contradicts (1). The argument applies at any shell multiplicity in the stated band. [Shell matching and gluing](uniqueness.md)

The [upstream interval proof](sphere-upstream-certificate.md) uses a different ray for the upper part of the range and extends the exclusion of arbitrary strictly enclosing obstacles through $ka=12$.

## Exact outgoing expansion

Put \(b=ka,\ t=kr,\ \mu=d\cdot(x-c)/r\) and \(h_\ell=h_\ell^{(1)}=j_\ell+i y_\ell\). The plane-wave Legendre coefficients are \((2\ell+1)i^\ell j_\ell(t)\). Projection of the scattered field onto each spherical harmonic gives the radial spherical Bessel equation. Its outgoing solution is a multiple of \(h_\ell(t)\). The Dirichlet condition fixes this multiple, so the total field is
\[
 u(t,\mu)=e^{it\mu}
 -\sum_{\ell\ge0}(2\ell+1)i^\ell j_\ell(b)
   \frac{h_\ell(t)}{h_\ell(b)}P_\ell(\mu).
 \tag{2}
\]
In this argument axial symmetry follows from uniqueness of the direct scattering solution, since the ball and illumination are invariant under rotations fixing \(d\). The ratio estimate below and the bound \(|P_\ell(\mu)|\le1\) give absolute uniform convergence for \(t\ge b,\ |\mu|\le1\). For fixed \(b\), the Bessel power series gives
\[
 |j_\ell(b)|\le \frac{b^\ell}{(2\ell+1)!!}\exp(b^2/2).
\]
Thus the projected series represents the actual solution by completeness and continuity. The same argument permits one \(\mu\) derivative by the polynomial derivative bound \(\sup_{[-1,1]}|P_\ell'|\le \ell^2\). The input formulas are [DLMF 10.60.7](https://dlmf.nist.gov/10.60.E7) for the plane wave, [DLMF 10.47.1](https://dlmf.nist.gov/10.47.E1) for the radial equation, [DLMF 10.49.6](https://dlmf.nist.gov/10.49.E6) for the outgoing Hankel function, and [DLMF 10.53.1](https://dlmf.nist.gov/10.53.E1) for the power series.

At \(\mu=0\), \(P_{2m}(0)=(-1)^m\binom{2m}{m}4^{-m}\) and odd \(P_\ell(0)\) vanish, by the Legendre generating function. Define
\[
 w_{2m}=(4m+1)\binom{2m}{m}4^{-m}j_{2m}(b),\qquad
 A_\ell(t)=\frac{t\,h_\ell(t)}{b\,h_\ell(b)}.
\]
The plane-wave expansion at \(t=b,\mu=0\) gives \(\sum_{\ell\ {\rm even}}w_\ell=1\). Formula (2) becomes
\[
 u(t,0)=1-\frac bt\sum_{\ell\ {\rm even}}w_\ell A_\ell(t).
 \tag{3}
\]
See the [DLMF Legendre generating function, §18.12](https://dlmf.nist.gov/18.12).

The exact identity for real \(t>0\),
\[
 F_\ell(t):=t^2|h_\ell(t)|^2
 =\sum_{p=0}^{\ell}
 \frac{(2p)!(\ell+p)!}{2^{2p}(p!)^2(\ell-p)!}\,t^{-2p},
 \tag{4}
\]
gives \(F_\ell(t)\le F_\ell(b)\) for \(t\ge b\), and \(F_\ell(t)\ge1\). In particular
\[
 |A_\ell(t)|\le 1,\qquad
 \left|\frac{h_\ell(t)}{h_\ell(b)}\right|\le\frac bt.
\]
See [DLMF 10.49.17–18](https://dlmf.nist.gov/10.49.iv).

## Bounds for negative angular weights

Write \(s=t-b\) and \(q_\ell=\max(0,-w_\ell)\). Substituting \(\sum w_\ell=1\) in (3) yields
\[
 \operatorname{Re}u(t,0)\ge
 \frac{s-b\sum_{\ell\ {\rm even}}q_\ell(1-\operatorname{Re}A_\ell(t))}{t}.
 \tag{5}
\]
Let \(C=3\sqrt6/10<147/200\). The inequality \(1-\cos s\le Cs\) holds for all \(s\ge0\). For \(0<s\le3\), the alternating cosine tail gives
\[
 \frac{1-\cos s}{s}\le s/2-s^3/24+s^5/720.
\]
The derivative of the polynomial on the right is \((s^2-6)(s^2-12)/144\), so its maximum on \([0,3]\) is \(C\). For \(s\ge3\) use \(2/s\le2/3<C\). Since \(A_0(t)=e^{is}\), this bounds its contribution in (5).

For \(\ell=2\), write \(A_2(t)=R(t)e^{i\theta(t)}\) with \(\theta(b)=0\). The Wronskian of \(j_\ell,y_\ell\) gives \(\theta'=1/F_2(t)\in(0,1]\). Also \(R(t)=\sqrt{F_2(t)/F_2(b)}\) and \(F_2(t)=1+3/t^2+9/t^4\). Consequently
\[
 -R'(t)=\frac{3/t^3+18/t^5}{\sqrt{F_2(t)F_2(b)}}
 \le 3/b^3+18/b^5.
\]
With \(R(b)=1,\ 0<R\le1,\ 0\le\theta\le s\),
\[
 1-\operatorname{Re} A_2(t)
 \le (C+3/b^3+18/b^5)s
 <\frac{151}{200}s\quad\text{if }b\ge17/3 .
 \tag{6}
\]
The last step uses \(3/(17/3)^3+18/(17/3)^5<1/50\). See [DLMF 10.50.1 for the Wronskian](https://dlmf.nist.gov/10.50.E1) and [DLMF 10.49.19 for \(F_2\)](https://dlmf.nist.gov/10.49.E19).

For an arbitrary order \(\ell\), the same phase argument and the positive polynomial (4) give
\[
 -R_\ell'(t)=R_\ell(t)\frac{-F_\ell'(t)}{2F_\ell(t)}\le\ell/t\le\ell/b.
\]
Thus a sufficient certificate at an individual \(b\) is
\[
 b\sum_{\ell\ {\rm even}}q_\ell(C+\ell/b)<1.
 \tag{7}
\]
For fixed \(b\) only finitely many \(q_\ell\) are nonzero. This follows, for example, by the alternating spherical Bessel power series, whose absolute term ratio is at most \(b^2/[2(2\ell+3)]\). The range in (1) uses the sharper bound (6).

## Signs and explicit frequency range

Denote the first positive zero of \(j_\ell\) by \(\alpha_\ell\). The function \(v_\ell(x)=xj_\ell(x)\) solves
\[
 v_\ell''+(1-\ell(\ell+1)/x^2)v_\ell=0
\]
and is positive near zero. Its positive zeros are simple by the ODE uniqueness theorem. For \(\ell>m\), the Wronskian \(v_\ell'v_m-v_\ell v_m'\) tends to zero at the origin and is strictly increasing as long as both functions are positive, since its derivative is
\((\ell(\ell+1)-m(m+1))v_\ell v_m/x^2\). If the first zero of \(v_\ell\) were at or before that of \(v_m\), the Wronskian would be nonpositive there. Thus \(\alpha_\ell>\alpha_m\), and \(\alpha_0=\pi\). For \(\ell\ge1\) every two consecutive positive zeros are separated by more than \(\pi\): integrate the ODE against \(v_\ell\) on the interval between the zeros and use the Dirichlet Poincaré inequality. The resulting Rayleigh quotient is strictly below 1. See [DLMF 10.47.1 for the ODE](https://dlmf.nist.gov/10.47.E1) and [DLMF 10.52.1 for the asymptotic at zero](https://dlmf.nist.gov/10.52.E1).

The elementary formulas (or the order recurrence) give
\[
 xj_2(x)=(3/x^2-1)\sin x-3\cos x/x,\qquad
 xj_3(x)=(15/x^3-6/x)\sin x+(1-15/x^2)\cos x .
\]
At \(x=17/3\) set \(\delta=2\pi-x\in(3/5,\pi/2)\), using \(157/50<\pi<22/7\). Then
\(\tan\delta>\delta>3/5>153/262=3x/(x^2-3)\), so \(j_2(17/3)>0\).
At \(2\pi\), \(j_2<0\). There is at most one earlier positive zero because the first exceeds \(\pi\) and the gap exceeds \(\pi\). This gives \(17/3<\alpha_2<2\pi\).

At \(b=2\pi\), \(j_3>0\), so the same zero-gap argument gives \(\alpha_3>2\pi\). For \(2\pi\le b\le 2\pi+1/20\), put \(\delta=b-2\pi\). Since \(b>6\),
\[
 b j_3(b)\ge-\delta+\tfrac7{12}(1-\delta^2/2)>0.
\]
Thus \(\alpha_3>2\pi+1/20\), and every even \(j_\ell\) with \(\ell\ge4\) is positive throughout the frequency range in (1). See [DLMF 10.49.2 for the elementary formulas](https://dlmf.nist.gov/10.49.E2).

Now \(w_0=j_0(b)=\sin b/b\) and \(w_2=(5/2)j_2(b)\). The four ranges in (5) give the bound claimed in (1).

- For \(0<b\le\pi\), all \(q_\ell\) vanish.
- For \(\pi<b\le\alpha_2\), only \(q_0\) can be positive, and \(bq_0=-\sin b\le1\).
- For \(\alpha_2<b\le2\pi\),
  \[
   b(q_0+q_2)=H(b):=(3/2-15/(2b^2))\sin b+(15/(2b))\cos b.
  \]
  The derivative
  \(H'(b)=(15/b^3-15/(2b))\sin b+(3/2-15/b^2)\cos b\)
  is nonnegative on this range. In fact \(b>17/3>3\pi/2\) gives \(\sin b\le0,\ \cos b\ge0\) and fixes the signs of the coefficients. Hence \(H(b)\le H(2\pi)=15/(4\pi)<6/5\). With (6), the coefficient lost in (5) is at most \((151/200)(6/5)\).
- For \(2\pi\le b\le2\pi+1/20\), only \(q_2\) can be positive. The formula for \(j_2\) gives
  \[
   bq_2\le\tfrac52(b-2\pi)+\frac{15}{2b}
   \le\frac18+\frac{375}{314}=\frac{1657}{1256}.
  \]
  Here \(1-3/b^2\in(0,1)\) and \(\sin b\le b-2\pi\). Multiplying by \(151/200\) gives \(250207/251200\), the largest loss in the four bounds.

## Weak nesting for the exact ball

The same frequency range also gives uniqueness among bounded connected obstacles $D_{\rm out}$ with embedded $C^\infty$ boundary, connected exterior, and $B_a(c)\subseteq D_{\rm out}$. Assume the far fields match. Rellich and continuation give equality in the outer exterior and continuous Dirichlet values give $u=0$ on $\partial D_{\rm out}$, including at contacts with $\partial B_a(c)$. Every equatorial sphere point $c+ae$ with $e\perp d$ must belong to $\partial D_{\rm out}$. It is in $\overline{D_{\rm out}}$ by inclusion. If it were in $D_{\rm out}$, the radially outward ray from that point would exit the bounded domain at some $r>a$, contradicting (1) and the outer zero trace.

The ball field continues analytically through its boundary. Indeed, for $0<t\le b$, the nonnegative coefficients in (4) give $F_\ell(t)\le (b/t)^{2\ell}F_\ell(b)$ and hence
$$
\left|\frac{h_\ell(t)}{h_\ell(b)}\right|\le (b/t)^{\ell+1}.
$$
Together with the bound on $|j_\ell(b)|$ and $|P_\ell|\le1$, this proves absolute uniform convergence of (2) on every compact annulus in $\mathbb R^3\setminus\{c\}$. Each finite partial sum solves Helmholtz there. Local uniform convergence passes the equation to the limit in distributions, and analytic elliptic regularity gives the real-analytic continuation. By the outer zero trace, $\partial D_{\rm out}$ is contained in the zero set of the analytic function $|u|^2$ on this punctured space. Its germ is nonzero at each boundary point by unique continuation and the nonzero far-zone limit of the total-field modulus. Malgrange's analytic graph theorem makes the outer boundary real analytic, including the contact points. [Analytic boundary argument and Malgrange references](analytic-boundary.md#the-outer-boundary-must-be-real-analytic)

At an equatorial contact, (1) and the zero boundary value give $\partial_r\operatorname{Re}u(c+ae)\ge(993/251200)/a>0$. The implicit function theorem identifies the local zero surface of $\operatorname{Re}u$ with the sphere, which already lies in that zero set. Thus the connected component of $\partial D_{\rm out}$ through the contact contains an open sphere patch. The analytic function $|x-c|^2-a^2$ vanishes on this entire component by the identity principle. The component is a compact embedded surface in the sphere and is open there by equality of dimensions, so it equals the sphere. The connected domain $D_{\rm out}$ contains $B_a(c)$ and misses this boundary sphere. It therefore lies inside the sphere, proving $D_{\rm out}=B_a(c)$.

The extension through the inner boundary here uses the exact ball expansion. The [perturbation result](escape-stability.md) concerns strictly enclosing comparisons.

## Odd normal derivative on the equatorial plane

For an independent derivative bound, use coordinates with \(d=e_z\). On the equator \(\partial_z=r^{-1}\partial_\mu\) when applied to \(u(t,\mu)\). Differentiating the Legendre generating function at \(\mu=0\) gives alternating nonzero \(P'_{2m+1}(0)\) with sign \((-1)^m\). Thus, with \(\ell\) odd, \(i^\ell P'_\ell(0)=i|P'_\ell(0)|\). The differentiated plane-wave expansion at radius \(a\) gives
\[
 \sum_{\ell\ {\rm odd}}(2\ell+1)|P_\ell'(0)|j_\ell(b)=b.
\]
If \(0<b\le\alpha_1\), these weights are nonnegative by the same first-zero ordering. Applying (4) in the differentiated series gives
\[
 |\partial_z u^s(c+re)|\le\frac1r\frac bt\,b
       =k(a/r)^2,\qquad
 |\partial_z u(c+re)|\ge k(1-(a/r)^2)>0 .
\]
This bound gives a tangential-derivative contradiction for a smooth outer boundary invariant under the mirror \(z\mapsto-z\). At a fixed point of the reflection the outward normal is invariant, so the \(z\) direction is tangent. A vanishing Dirichlet trace forces this derivative to vanish.

## Scope

The known identification result for the class of balls is due to C. Liu, [*Inverse obstacle problem: local uniqueness for rougher obstacles and the identification of a ball* (1997)](https://doi.org/10.1088/0266-5611/13/4/011). The classical three-dimensional uniqueness criterion for candidates contained in a ball of radius \(R\) is stated with \(kR<4.49\) by Colton and Kress, following Gintides's work on the two-dimensional problem. [Colton–Kress, p. 19](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=21) · [Gintides, 2005](https://doi.org/10.1088/0266-5611/21/4/001)

The estimate here bounds the radius \(a\) of the inner ball and applies to enclosing comparison obstacles. For arbitrary \(ka\), (7) is a sufficient test and the existence of an escape ray for every \(ka\) remains unproved by this argument.

## Lean coverage

The [final ray theorem](../InverseScattering/SphereEscape.lean) uses the equatorial partial-wave expansion (3) on the closed ray as its analytical hypothesis. The zero Dirichlet value at its initial point gives the mass identity for the weights. From there Lean checks the explicit lower bound and excludes a matching strictly enclosing obstacle. The partial-wave reconstruction of the physical three-dimensional solution in (2) is the outstanding formal bridge.

The [radial energy proof](../InverseScattering/SphericalHankelEnergy.lean) constructs the outgoing Hankel function as an exponential times a polynomial in the inverse radius and proves monotonicity of its scaled norm from the polynomial coefficient recurrence. The [radial ODE proof](../InverseScattering/SphericalHankelODE.lean) verifies its outgoing limit, differential equation, and transfer formula for any projected solution with a demodulated outgoing amplitude and a continuous boundary value.

The [high-coefficient sign proof](../InverseScattering/SphericalBesselSigns.lean) uses a direct algebraic alternative to the first-zero comparison. After removing the positive factor from the spherical Bessel power series, put \(D=2\ell+3\) and \(s=b^2/2\). Its terms are \((-s)^n/d_n\), where \(d_0=1\) and \(d_{n+1}=(n+1)(D+2n)d_n\). Beyond index seven each consecutive even–odd pair contributes a nonnegative sum for \(D\ge7\) and \(s\le41/2\). With the denominator cleared, the partial sum through degree seven has positive constant term and nonnegative coefficients in \(D-11\) and \(41/2-s\) for \(D\ge11\). This gives a positive coefficient at every degree \(\ell\ge4\) in the stated band. The low modes use their explicit trigonometric formulas. [Low weights](../InverseScattering/SphericalLowWeights.lean) · [Cosine loss](../InverseScattering/CosineLoss.lean) · [Quadrupole transfer](../InverseScattering/SphericalQuadrupole.lean) · [Signed series estimate](../InverseScattering/SphericalRayBounds.lean)
