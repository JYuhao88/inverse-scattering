# A focus test for axial scattering by a polynomial lemniscate of revolution

Let \(P\) be a nonconstant real polynomial and \(L>0\). Suppose the meridian of the outer solid is a bounded conjugation-symmetric component \(U\) of \(\{|P(\zeta)|<L\}\) with smooth regular Jordan boundary. Here \(\zeta=z+i t\), where \(t\) is signed distance from the axis in a meridian. Rotate the solid meridian about the \(z\)-axis and assume the resulting wall is smooth. For any strictly nested bounded inner obstacle with smooth boundary and connected exterior, define the projection of its rotational hull by
\[
 K_i=\{z+i t:\text{some }(x_1,x_2,z)\in\overline D_i\text{ satisfies }|t|\le\sqrt{x_1^2+x_2^2}\}.
\]
Assume \(K_i\Subset U\). This last inclusion is automatic under strict nesting if the outer meridian has interval sections in \(t\) at fixed \(z\).

**If the full complex far fields for one plane wave of any incident direction agree at a positive wavenumber, then every root of \(P\) in \(U\) belongs to \(K_i\).** Even coincidence of the scattered fields on an open interval in the far positive real axis suffices. The same necessary condition holds for each pure axial standing incidence. The inner obstacle can be asymmetric. In particular a missed focus rules out the prescribed normal trace at every positive wavenumber, also when the shell and both solids resonate. No restriction on the number or kind of singularities of the inner field is imposed.

## Reaching a missed focus by a path on the actual nodal wall

Suppose \(P(a)=0\) for \(a\in U\setminus K_i\). The compact set \(K_i\) is symmetric under conjugation. Each nonempty slice at fixed real part is an interval centered on the real axis, since a real rotation orbit projects to a complete diameter. Its complement is path connected: from a point outside \(K_i\) travel vertically away from the central real axis until clear of the bounded set, and join the upper and lower exterior at large real part.

Consequently there is a path from \(a\) to the outer level curve \(\partial U\) inside \(U\setminus K_i\) except at its final point. One can take the first exit along a path to infinity, or join to a free collar of the regular level curve. A small change in this collar gives a nonreal endpoint \(b\) with \(P'(b)\ne0\). Reverse this path and denote its complex coordinate by \(s_-\). Make detours in the open set to avoid every other root and the finitely many points at which \(L^2/P(s_-)\) is a finite critical value of \(P\). Start \(s_+=\overline b\) at \(s_-=b\), and lift by
\[
             P(s_+)P(s_-)=L^2 .
\]
This is the complexified physical level equation, since \(P\) has real coefficients. At the initial point the physical arc supplies a germ of zeros for the inner total field if the obstacles match. Along the interior path \(|P(s_+)|>L\), so the lifted endpoint stays outside \(K_i\). The other endpoint stays outside it by construction. Until the limit \(a\) the lift exists by the polynomial covering off its finite critical values.

As \(s_-\to a\), \(s_+\) tends to infinity. The end may be followed with \(s_+\) going to infinity along any prescribed straight ray. Indeed a final simple approach to \(a\) lifts to a punctured local branch of the compact normalized algebraic curve above \((\infty,a)\). Equivalently use local coordinates at the zero of \(P(s_-)\) and the pole of \(P(1/v)\), \(v=1/s_+\): after taking analytic roots of nonvanishing factors the equation has the form \(u^h=v_1^m\). On each resulting branch \(1/s_+\) has a zero of finite order, so it admits a local inverse along the desired ray. Join to this ray within the punctured branch; throughout a small neighborhood \(s_-\) stays close to \(a\) and \(s_+\) stays large. Both endpoints therefore have uniform positive clearance from \(K_i\) along the complete path. Fill in its real approach from a far positive axis point to \(b\) along the meridian complement of \(K_i\); the two endpoints there are conjugates, both outside \(K_i\).

## Comparing the outgoing and incident fields

For incidence direction \(d\), the inner normalized scattered axis germ \(H(Z)=e^{-ikZ}u_i^{\rm sc}(0,Z)\) is single-valued and holomorphic outside \(K_i\) and is \(O(1/Z)\) at complex infinity. This follows by integrating the actual compact-wall single layer on the axis, since the two branch points for a source of height \(y_z\) and radius \(\rho_y\) lie at \(y_z\pm i\rho_y\) and the segment joining them is contained in \(K_i\). It uses no inner symmetry. Surround \(K_i\) by a finite contour \(\partial N\) avoiding the complete pair of endpoint trajectories constructed above. Choose \(\overline N\) inside their clearance from \(K_i\). The [axial Cauchy representation and continuation](axial-singularity-carrier.md#a-contour-representation-adapted-to-the-path) give the scattered field along the path as
\[
 W=\frac1{2\pi i}\int_{\partial N}
         H(q)e^{ikq}\frac{e^{ik r_q}}{r_q}\,dq,
 \qquad r_q^2=(s_+-q)(s_--q).
\]
On the positive far axis, equal far fields give equal scattered fields by Rellich and exterior continuation. Equality on an open far axial interval alone gives the same axial germ by one-variable analytic continuation. Average the *outer* solution over rotations about the axis. Its scattered part is a rotation-invariant Helmholtz solution with exactly this axial germ, so it equals \(W\) near the far axis by the axial recurrence. Approach the physical arc through the exterior of \(\overline U\), which is disjoint from \(K_i\); one can follow the exterior collar to the chosen \(b\). The averaged total field vanishes on the arc because the whole rotation orbit lies on the outer wall. Thus \(I_0^{\rm inc}+W=0\) there and along the lifted complex path. With \(d_z\) the axial component and \(d_\perp=\sqrt{1-d_z^2}\), the incident average is
\[
 I_0^{\rm inc}(t,z)=e^{ikd_z z}\frac{1}{2\pi}\int_0^{2\pi}e^{ikd_\perp t\cos\phi}\,d\phi .
\]
All incident factors are entire in the two meridian coordinates. The meridian coordinates are \(z=(s_++s_-)/2,\ t=(s_+-s_-)/(2i)\). They are now both complex.

On every final ray \(|s_+|=T,\ s_-\to a\), the distance \(|s_--q|\) is bounded above and strictly below uniformly over \(q\in\partial N\), while \(|s_+-q|\) grows like \(T\). On either sheet \(c\sqrt T\le |r_q|\le C\sqrt T\). Hence the contour integral is \(O(T^{-1/2}e^{Ck\sqrt T})\). For axial incidence take \(s_+=-i\,\operatorname{sgn}(d_z)T\), so the traveling incident modulus grows like \(e^{kT/2}\) up to fixed positive factors. For sine and cosine choose \(s_+=-iT\); both have the same exponential growth rate.

For \(d_\perp>0\), take \(s_+=T\) real. The axial exponential then has modulus bounded above and below. The other factor is the average of \(e^{(x+iy)\cos\phi}\) with \(x+iy=kd_\perp(T-s_-)/2\). Here \(x=kd_\perp T/2+O(1)\) and \(|y|\) stays bounded. Normalize the positive weight \(e^{x\cos\phi}\,d\phi\) to a probability measure. It concentrates at \(\cos\phi=1\): the complement of any cap has exponentially smaller weight than a narrower cap. The weighted average of \(e^{iy(\cos\phi-1)}\) thus tends to one, using the bound \(|y|(1-\cos\phi)\). The unnormalized positive average is bounded below by a fixed multiple of \(e^{x/2}\) on \(\cos\phi\ge1/2\). Hence the modulus of the averaged incident field grows exponentially in \(T\) for each fixed nonaxial direction. This again contradicts the continued zero trace. The concentration of the actual angular integral for bounded imaginary part and its exponential lower bound are machine checked. [Lean angular integral](../InverseScattering/FocalAngularConcentration.lean) The axial normalized kernel bound is uniform on the contour and is proved for both square-root sheets. [Lean focal estimate](../InverseScattering/FocalKernelTail.lean)

The proof uses the actual Helmholtz field and the actual strict inner support through \(H\). [Outer Dirichlet and Neumann trace equivalence](shell-matching.md)

## An all-frequency exclusion for two nonspherical analytic walls

Take \(P(\zeta)=\zeta^2+1,\ L=3\), with foci \(i\) and \(-i\). In meridian variables
\[
 |P(z+it)|^2=(z^2+1)^2+2(z^2-1)t^2+t^4.
\]
The outer solid is the sublevel \( |P|<3\). The level is regular (the only critical point of \(P\) is zero, with \(|P(0)|=1\)). Its meridian consists of interval slices for \(|z|<\sqrt2\): setting \(s=z^2,\ y=t^2\), its positive upper root is \(y=1-s+\sqrt{9-4s}\), and its lower root is negative for \(0\le s<2\). Outside this range there are no additional slices, since at \(s\ge2\) the polynomial in \(y\ge0\) is increasing. The surface is smooth at the two axial poles by the nonzero axial derivative there.

Choose the inner solid in cylindrical coordinates by
\[
 \rho^2<(1-z^2)(81/100+4z^2).
\]
It has \(|z|<1\), a smooth connected wall with regular axial poles, and a nonconvex waist. Its squared radius is \(0.81+3.19z^2-4z^4\le 0.81+3.19^2/16<1.45\). On its entire closed projection \(|P|^2\le4+1.45^2<9\), since \(z^2\le1\) makes the mixed term nonpositive. Thus the enclosure is strict. At \(z=0\) the inner radius is \(0.9\), so neither focus at transverse distance \(1\) belongs to \(K_i\), despite some other sections having radius greater than \(1\). The focal test separates the two walls at **every** \(k>0\) for **every** plane-wave direction. Lean verifies strict enclosure, the missed foci, a section wider than the focal radius, and noncircularity of both meridians. [Exact geometry](../InverseScattering/LemniscateFocus.lean)

When the inner projection contains every focus, the complex angle test can still exclude some pairs. [A family enclosing all foci](complex-wall-intersections.md)
