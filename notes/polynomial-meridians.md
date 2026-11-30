# Complex continuation along polynomial meridians

Let \(e^{ikz}\), \(k>0\), illuminate an outer sound-soft obstacle
\[
 D_o=\{(x_1,x_2,z):-a<z<a,\ x_1^2+x_2^2<P(z)\},
\]
where \(P\) is a real even polynomial, \(P>0\) on \((-a,a)\) and \(\pm a\) are simple roots. Its boundary is a compact embedded real-analytic surface. The defining function \(x_1^2+x_2^2-P(z)\) has a nonzero transverse derivative away from the axis and a nonzero \(z\)-derivative at each pole. The domain is connected by its disk cross sections, and its exterior is connected by outward transverse paths. Let \(D_i\) be any smooth bounded sound-soft obstacle with connected exterior and \(\overline D_i\subset D_o\).

The tests below exclude equal full complex far fields for two concrete classes of such meridians and inner placements, with no frequency or shell multiplicity restriction. The proof only uses the physical exterior field of \(D_i\) and a definite domain of holomorphy for its layer representation.

## The tube of the physical field

Write \(u_i=e^{ikz}+u_i^s\) for the inner total field. Equality of the far fields implies \(u_i=0\) on the outer wall by Rellich, continuation and continuity. Write \(g=\partial_{\nu_i}u_i\) with normal pointing out of \(D_i\). The exterior representation is
\[
 u_i(x)=e^{ikx_3}-\int_{\partial D_i}g(y)\,
          \frac{e^{ik|x-y|}}{4\pi|x-y|}\,dS_y .
\]
This formula for the physical Neumann trace holds at every \(k>0\), including interior Dirichlet eigenfrequencies. It follows by applying Green's formula to the outgoing scattered part and then using the interior homogeneous equation for the incident wave to cancel its boundary contribution. [Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

For \(X=p+iq\in\mathbb C^3\), put \(Q_y(X)=\sum_{j=1}^3(X_j-y_j)^2\). Its real part is \(|p-y|^2-|q|^2\). Thus on the open tube
\[
 {\cal T}_i=\{p+iq: |q|<\operatorname{dist}(p,\overline D_i)\}
\]
every \(Q_y(X)\) has positive real part. Substitute the principal square root of \(Q_y(X)\) for \(|x-y|\) in the layer formula. On a compact subset of this tube the square roots are uniformly separated from zero for all \(y\in\partial D_i\). The integrands and their local derivatives are uniformly bounded there. Integration gives a holomorphic function \(U_i\) on the tube, which equals \(u_i\) at real exterior points.

In each regular complex meridian chart, the restriction of \(U_i\) is a holomorphic function of one variable. It vanishes identically in the connected chart domain as soon as it has an accumulating set of zeros at an interior point. We use overlapping charts entirely contained in \({\cal T}_i\). At a simple root \(z=z_*\) of \(P\), the holomorphic inverse function theorem parametrizes the curve \(w^2=P(z)\) by \(w\), with \(z=P^{-1}(w^2)\) on the local inverse branch through \(z_*\).

## Leaving the real wall and returning on an unbounded branch

Suppose \(b>a\) is a second simple root, \(P<0\) on \((a,b)\), and \(P>0\) for every \(z>b\). Assume
\[
 \sqrt{-P(z)}<\operatorname{dist}((0,0,z),\overline D_i)
 \qquad (a<z<b).                                                     \tag{1}
\]
On the real wall near the upper pole, \(U_i(\sqrt{P(z)},0,z)=0\). The pole chart parametrized by \(w\) carries these zeros through \(z=a\) to the imaginary-radius arc \(X=(i\sqrt{-P(z)},0,z)\) for \(z>a\) close enough. On the whole intermediate interval this arc lies in the tube by (1). Local square-root charts in \(z\) therefore propagate the zero along it. At \(z=b\) the image is a real exterior point, and the simple-root chart carries the zero across to \(X=(\sqrt{P(z)},0,z)\) for \(z>b\). Every point on this latter real arc is exterior to \(D_i\), and the real arc is connected and unbounded. Its entire trace vanishes by continuation, contradicting \(|u_i(x)|\to1\) uniformly as \(|x|\to\infty\) in the real exterior.

For the quartic
\[
 P(z)=A(a^2-z^2)(b^2-z^2),\qquad 0<a<b,\quad A>0,
\]
write \(z_i=\max_{\overline D_i}z\). The sufficient explicit condition is
\[
 a-z_i>\frac{\sqrt A}{2}(b^2-a^2).
\]
Indeed \(\operatorname{dist}((0,0,z),\overline D_i)\ge z-z_i\), and on \([a,b]\) the two nonnegative factors \(z^2-a^2,\ b^2-z^2\) have constant sum \(b^2-a^2\). A sharper sufficient clearance is
\[
 a-z_i>\max_{a\le z\le b}
       \bigl(\sqrt{A(z^2-a^2)(b^2-z^2)}-(z-a)\bigr).
\]
For example \(a=1,\ b^2=17/16,\ A=16/17\) fixes both the pole height and the equatorial radius at one. Every strictly nested inner obstacle with \(z_i<1-1/(8\sqrt{17})\) is excluded at every positive frequency. The quartic profile is decreasing for \(0<z<a\), so the example is star-shaped about the origin.

## Escaping in the complex equatorial chart

This second case does not require an unbounded real branch. Suppose \(P(-it)>0\) for \(t\ge0\) and set \(\rho(t)=\sqrt{P(-it)}\). Assume
\[
 \rho(t)/t\longrightarrow\infty,\qquad
 t<\operatorname{dist}((\rho(t),0,0),\overline D_i)\quad(t\ge0).       \tag{2}
\]
Near \(z=0\), the branch \(X(z)=(\sqrt{P(z)},0,z)\) is holomorphic and its real trace lies on the outer wall. Along \(z=-it\), the same branch has positive real radial coordinate \(\rho(t)\). The tube condition in (2) and local identity continuation give \(U_i(\rho(t),0,-it)=0\) for all \(t\ge0\).

For bounded real \(y\) on the inner wall and \(X=(\rho(t),0,-it)\),
\[
 Q_y(X)=(\rho(t)-y_1)^2+y_2^2+y_3^2-t^2+2it y_3 .
\]
It follows uniformly on the wall that \(\operatorname{Re}Q_y\) is bounded below by a positive constant times \(\rho(t)^2\) for large \(t\). The principal root then satisfies \(\operatorname{Re}\sqrt{Q_y}\gtrsim\rho(t)\) and
\[
 |\operatorname{Im}\sqrt{Q_y}|
 =\frac{|\operatorname{Im}Q_y|}{2\operatorname{Re}\sqrt{Q_y}}
 =O(t/\rho(t)).
\]
Consequently the scattered layer is \(O(\rho(t)^{-1})\) at fixed \(k\), while the incident factor is \(e^{kt}\). They cannot sum to zero.

For the even sextic
\[
 P(z)=(1-z^2)(1+z^4),\qquad a=1,
\]
one has \(\rho(t)=\sqrt{(1+t^2)(1+t^4)}\), with \(\rho(t)/t\to\infty\). For \(0\le t\le1\), \(\rho(t)-t\ge\sqrt{1+t^2}-t\ge\sqrt2-1\). For \(t\ge1\), \(\rho(t)\ge\sqrt2\,t\), giving the same lower bound. Thus (2) holds if \(\max_{\overline D_i}\sqrt{x_1^2+x_2^2}<\sqrt2-1\), since the distance to the inner closure is at least \(\rho(t)\) minus that transverse radius. This is a second fixed analytic star-shaped outer geometry. Indeed \(P'(z)=-2z(1-2z^2+3z^4)<0\) for \(0<z<1\). Its real profile has no radial branch past the poles.

## Scope and checked ingredients

Both explicit tests use placement restrictions on the inner obstacle. The first threshold can be made arbitrarily small across a family of quartics by taking their two positive roots close. At a fixed smooth pole, however, an imaginary radius grows like \(\sqrt{z-a}\) just outside that pole, so the tube test does not by itself cover arbitrarily small fixed-geometry clearances.

At fixed frequency, a radial-width estimate applies to close star-shaped shells. If both walls are positive radial graphs about the same center and their maximum radial gap is \(\delta\), integrating the interval Dirichlet estimate for \(ru\) along each ray gives \(\lambda_1(\Omega)\ge\pi^2/\delta^2\). The boundary terms in \(\int r^2|\partial_r u|^2=\int|\partial_r(ru)|^2\) vanish on each Dirichlet slice. Such a shell is connected, and a match gives two independent real Dirichlet modes at \(k^2\), the real and imaginary parts of the inner total field. Simplicity of the first eigenvalue therefore gives \(k\delta>\pi\). [Independence from the incident phases](ball-reference.md#clipping-the-physical-field-to-the-part-of-the-ball-outside-the-comparison)

For the normalized quartic family \(a=1\), \(b^2=1+\epsilon\), \(A=(1+\epsilon)^{-1}\), this covers all homothetic inner copies \(D_i=sD_o\) on any prescribed bounded frequency band after choosing \(\epsilon>0\) sufficiently small. The maximum outer radius from the origin is one, since \(P(z)\le1-z^2\) and \(P(0)=1\). The complex test excludes \(1-s>\epsilon/(2\sqrt{1+\epsilon})\). In the remaining range, \(\delta=1-s\), so the spectral test excludes a match whenever \(k\le 2\pi\sqrt{1+\epsilon}/\epsilon\).

A small pole clearance alone gives no bound approaching zero for the Hausdorff shell thickness, even for strictly nested convex analytic bodies of revolution. To see this for each quartic above, set \(R(z)=\sqrt{P(z)}\). For \(|z|<a\), with \(X=a^2-z^2\) and \(Y=b^2-z^2\),
\[
 \frac{R''(z)}{R(z)}
 =-\frac{1}{X}-\frac{1}{Y}-z^2\left(\frac{1}{X}-\frac{1}{Y}\right)^2<0.
\]
Concavity of the disk radii makes \(D_o\) convex. For a fixed \(0<t<1\), take \(D_i=\operatorname{diag}(t,t,s)D_o\), \(0<s<1\). The even radius profile decreases with \(|z|\), so these ellipsoidally scaled copies are strictly nested. Their pole clearance is \(a(1-s)\to0\) as \(s\uparrow1\). The outer equatorial point \((R(0),0,0)\) has distance at least \((1-t)R(0)\) from every inner closure.

### A near-sphere family

The same bounded-band conclusion is available for genuinely nonspherical strictly convex analytic walls converging to the sphere in \(C^\infty\). For integers \(m\ge2\), put
\[
 P_m(z)=(1-z^2)(1-e^{-\sqrt m}z^{2m}),\qquad
 b_m=e^{1/(2\sqrt m)},\qquad h_m=\sqrt{b_m^2-1}.
\]
The first real outward pole gap is \((1,b_m)\) and the exterior real branch persists for \(z>b_m\). On that gap, \(e^{-\sqrt m}z^{2m}\le1\) and hence \(-P_m(z)\le b_m^2-1\). Homothetic copies with \(1-s>h_m\) satisfy (1) and are excluded at every positive frequency. All remaining scales have radial gap \(1-s\le h_m\), since the maximal outer radius is one. The shell estimate excludes a match at \(k\le\pi/h_m\). In particular this frequency cutoff diverges with \(m\). For any fixed \(s_0<1\), all scales \(0<s\le s_0\) are excluded at every positive frequency when \(m\) is sufficiently large.

For smooth convergence, the defining equation on a ray \(r\omega\) is
\[
 r^2-1+e^{-\sqrt m}(1-r^2\omega_3^2)(r\omega_3)^{2m}=0.
\]
The radius belongs to \([\sqrt{1-e^{-\sqrt m}},1]\). On this interval the perturbation and each of its fixed-order derivatives in \(r\) and in angular charts are \(O_j(e^{-\sqrt m}m^j)\). The radial derivative of the defining function is bounded away from zero for large \(m\). Implicit differentiation gives convergence of the radial graph in every \(C^j\) norm. The principal curvatures are positive for large \(m\) by \(C^2\) convergence, and the walls are analytic by their polynomial defining equations and regularity. They differ from the sphere for \(0<|z|<1\), while keeping pole height and equatorial radius fixed at one.

For each fixed positively curved outer shape of maximal radial extent \(R_o\), let \(K_o>0\) be its cutoff from the [high-frequency upstream theorem](high-frequency-upstream.md) for the axial direction. Changing variables for the inner obstacle \(sD_o\) gives incidence at frequency \(ks\) for \(D_o\), so a potential match requires \(ks<K_o\). The shell estimate gives \(k(1-s)R_o>\pi\). Thus every scale \(s\ge K_oR_o/(K_oR_o+\pi)\) is also excluded at every positive frequency. This conclusion uses only the cutoff for the one shape.

An all-frequency upgrade for every scale of one member of the near-sphere family would follow from a uniform upper bound on these cutoffs along the family. Indeed at any remaining hypothetical match, \(ks>(1-h_m)\pi/h_m\to\infty\). The fixed-shape upstream theorem leaves open quantitative control of its threshold as \(m\) varies.

## Limitation for paths in the safe tube

The placement restrictions are intrinsic to using this particular tube and an escaping path when the two bodies are sufficiently close. More precisely, let \(\Gamma=\partial D_o\) be a compact smooth real component of the zero set of a real polynomial \(F\), with \(\nabla F\ne0\) on \(\Gamma\). There exists \(\delta_0>0\), depending only on this outer wall, such that whenever \(d_H(\overline D_i,\overline D_o)<\delta_0\), every continuous path in
\[
 \{X\in\mathbb C^3:F(X)=0\}\cap{\cal T}_i
\]
starting at \(\Gamma\) stays in a fixed bounded neighborhood of \(\Gamma\). This also applies to paths with complex azimuth.

Choose a compact real normal collar of radius \(r_0>0\) about \(\Gamma\) small enough that \(|F(p)|\ge c\,\operatorname{dist}(p,\Gamma)\) there for some \(c>0\). In each normal line \(F\) vanishes at the wall point and its derivative has magnitude bounded below, with constant sign along that line, by regularity and compactness. In particular there are no other real zeros in the collar, and \(|F|\ge c r_0\) on its outer edges. For \(p\) in the collar and \(|q|\) sufficiently small, the polynomial expansion gives
\[
 |\operatorname{Re}F(p+iq)-F(p)|\le C|q|^2
\]
with a common \(C\). Its term of degree one in \(q\) is purely imaginary. On the complex zero set this implies \(\operatorname{dist}(p,\Gamma)\le (C/c)|q|^2\). Also
\[
 \operatorname{dist}(p,\overline D_i)
 \le \operatorname{dist}(p,\Gamma)+d_H(\overline D_i,\overline D_o)
\]
by choosing a nearest wall point. Take \(\eta>0\) with \(C\eta^2<c r_0\) and \((C/c)\eta\le1/2\), and take \(\delta_0=\eta/2\). A path as above cannot first leave the collar through a real edge with \(|q|\le\eta\), because then \(|F(p)|\le C\eta^2<c r_0\). It cannot first reach \(|q|=\eta\) with \(p\) still in the collar, because \(\operatorname{dist}(p,\overline D_i)<\eta\) there. Thus it stays in the real collar with \(|q|<\eta\).

For the real-\(z\) gap in the quartic test there is an additional exact obstruction for centered homothetic inner bodies. At an inner axial pole \(y=(0,0,sa)\) the kernel argument on any complex azimuth of that meridian is \(Q_y(X)=P(z)+(z-sa)^2\), independent of the azimuth. For \(a<z<b\), the condition \(\sqrt{-P(z)}<z-sa\) is therefore necessary in the safe tube. It is also sufficient along the pure imaginary radial path because \(sa\) is the inner upper support height.

These statements trap paths only in the stated sufficient domain of holomorphy. A point where a kernel argument is on the principal square-root cut need not be a singularity of an analytically continued kernel. Even a vanishing kernel argument for one source point need not be a singularity of the integrated field. The argument gives no obstruction to continuing the physical field through a larger domain.

Lean checks the squared-distance and kernel estimates, holomorphy of the integrated outgoing layer, and the contradiction obtained by continuing equality with the incident field from an accumulating germ to a point on a connected chart where the incident modulus exceeds the integral bound. It also checks the explicit quartic and sextic clearance inequalities. The geometric chart overlaps and unbounded-arc constructions are proved above on paper. [Kernel estimates](../InverseScattering/ComplexEscape.lean) · [Holomorphic integration](../InverseScattering/HolomorphicLayer.lean) · [Meridian obstruction](../InverseScattering/PolynomialMeridians.lean)
