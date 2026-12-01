# How the curvature of a farthest wall point constrains a single measured far field

Let a smooth bounded nonempty sound-soft obstacle in three dimensions scatter the unit incident plane wave \(e^{ikd\cdot x}\), \(k>0\). Its exterior is connected. Use the convention \(u^s(r\omega)\sim e^{ikr}A(\omega)/r\). Coordinates may be centered at any point \(c\), translating the fields and removing the constant incident phase. The containment theorem applies to any such obstacle. [Measured containing-ball construction](measured-containing-balls.md)

Write \(R=\max_{x\in\overline D}|x|\) and take any maximizing point \(R\omega\). With derivatives taken along its outward ray, put
\[
 F(r,\omega)=r e^{-ikr}u^s(r\omega),\qquad J=F_{rr}+2ikF_r,
 \qquad \mu=d\cdot\omega.
\]
Every such point satisfies the **quadratic constraint**
\[
 \frac{|F_r(R,\omega)|^2}{1+k^2R^2(1-\mu)^2}+
 \frac{|J(R,\omega)|^2}
 {k^4R^2(1-\mu^2)^2+4k^2\mu^2}\ \ge 1.                 \tag{1}
\]
A centered outgoing monopole adds a constant to \(F\) and drops out of both terms. The test applies even if its contribution alone has amplitude greater than one at the trial sphere.

## Derivation from the physical wall

The wall is tangent to the enclosing sphere, and its outward unit normal equals \(\omega\). Write \(H=\operatorname{div}_\Gamma\nu\) for the sum of its two signed principal curvatures with this normal. At the wall maximum, \(0\ge\Delta_\Gamma |x|^2=4-2RH\), so \(\eta=H-2/R\ge0\). Since \(u=0\) on the wall, the boundary value of the Helmholtz equation gives \(u_{rr}+Hu_r=0\) there, by decomposing its Laplacian into the two normal terms and the tangential Laplacian of the zero trace. Derivatives from the outside suffice by smooth boundary regularity.

Set \(\lambda=k(1-\mu)\) and \(G(r)=r e^{-i\lambda r}+F(r,\omega)\). Along the ray \(u=e^{ikr}G/r\). At \(r=R\), \(G=0\), so that the wall equation gives \(G''+(2ik+\eta)G'=0\). Equivalently,
\[
 B+\eta a=-e^{i\lambda R}(J+\eta F_r),\qquad
 B=k^2R(1-\mu^2)+2ik\mu,\qquad a=1-i\lambda R.         \tag{2}
\]
The right hand side involves only differentiated scattered data. On the left, \(\operatorname{Re}(B\bar a)=k^2R(1-\mu)^2\ge0\), \(|a|\ge1\), and \(B\ne0\). Consequently
\[
 |B|^2+\eta^2|a|^2\le |B+\eta a|^2
 \le (|J|+\eta|F_r|)^2
 \le (|B|^2+\eta^2|a|^2)(|J|^2/|B|^2+|F_r|^2/|a|^2).
\]
This proves (1), including points with vanishing normal derivative. For a direction-resolved test, the full complex identity (2) also requires its two sides to agree for one real \(\eta\ge0\).

## A containing ball computed from the measured harmonics

Let \(A_\ell=\Pi_\ell A\) be the degree-\(\ell\) projection in the translated coordinates, and \(a_\ell=\|A_\ell\|_\infty\). The measured expansion of \(F\) beyond the greatest obstacle radius has multipliers
\[
 q_\ell(s)=i^{\ell+1}s e^{-is}h_\ell^{(1)}(s)
 =\sum_{j=0}^\ell i^j c_{\ell j}s^{-j},\qquad
 c_{\ell j}=\frac{(\ell+j)!}{2^j j!(\ell-j)!}.
\]
The modulus \(|q_\ell(s)|\) is nonincreasing for \(s>0\) by the positive squared-modulus polynomial. The radial ODE gives \(J=-\Delta_{S^2}F/r^2\), so its \(\ell\)-block is \(\ell(\ell+1)q_\ell(kr)A_\ell/r^2\). [NIST outgoing spherical Hankel formula](https://dlmf.nist.gov/10.49.E6) · [NIST squared-modulus formulas](https://dlmf.nist.gov/10.49.iv)

For \(t>0\), define
\[
 P(t)=\frac1t\sum_{\ell\ge1}a_\ell\sum_{j=1}^\ell j c_{\ell j}(kt)^{-j},
 \qquad Q(t)=\frac1{t^2}\sum_{\ell\ge1}\ell(\ell+1)|q_\ell(kt)|a_\ell.
\]
Then \(|F_r|\le P(t)\) and \(|J|\le Q(t)\) at every physical exterior sphere with \(r>\max(t,R)\). To justify the estimates, project the smooth outgoing physical field on each such sphere, use the radial ODE and the leading far coefficient for every block, and sum using the displayed absolute bounds. Projecting the radial derivatives commutes with integration over the compact sphere. Spherical-harmonic completeness identifies the uniformly convergent derivative series with the actual derivatives. At any maximizing wall point with \(R>t\) take limits down its outward ray. This argument uses only finiteness of the stated bounds and smooth exterior boundary data. One may also bound \(|F_r|\) by \(tQ(t)\). For each degree integrate \((e^{2ikr}F_r)'=e^{2ikr}J\) from \(r\) to infinity, using that the derivative of each \(q_\ell(kr)\) tends to zero and that the absolute integrand for that block is bounded by \(\ell(\ell+1)|q_\ell(kt)|a_\ell/s^2\) at \(s\ge r\). Either bound may be used.

The minimum of \(|B|/k\) over all incident angles, with \(s=kR\), is the nondecreasing function
\[
 m(s)=
 \begin{cases}s,&0<s\le\sqrt 2,\\
 2\sqrt{1-s^{-2}},&s\ge\sqrt 2 .
 \end{cases}
\]
Indeed the squared ratio is \(s^2(1-x)^2+4x\), \(x=\mu^2\in[0,1]\). Its minimizer is \(0\) or \(1-2/s^2\), respectively. Thus the measured inequality
\[
                   P(t)^2+\left(\frac{Q(t)}{k\,m(kt)}\right)^2<1      \tag{3}
\]
implies \(\overline D\subset\overline B_t\) for **every** realizing obstacle. A farthest wall at \(R>t\) would violate (1). The nonnegative coefficients give the endpoint as well. When the left side of (3) equals one and \(R>t\), the estimates at \(R\) for \(P,Q\) are at most \((t/R)^2 P(t),(t/R)^2 Q(t)\) since \(j\ge1\) in \(P\). This still contradicts (1). The same argument applies when \(t Q(t)\) is used to bound \(P\), keeping its weaker scaling \(t/R\).

## Consequence at simultaneous even and odd resonances

For the coaxial, equatorially symmetric nested problem, take the center at the intersection of the symmetry plane and axis, and let \(L=a_{2,2}/k\), where \(a_{2,2}\simeq9.09501133\) is the second positive zero of \(j_2\). If the shell meets the common equatorial plane, as happens whenever the enclosing solid is connected, the [parity spectral count](parity-spectral-count.md) applies and a physical match at simultaneous double multiplicity requires \(R_o>L\). Therefore (3), or its non-strict endpoint, at \(t=L\) rules out every such match with the measured inner far field. By the [shell matching equivalence](shell-matching.md), the physical outer Neumann trace cannot then equal any shell eigenmode trace. This conclusion is independent of the measured degree-zero coefficient. For arbitrary realizations, the analogous test at any \(t<\pi/k\) gives single-wave uniqueness even for crossing walls, by the [common-exterior Dirichlet chamber argument](measured-containing-balls.md#spectral-tests-after-intersecting-the-balls).

The upper bound (3) depends on the actual data. For example an actual ball of radius greater than \(L\) centered at the chosen origin cannot pass (3) at \(L\), since it is itself a realization beyond the purported confinement. Handling large higher harmonics without absolute-value majorants remains necessary for an unconditional double-resonance proof.

The [wall geometry](../InverseScattering/FarthestWallGeometry.lean) derives the two normal-acceleration bounds from actual curves in an enclosing sphere. The [radial jet](../InverseScattering/FarthestWallRadialJet.lean) differentiates the one-sided exterior field. Its [composition with the curvature inequality](../InverseScattering/FarthestWallCurvature.lean) derives (1) from the wall's normal equation and mean-curvature bound. The geometric identification of these chart quantities with the surface Laplacian, and the outgoing spherical-harmonic estimates used in (3), are the paper steps. A [certified sphere example](curvature-vs-amplitude.md) exhibits a point with exactly unit scattered modulus where the curvature check rules out a farthest wall.
