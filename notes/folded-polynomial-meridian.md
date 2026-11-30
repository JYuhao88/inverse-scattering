# A polynomial meridian with a finite Schwarz fold

For a scale \(L>0\) and a coefficient \(a\ge0\), let \(D_{L,a}\) be the sound-soft solid of revolution
\[
 |z|<L,\qquad
 \rho^2<L^2\bigl(1-z^2/L^2\bigr)\bigl(1+a z^4/L^4\bigr).
\]
Fix the axis, center and equatorial plane. For \(a_o>0\), if \(L_o>L_i>0\) and \(L_o m_{a_o}>L_i m_{a_i}\) for the characteristic minima defined below, the two solids have different full complex far fields for **every positive wavenumber and every fixed plane-wave incident direction**. For two positive coefficients the [single-wall branch invariant](returning-schwarz-branches.md) in fact distinguishes every pair with unequal \(L m_a\), in either order of equatorial sizes: these polynomial tails satisfy \(y/x\to1\), also for nonaxial incidence. The following direct rectangle proof uses the displayed ordering. The inequalities hold whenever \(L_o>L_i>0\) and \(a_o\ge a_i\ge0\) with \(a_o>0\). In particular this distinguishes every pair of distinct homothetic copies of \(\rho^2=(1-z^2)(1+z^4/4)\), including arbitrarily small positive separation. At common scale the data also distinguish different coefficients. The characteristic projection of this wall has a finite fold, after which the branch returns to the physical layer's continuation quadrant.

The walls are connected and real analytic. In Cartesian coordinates they are given by a polynomial with nonzero radial derivative off the axis and nonzero axial derivative at the two poles. Their horizontal sections are disks, and the exteriors are connected by outward radial paths and paths past the poles. For \(a<27\) the solid is strictly star-shaped about its center. Indeed, for \(P(z)=(1-z^2)(1+a z^4)\),
\[
 P(z)-\tfrac12 zP'(z)=1-a z^4+2a z^6\ge 1-a/27>0,
\]
since the minimum of \(2v^3-v^2\) on \([0,1]\) is \(-1/27\). Thus \(P(r\cos\theta)/r^2\) is strictly decreasing as a function of the physical ray radius \(r\) while \(|r\cos\theta|<1\). Increasing \(a\) enlarges the solid at fixed \(L\). Consequently the ordered pairs above are strictly nested whenever \(a_i<27\), in particular for the homothetic example. For general ordered coefficients, the argument uses the outer equatorial germ, which lies outside the narrower body even if the real walls cross.

At common scale, both physical total fields extend analytically across the common equatorial circle. Rellich's lemma gives equality of the extensions on the common outward patch and thus equality of their holomorphic germs at that circle. For general incidence first take the rotational averages, which are nonzero exterior Helmholtz fields because the incident average has unit modulus on the far real axis and the scattered average tends to zero. The two distinct meridian germs have the same noncharacteristic tangent and differ at quartic order in the axial height. A nonzero analytic Helmholtz germ cannot vanish on two distinct curves with the same noncharacteristic tangent: its first homogeneous term would be harmonic and divisible by the square of the tangent form. [Local nodal tangency obstruction](complex-wall-intersections.md#the-local-obstruction)

## The two branches

In the real section \(z=i(x-y)/2,\ \rho=(x+y)/2\) of the complex meridian, follow the wall from the equator with
\[
 z=-iLh,\qquad \rho=LF_a(h),\qquad
 F_a(h)=\sqrt{1+h^2}\sqrt{1+a h^4},\qquad
 (x,y)=L\bigl(F_a(h)-h,F_a(h)+h\bigr),\quad h\ge0.
\]
Both factors in \(F_a\) are positive, nondecreasing and convex for \(h\ge0\). The second derivative of the second is \((6a h^2+2a^2h^6)/(1+a h^4)^{3/2}\); that of the first is strictly positive. Thus \(F_a''>0\) and \(F_a'(0)=0\). The asymptotic \(F_a(h)\sim\sqrt a\,h^3\) and convexity imply \(F_a'\to\infty\). The function \(X_a=F_a-h\) has a unique nondegenerate minimum \(m_a>0\) at the point \(F_a'=1\), is strictly decreasing up to that point, and then increases to infinity. Positivity follows from \(F_a\ge\sqrt{1+h^2}>h\). The coordinate \(y\) increases throughout, so the curve stays regular at its fold. Here strict convexity of the first factor holds also at zero. The assertions about a finite minimum and cubic growth in this paragraph use \(a>0\). For the spherical inner case \(a_i=0\), the infimum is \(m_0=0\) and the decreasing graph is \(y=L_i^2/x\) on \(x>0\), which suffices in place of a pre-fold graph.

For \(a=1/4\), the fold is at \(h_*=\sqrt{2/3}\) and has coordinates \((m_a,4m_a)=(2\sqrt6/9,8\sqrt6/9)\) when \(L=1\). One exact certificate uses \(u=h/h_*\) and
\[
 F_{1/4}(h)^2-\bigl(h+2h_*/3\bigr)^2
 =\frac{(u-1)^2}{27}\bigl(2u^4+4u^3+9u^2+14u+19\bigr).
\]
The last factor is strictly positive for \(u\ge0\). [Lean factorization and exact global minimum](../InverseScattering/FoldedPolynomialMeridian.lean)

The increase of \(F_a\) with \(a\) implies \(L_o m_{a_o}>L_i m_{a_i}\). In this ordered-coefficient subfamily, whenever a point on either branch of the wider wall has \(x\le L_i\) and the point on the **decreasing** inner branch with the same \(x\) has parameter \(h_i\), the wider point has parameter \(h_o>h_i\). Otherwise
\[
 X_{a_o}(h_o)\ge X_{a_i}(h_o)\ge X_{a_i}(h_i)=x/L_i>x/L_o,
\]
a contradiction. In particular the wider ordinate \(x+2L_oh_o\) is strictly above the inner ordinate \(x+2L_i h_i\). Thus in this subfamily both sides of the wider fold lie above the pre-fold inner graph. The rectangle argument below uses just the ordering of the two minimum \(x\) coordinates.

## Continuing the physical zero trace through the wider fold

Suppose the data agree, and use the narrower body's actual total field, averaged over rotations about the axis. By Rellich's lemma and continuation it vanishes on the wider real equatorial patch as well as its own. In the potentially crossing case, the unbounded equatorial ray \(\rho>L_o\) is in the common exterior. By regularity, outward local and common exterior sides therefore meet near the wider equator. The equality on the wider patch follows by continuity.

The physical outgoing single layer gives a holomorphic germ locally uniformly throughout the quadrant \(x,y>L_i\). For a real source of axial height \(z_b\), cylindrical radius \(b\) and relative azimuth \(\phi\), its squared distance is
\[
 q=(z-z_b)^2+\rho^2+b^2-2\rho b\cos\phi,\qquad
 \operatorname{Im}q=(y-x)z_b.
\]
If \(x=y\), it is a strictly positive physical squared distance. If \(z_b=0\), then \(b\le L_i\) and \(q\ge(x-b)(y-b)>0\). Otherwise \(q\) is off the principal cut. The principal square root thus agrees across all the local neighborhoods. At the narrower real equator, the homogeneous analytic Dirichlet data give a local holomorphic extension. [Physical layer and analytic boundary extension](monotone-schwarz-meridians.md#continuing-the-physical-field-past-the-narrower-equator)

If the wider branch already stays in that quadrant, continue the zero trace there directly. Otherwise choose a seed \(x_e\in(L_i,L_o)\) sufficiently close to \(L_i\) that the decreasing inner graph \(y=S_i(x)\) is noncharacteristic there and \((x_e,S_i(x_e))\) is in the local Dirichlet extension. On the wider curve \(y\ge L_o\). Choose \(x_\ell\) strictly between \(L_i m_{a_i}\) and \(L_o m_{a_o}\), and below \(L_i\). The inner graph is real analytic on \([x_\ell,x_e]\), allowing its short continuation past \(L_i\). It is positive there. Choose a finite height greater than the inner graph and the whole wider segment between the two passages through \(x=x_e\). The line \(x=x_e\) gives holomorphic characteristic data from the local extension near \(S_i(x_e)\) and the layer for \(y>L_i\); they agree on the overlap. Thin complex rectangles containing the horizontal and vertical real intervals can be chosen with \(S_i\) mapping the first into the second and avoiding \(x+y=0\).

After the gauge \(v=\sqrt{(x+y)/2}\,U\), where \(U\) is the rotation-averaged total field, the PDE is
\[
 v_{xy}=\left(-k^2/4-1/[4(x+y)^2]\right)v .
\]
The finite-rectangle Volterra construction with line data at \(x_e\) and zero graph data produces a single holomorphic solution there. It agrees with the layer near **both** wider passages through the seed line: the two definitions agree on an open neighborhood near the initial inner equator, and the overlap along the seed line is connected up to the chosen height. Inside the rectangle the wider path is holomorphic in \(h\) even at the fold, because its parametrization uses \((x(h),y(h))\) rather than solving for \(y\) in terms of \(x\). The one-variable identity theorem transports its zero trace from the first passage to the return. Beyond the return the trace remains zero in the principal-layer quadrant along the whole tail. [Volterra existence and local uniqueness](thick-lemniscate-goursat.md#a-goursat-continuation-with-data-on-a-curved-wall)

## Contradiction on the returning tail

On the wider tail write \(Z=L_oh\), so \(z=-iZ\), \(\rho=L_o F_{a_o}(h)\asymp h^3\). Uniformly in the real source on the narrower wall,
\[
 \operatorname{Re}q=\rho^2-Z^2+O(\rho+1)\asymp\rho^2,
 \qquad |\operatorname{Im}q|=O(Z).
\]
For the principal root \(r=\sqrt q\) this gives \(\operatorname{Re}r\gtrsim\rho\), \(|r|\gtrsim\rho\) and, from \(2\operatorname{Re}r\operatorname{Im}r=\operatorname{Im}q\), \(|\operatorname{Im}r|=O(Z/\rho)=o(1)\). The outgoing kernel \(e^{ikr}/(4\pi r)\) is \(O_k(\rho^{-1})\). Its integral against the physical density, also after rotational averaging, has the same bound.

Write \(d_z\) and \(d_\perp\) for the axial and transverse components of the incident direction. By reflecting both mirror-symmetric obstacles in \(z=0\), one may take \(d_z\ge0\). The rotation average of the incident field is
\[
 e^{ikd_z z}J_0(k|d_\perp|\rho)=e^{kd_zZ}J_0(k|d_\perp|\rho).
\]
For axial incidence this is \(e^{kZ}\). When \(|d_\perp|>0\), select tail points with \(k|d_\perp|\rho=2\pi n+\pi/4\), possible since \(\rho\) is continuous, strictly increasing and unbounded. The large positive argument expansion gives \(|J_0(k|d_\perp|\rho)|\gtrsim\rho^{-1/2}\) on this sequence. In either case the incident term dominates the continued outgoing term, contradicting the zero trace. This also covers horizontal incidence \(d_z=0\). [Bessel expansion, DLMF 10.17.3](https://dlmf.nist.gov/10.17.E3)

## An arbitrary narrower equatorial radius

The principal-layer argument alone distinguishes \(D_{L,a}\) from any bounded smooth sound-soft body with connected exterior if all its equatorial source points have radius \(b<L m_a\). The inequality can be read with the maximum over its compact equatorial intersection, and is vacuous for an empty intersection. The entire folded path then stays in the quadrant of holomorphy of the narrower body's principal layer. Each real equatorial circle point of the model wall is exposed to the unbounded common exterior along its own outward radial ray. The rotational average of the comparison field can therefore be taken on an exterior neighborhood of this circle. The averaged physical layer continues it to the quadrant, since the cut avoidance is uniform in azimuth. For negative \(d_z\), exchange \(x,y\), or reflect both bodies, which preserves the equatorial radius condition. The same tail comparison applies with any smooth comparison wall satisfying the equatorial bound. For \(a=1/4\) the explicit threshold is \(b<(2\sqrt6/9)L\). For axial incidence the [real equatorial singularity](real-fold-ring.md) includes equality and supplies a one-ray obstruction. Every pair of distinct scales of this model also admits [unrestricted smooth perturbations](folded-pair-smooth-stability.md) at all directions and frequencies.
