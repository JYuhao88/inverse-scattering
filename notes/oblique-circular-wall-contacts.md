# Oblique incidence excludes circular contacts on a nonsymmetric outer wall

Let \(D_i\) be a nonempty bounded smooth sound-soft obstacle invariant under rotations about the \(z\)-axis, with connected exterior. Set
\[
R_i=\max_{y\in\overline D_i}\rho_y,\qquad \rho_y=(y_1^2+y_2^2)^{1/2}.
\]
Let \(D_o\) be any bounded smooth sound-soft obstacle with connected exterior and \(\overline D_i\subset D_o\). For \(\rho>0\), write \(\gamma(\varphi)=(\rho\cos\varphi,\rho\sin\varphi,z)\) for an exterior circle of \(D_i\). Define its strip width by
\[
a_* = \inf_{y\in\partial D_i,\ \rho_y>0}
 \operatorname{arcosh}\frac{\rho^2+\rho_y^2+(z-y_3)^2}{2\rho\rho_y}.
\tag{1}
\]
The circle is compact in the exterior, so the infimum is strictly positive. For example the quotient is \(1+[(\rho-\rho_y)^2+(z-y_3)^2]/(2\rho\rho_y)\), and the numerator in brackets is bounded below by the squared distance from the circle to the wall.

**If \(R_i e^{-a_*}<\rho\) and \(\partial D_o\) meets this circle in infinitely many points, the two obstacles have different full complex far fields for every positive frequency and every incidence with nonzero transverse component.** An open arc of one circle suffices. In particular the strip condition holds for every \(\rho>R_i\). No symmetry of the outer wall is required. The same conclusion excludes membership of the prescribed outer Neumann trace in the shell normal-trace space at every shell multiplicity. [Shell equivalence](shell-matching.md)

When both obstacles share the rotation axis, Borges and Lai already exclude an oblique match by using its infinite incidence orbit. The [azimuthal-sector test](incidence-jets.md) also gives a single Fourier order of the far field that separates those coaxial candidates. The argument below uses azimuthal projections of the inner solution only. [Borges–Lai, Theorem 3.1](https://arxiv.org/pdf/2005.01541#page=6)

## A nonzero Fourier coefficient on the circle

Fix a compact band \(I\subset(0,\infty)\), and write \(s=|d_\perp|\in(0,1]\), where \(d_\perp\) denotes the horizontal component of incidence. Azimuthal projection of order \(m\ge0\) gives the incident field
\[
p_m(\rho',\varphi,z')=
 i^m e^{im(\varphi-\varphi_d)}e^{ikd_3z'} J_m(ks\rho').
\]
The series for \(J_m(t)\), divided by \((t/2)^m/m!\), differs from one by at most \(\exp(t^2/[4(m+1)])-1\). Indeed the terms after the leading one have absolute sum bounded by that expression, using \(m!/(m+j)!\le(m+1)^{-j}\). Consequently
\[
\|p_m\|_{C(\partial D_i)}
 \le C\frac{(ksR_i/2)^m}{m!},\qquad
|p_m(\gamma(0))|\ge\frac12\frac{(ks\rho/2)^m}{m!}
\tag{2}
\]
for all sufficiently large \(m\), with constants uniform for the band and all \(s\in(0,1]\). [Bessel series](https://dlmf.nist.gov/10.2.E2)

Rotation invariance and exterior uniqueness make the scattered field \(v_m\) for boundary datum \(-p_m\) a pure azimuthal order \(m\). It is exactly the order-\(m\) projection of the physical inner scattered field. Represent \(v_m\) by an outgoing combined double and single layer with density \(\psi_m\in C(\partial D_i)\). The inverse of the combined boundary operator is uniformly bounded on \(I\), by fixed-wall invertibility and operator-norm continuity in \(k\). Hence \(\|\psi_m\|_\infty\le C_I\|p_m\|_{C(\partial D_i)}\). [Colton–Kress, Theorem 2.5 and equation (2.19)](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=10)

For any fixed \(0<a<a_*\), the bilinear squared distance from \(\gamma(\varphi)\) to \(y\) is
\[
Q_y(\varphi)=\rho^2+\rho_y^2+(z-y_3)^2
       -2\rho\rho_y\cos(\varphi-\varphi_y).
\]
For \(|\operatorname{Im}\varphi|\le a\), its real part is strictly positive uniformly over wall sources and one azimuth period, since \(\operatorname{Re}\cos(\varphi-\varphi_y)\le\cosh a\). Axial sources have constant positive \(Q_y\). The principal root matches the physical root on the real circle. Hence the Green kernel and its source-normal derivative are holomorphic in \(\varphi\) and bounded uniformly on the closed strip, with constants independent of \(m,d\) and \(k\in I\). The layer gives the analytic continuation of \(v_m(\gamma(\varphi))\) there. The pure azimuth identity \(v_m(\gamma(\varphi))=e^{im\varphi}v_m(\gamma(0))\) extends to the strip. Evaluate it at \(\varphi=-ia\) to obtain
\[
|v_m(\gamma(0))|\le C_{I,a} e^{-ma}\|p_m\|_{C(\partial D_i)}.
\]
Choose \(a<a_*\) so \(R_i e^{-a}<\rho\). The ratio of this bound to the incident lower bound in (2) tends to zero geometrically, uniformly for oblique incidences and \(k\in I\). For each sufficiently large fixed \(m\) we obtain
\[
 |(p_m+v_m)(\gamma(0))|\ge\frac14\frac{(ks\rho/2)^m}{m!}.
\tag{3}
\]
This is an actual Fourier coefficient of the total field on the physical circle.

At a full far-field match, Rellich and unique continuation give equality in the outer exterior. Boundary continuity then gives zero inner total field at every point of \(\gamma\cap\partial D_o\). The inner total is real analytic on the entire circle in the exterior of \(D_i\). Infinitely many such zeros on this compact circle force identically zero trace by the one-variable identity theorem, contradicting (3). This proof uses completeness of the complex far field and exact circle contacts. It does not assume analyticity of the outer wall.

For a nonround example, take the inner radial profile \(a+b\omega_3^4\), with \(a,b>0\), and the outer radial profile \(B+\epsilon\omega_3^2\omega_1\), with \(0<|\epsilon|<B-a-b\). The outer wall is analytic, is not invariant under rotations about the inner axis, and contains the equatorial circle of radius \(B>R_i\). A condition allowing \(\rho<R_i\) follows directly from (1). If the height \(z\) is at distance greater than \(R_i/2\) from all inner wall heights, then for \(0<\rho\le R_i\) and each \(\rho_y>0\),
\[
(z-y_3)^2>R_i^2/4
 \ge (R_i-\rho_y)(\rho_y-\rho^2/R_i).
\]
This is the strict comparison of the quotient in (1) with \(\cosh\log(R_i/\rho)\), with a uniform strict margin by compactness. Such a circle also passes the strip condition.

## Stability of a prescribed arc under symmetry breaking

Fix one nonempty compact arc with nonempty relative interior in a circle satisfying (1), and assume it is on the base outer wall. For this fixed pair and band \(I\), there exist an integer \(M\ge1\) and \(c>0\) such that the \(L^2\) norm on the arc of the base physical inner total is at least \(c s^M\), uniformly over all real incident directions. For a full circle this follows from (3). On an arc, take \(M\) to be an order for which (3) holds and write the near-axial directions as \(d=s e+\sigma\sqrt{1-s^2}\,e_3\), with \(e\) a horizontal unit vector and \(\sigma=\pm1\). The Taylor coefficients of the incident wave of degree \(j\le M\) have azimuthal orders between \(-j\) and \(j\): each contains \(e^{i\sigma kz}\) times a polynomial in \(e\cdot x\) of degree at most \(j\), with coefficients depending on height. The same Fourier restriction holds for their total solutions on the circle by covariance. Taylor expansion in the bounded boundary data and separated combined-field operator gives the same expansion of the total field on the circle with uniform \(O(s^{M+1})\) remainder.

On the arc, the trigonometric functions of orders \(-M,\ldots,M\) remain linearly independent by analytic identity. A bounded linear functional on the arc \(L^2\) extracts order \(+M\) on their span. Apply it to the finite Taylor polynomial. It annihilates all terms of lower Taylor order, and the modulus of the leading coefficient is bounded below by (3) after division by \(s^M\) and passage to \(s\downarrow0\). This bound is uniform in \(k\in I,e,\sigma\). For the remaining incidences with \(s\) bounded away from zero, the arc norm has positive minimum by compactness and the exact arc exclusion. This proves the asserted power bound.

Perturb both walls by normal graphs of \(C^2\) norm at most \(\delta\) in fixed charts, and follow the fixed arc via the outer normal graph. The positive clearance is preserved. The pulled-back total trace on that arc changes in \(L^2\) by at most \(C\delta\), uniformly over \(I\) and \(S^2\). To see the Lipschitz dependence, pull the combined boundary operator back to the base inner wall. Its weakly singular kernels vary by \(O(\delta/|x-y|)\). In the double layer the source-normal contraction with the chord is \(O(|x-y|^2)\), and the corresponding difference after the normal-graph pullback is \(O(\delta |x-y|^2)\) by local second-order Taylor bounds. The surface Jacobian changes by \(O(\delta)\). These estimates give an \(O(\delta)\) operator difference on the fixed continuous-function space by integration. Uniform invertibility on \(I\) persists by the inverse perturbation identity. The incident boundary data and separated layer kernels on the moving arc change by \(O(\delta)\) as well. Thus
\[
 \|u_{i,\delta}|_{\text{moving arc}}\|_{L^2(\text{base arc})}
 \ge c |d_\perp|^M-C\delta.
\]
Whenever the right side is positive, the actual perturbed walls cannot match. This last test allows the inner and outer perturbations to break all rotational and reflection symmetries. It gives no separation on the axis or inside the indicated shrinking angular region.

## Transverse incidence needs no clearance condition on the circle

For incidence perpendicular to the rotation axis, **every exterior circle of positive radius has nonidentically zero inner total trace**, even when it fails (1). Thus infinitely many points of the outer wall on any one exterior circle exclude transverse matching at every positive frequency. The argument also gives a tilted band determined by a finite vertical interval containing the inner solid and the test circle.

Fix an exterior circle at height \(z_*\). Take \(L>R_i\) and a finite open cylinder \(\mathcal B=\{\rho<B,\ z_-<z<z_+\}\) with \(B>L\), containing the solid and test circle in its interior. Require the two cap heights \(z_\pm\) to be at distance greater than \(L/2\) from the full interval of inner wall heights. Let \(z_c=(z_-+z_+)/2\) and fix an incidence with \(s=|d_\perp|>0\) such that
\[
 k|d_3|(z_+-z_-)<\pi .
\tag{4}
\]
For transverse incidence (4) holds on any such cylinder. For a fixed circle, the height interval can be chosen once, so (4) provides an open band around transverse incidence, also uniformly over a bounded frequency band by using its upper frequency in (4).

We first bound the relative scattered error on the whole artificial boundary, including arbitrarily small positive radii on the caps. For \(0<\rho\le L\), continue the azimuth along \(\varphi=-ia\) with \(a=\log(L/\rho)\). Along the segment of continuation,
\[
 2\rho\cosh |\operatorname{Im}\varphi|
 \le 2\rho\cosh a=L+\rho^2/L .
\]
At a cap the real part of each squared distance is consequently at least
\[
(\rho_y-L)(\rho_y-\rho^2/L)+(z_\pm-y_3)^2
\ge (z_\pm-y_3)^2-L^2/4>0 .
\]
The lower bound is uniform over the caps and sources. The complex Cartesian coordinates remain bounded as \(\rho\downarrow0\) since \(\rho\cosh a\le L\) and \(\rho\sinh a\le L/2\). Hence the Green kernel and its source-normal derivative have a uniform bound along all these segments. The combined-field density estimate used in (2) and the pure-order identity at the shifted angle give
\[
 |v_m(\rho,0,z_\pm)|
 \le C(\rho/L)^m\frac{(ks R_i/2)^m}{m!}.
\]
For \(\rho\ge L\) anywhere on the artificial boundary, the real kernel is uniformly bounded and the same estimate holds without \((\rho/L)^m\). Thus on the entire artificial boundary off the axis,
\[
 |v_m(\rho,0,z)|\le C (R_i/L)^m\frac{(ks\rho/2)^m}{m!}.
\tag{5}
\]
The constant stays bounded on compact positive frequency bands. The estimate uses the actual outgoing solution in mode \(m\).

On the meridian with \(\varphi=0\), multiply \(p_m+v_m\) by the constant \(i^{-m}e^{im\varphi_d}e^{-ikd_3z_c}\) and denote its real part by \(w_m(\rho,z)\). Its incident part is
\[
 J_m(ks\rho)\cos(kd_3(z-z_c)).
\]
The cosine has a strictly positive uniform lower bound on the cylinder by (4). The lower Bessel bound from (2) holds uniformly for \(0<\rho\le B\) for all large \(m\), using the same series remainder. Equation (5) shows that \(w_m\) is strictly positive on the artificial boundary off the axis for all sufficiently large \(m\). It vanishes on the obstacle wall. It also extends continuously as zero to the exterior axis because the full projected field transforms by the nontrivial factor \(e^{im\varphi}\).

In the open meridian outside \(\overline D_i\), inside \(\mathcal B\) and with \(\rho>0\), the real function solves
\[
 w_{m,\rho\rho}+\rho^{-1}w_{m,\rho}+w_{m,zz}
       +(k^2-m^2/\rho^2)w_m=0.
\]
Choose \(m>kB\) in addition to the preceding large-order bounds. A negative minimum over the compact meridian closure would occur at an interior point with \(\rho>0\), where the equation and the negative zeroth-order coefficient forbid it. The strong maximum principle applies on each open component there. Each component reaches a point of the artificial boundary off the axis with positive value. Indeed the connected three-dimensional exterior remains path connected after removal of the axis, by polygonal path detours around this codimension-two line. Follow a path from the chosen point to the exterior of the artificial cylinder, and stop at its first crossing of the cylinder boundary. Its meridian projection stays in the same component until that crossing, which is off the axis and in the actual inner exterior. Continuity and the positive artificial value give positive interior values on that component. The strong maximum principle now yields \(w_m>0\) throughout the off-axis meridian in the cylinder.

In particular the Fourier coefficient at the test circle is nonzero. An infinite set of physical circle zeros still forces identically zero trace by real analyticity, hence excludes matching just as above. There is no assumption on the transverse clearance of that circle other than being in the exterior. For a tilted band of prescribed half-width one must choose a cylinder satisfying (4). The proof does not give unrestricted oblique directions on an arbitrary low-clearance circle.

## Hopf positivity for the physical high-order flux

At each off-axis point of the inner wall, the meridian boundary is smooth and the obstacle-outward normal lies in that meridian plane. The two-dimensional operator above is uniformly elliptic with bounded coefficients on a small neighborhood of the point, away from the axis. Since the rephased real mode is positive on the exterior side and zero on the wall, the Hopf boundary point lemma gives its strictly positive derivative into the exterior there. Equivalently, for the physical Neumann coefficient \(q_m=\partial_{\nu_i}(p_m+v_m)\) at any wall point of azimuth \(\varphi\) away from the axis,
\[
 \operatorname{Re}\left(i^{-m}e^{im(\varphi_d-\varphi)}e^{-ikd_3z_c}q_m\right)>0 .
\]
This holds for all sufficiently high orders on transverse incidence, or throughout the tilted band (4) for the chosen cylinder. For transverse incidence the rephasing has no axial factor. At an axial wall point the modal Neumann trace is zero for every nonzero order, since both the point and its unit normal are fixed by rotations and the trace transforms by the factor \(e^{im\varphi}\). This is a sign of a normalized physical Fourier coefficient. It makes no assertion about the unprojected Neumann trace.

[Arbitrary oblique incidence on horizontally exposed circles](oblique-horizontal-ray-exposure.md) uses the same artificial boundary estimate with a different interior comparison.
