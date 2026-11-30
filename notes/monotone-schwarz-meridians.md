# Determination from one axial wave for a class of analytic meridians

Let the bounded smooth sound-soft bodies have connected exteriors, a common axis \(z\), and an equatorial mirror \(z=0\). For each body take its outermost circle of cylindrical radius \(R>0\) in the plane \(z=0\). Assume its wall is regular there and its exterior is locally on the increasing-radius side. Put \(s=z+i\rho,\ t=z-i\rho\) on the complex meridian. Assume its regular real analytic wall germ at that circle has the following continuation:
\[
 s=i x,\quad t=-i\sigma(x),\qquad
 a<x<R+\eta,\quad -\infty<a<R,\quad \sigma(R)=R,\quad
 \sigma>0,\quad x+\sigma(x)>0,\quad \sigma'<0,\quad \lim_{x\downarrow a}\sigma(x)=+\infty .
\]
Here \(\sigma\) is real analytic on the indicated interval. Its holomorphic germ at \(R\) must parametrize the complexification of the physical wall. No uniform complex width of the graph at \(a\) is assumed.

**Two such bodies with different equatorial radii cannot have equal full complex far fields for the same axial plane wave at any \(k>0\).** For equal radii, a match forces equality of the equatorial wall germs. If both walls are connected and real analytic everywhere, equal data therefore determine the body in this class, even for crossing comparisons. In particular matching the prescribed exterior Neumann trace is impossible for a strictly nested pair in the class at any shell multiplicity. The aperture is the full observation sphere. For axial incidence an open interval of common scattered values on the far positive symmetry axis is already sufficient by the axial Taylor recurrence. [Axis determination](axial-transform.md#the-axis-germ-and-its-domain-of-continuation) · [Shell equivalence](shell-matching.md)

## Continuing the physical field past the narrower equator

Order the radii \(R_1<R_2\). In this proof subscripts order the equatorial radii only. At the wider equator the narrower body's physical field is in its own real exterior. If the far fields match, this field has zero trace on the wider equatorial patch: the outward equatorial ray is in the unbounded common exterior. A short outward radial segment and a sufficiently small graph chart connect the neighboring exterior side to this ray, by compact clearance away from its initial wall point. Apply Rellich, continuation and continuity. The field has zero trace on the narrower wall as well.

Write \(\rho=(x+y)/2,\ z=i(x-y)/2\) when \(s=ix,t=-iy\). For the incident plane wave \(e^{ikz}\), put \(\lambda=k/2\), \(v=\sqrt{\rho}\,u\), and let \(w\) denote its scattered component. On this real slice of the complexified coordinates,
\[
 v^{\rm inc}(x,y)=\sqrt{(x+y)/2}\,e^{\lambda(y-x)},\qquad
 w_{xy}=Q(x,y)w,\qquad Q=-k^2/4-1/[4(x+y)^2].
\]
The positive square root is used throughout. The same equation holds for the incident and total fields. Reflection in the common equatorial mirror covers the opposite axial incidence.

Choose \(x_0>R_1\) just above \(R_1\), with \(x_0<R_2\). For \(y>R_1\) the physical outgoing single layer of the narrower body gives the branch along \(x=x_0\). For a real source of radius \(r_b\), axial height \(z_b\), and azimuth \(\phi\), its squared distance is
\[
 q=(z-z_b)^2+\rho^2+r_b^2-2\rho r_b\cos\phi,\quad
 \operatorname{Im}q=(y-x)z_b,\quad \operatorname{Re}q\ge(x-r_b)(y-r_b)+z_b^2 .
\]
For \(x,y>R_1\), if \(z_b=0\) then \(r_b\le R_1\); if \(x=y\) the distance is physical and strictly positive. In the remaining case the imaginary part is nonzero. Thus the principal-root layer gives a single branch on a neighborhood of the entire real quadrant, locally uniformly on compact sets. For fixed \(x_0>R_1\), the coefficient of \(y\) in \(q\) is \(x_0-r_b\cos\phi+i z_b\), uniformly nonzero by the equatorial radius condition and compactness. Consequently \(c y\le |q|\le C y\), \(q_y=O(1)\) for large \(y\), uniformly in every source. The same bounds hold uniformly for \(x_0\) in a compact subinterval of \((R_1,\infty)\). The Green kernel and its first derivative, including the gauge, give \(|w_0(y)|+|w_0'(y)|\le C_k e^{C_k\sqrt y}\), where \(w_0(y)=w(x_0,y)\). [Principal-branch criterion](../InverseScattering/RefinedSchwarzGeometry.lean) The analytic Dirichlet extension at the real inner equator supplies the short remaining leg to \(m_0=\sigma_1(x_0)>0\). Choose \(x_0\) near enough to \(R_1\) for this overlap at the frequency under consideration. No global outgoing continuation through the inner body is required.

On \(a_1<x\le x_0,\quad y\ge\sigma_1(x)\), the scattered field continued with the physical Dirichlet data satisfies
\[
\begin{aligned}
 w(x,y)={}&w_0(y)-w_0(\sigma_1(x))-v^{\rm inc}(x,\sigma_1(x))\\
 &+\int_{x_0}^{x}\int_{\sigma_1(x)}^{y}Q(s,t)w(s,t)\,dt\,ds . \tag{1}
\end{aligned}
\]
On every compact subtriangle this is the unique solution obtained by Volterra iteration. To continue it holomorphically, subdivide the finite horizontal interval in descending order from \(x_0\) so that each pair of consecutive endpoints satisfies \(x_{j+1}+\sigma_1(x_j)>0\). Compact clearance from the axis on the wall ensures such a partition. On each step use thin convex complex rectangles around the horizontal step and the heights from \(\sigma_1(x_j)\) to the required upper cutoff. Enlarge them slightly so that the inner graph maps the first into the second, and their closures avoid \(x+y=0\). The previous step supplies the seed for the next. Integrate on straight segments. Boundedness of the kernel and one ordered integration variable give locally uniform convergence with an exponential majorant. The field agrees with the physical analytic germ near the inner equator by (1) and the two data, then with the common layer on the overlaps. Increasing compact segments give compatible solutions by uniqueness. In particular the wider wall's continued zero trace enters this triangle wherever its branch comes down from its equator and stays above \(\sigma_1\). [Construction and gluing of the characteristic data](thick-lemniscate-goursat.md)

## Why even an arbitrarily small positive gap between the two tails is impossible

Fix \(0<\alpha<\lambda\). On the triangle introduce the positive weight
\[
 N(x,y)=\sqrt{1+y}\exp\{\alpha y+(\lambda-\alpha)\sigma_1(x)\}.
\]
All three terms outside the integral in (1) are bounded by \(C N(x,y)\). This follows from the seed estimate, \(m_0\le\sigma_1(x)\le y\), and finite \(a_1<x\le x_0\). Since \(x+\sigma_1(x)>0\) and this sum diverges at the finite endpoint, it has a positive lower bound. Thus \(B=\sup |Q|<\infty\) there. For \(x\le s\le x_0\) and \(\sigma_1(x)\le t\le y\), the point \((s,t)\) remains in the triangle and \(N(s,t)/N(x,y)\le e^{-\alpha(y-t)}\). Each iteration in \(t\) costs at most \(1/\alpha\), and the ordered \(s\) integrals at order \(j\) cost \((x_0-x)^j/j!\). Summing gives the uniform estimate
\[
 \frac{|w(x,y)|}{\sqrt{1+y}\,e^{\lambda y}}
 \le C\exp\{B(x_0-a_1)/\alpha\}\,e^{-(\lambda-\alpha)(y-\sigma_1(x))}.        \tag{2}
\]
[Weighted integrals and summed estimate in Lean](../InverseScattering/SchwarzWeightedTriangle.lean) · [Rectangular integral estimate](../InverseScattering/SchwarzVolterraBound.lean)

All constants may depend on the fixed wavenumber, wall and choice of seed, but not on either variable in the triangle.

Differentiating (1) in \(y\) gives an interval integral without differentiation of the inner data:
\[
 w_y(x,y)=w_0'(y)+\int_{x_0}^x Q(s,y)w(s,y)\,ds .
\]
For each fixed \(s>a_1\) in the integration interval, (2) makes the integrand divided by \(\sqrt{1+y}e^{\lambda y}\) tend to zero. Extend this integrand by zero outside its triangular domain. It is uniformly bounded on the whole finite interval \([a_1,x_0]\), so dominated convergence bounds the absolute values of **all** the partial integrals there by a quantity tending to zero. The seed derivative has the same normalized limit. Thus
\[
 \sup_{a_1<x\le x_0,\ \sigma_1(x)\le y}
 \frac{|w_y(x,y)|}{\sqrt{1+y}\,e^{\lambda y}}\longrightarrow 0 .
\]
On the same moving sections \(v^{\rm inc}_y=(\lambda+1/[2(x+y)])v^{\rm inc}\) is real positive and its normalized value is bounded below by a fixed positive constant for large \(y\). Consequently **\(\partial_y\operatorname{Re}v>0\) everywhere in that triangle at large \(y\)**. For \(x\) close enough to \(a_1\) the lower endpoint \(\sigma_1(x)\) itself is large; starting from zero there, the field cannot return to zero at any larger height. The conclusion allows every rate at which the two wall graphs might approach one another. [Uniform partial integrals and one-zero conclusion in Lean](../InverseScattering/SchwarzTailDerivative.lean)

On any compact \(x\) interval away from \(a_1\), (2) directly gives \(v/v^{\rm inc}\to1\).

## Exhausting the possible relative positions

If \(a_2>R_1\), the wide wall has \(x\downarrow a_2\) with \(y=\sigma_2(x)\to\infty\) entirely in the physical layer quadrant. The seed distance bounds hold uniformly in \(x\) near \(a_2>R_1\), so its scattered part grows at most as \(C_ke^{C_k\sqrt y}\). The incident part on the same wall grows as \(\sqrt y e^{\lambda y}\), a contradiction.

Otherwise choose \(x_0\) as above. At \(x_0\) the wide branch is above the narrow one, since \(\sigma_2(x_0)>R_2\) and \(\sigma_1(x_0)<R_1\). A first finite intersection on their common interval is impossible. If the slopes differ there, both characteristic slopes \(dt/ds=-\sigma_j'\) are positive, so their ratio cannot be the nontrivial root of unity required of distinct nodal tangents. If slopes agree, the two distinct analytic zero curves have the same noncharacteristic tangent, impossible for a nonzero Helmholtz germ. The leading harmonic polynomial would contain the square of its tangent form. The germs really are distinct: equality on a subarc would propagate to \(x_0\), where their heights differ. Both zero traces reach the first intersection in the same continuation by (1). [Crossing and tangency lemmas](complex-wall-intersections.md#the-local-obstruction)

If \(a_2<a_1\), an intersection is forced because \(\sigma_1(x)\) diverges at \(a_1\) while \(\sigma_2\) is finite there. If \(a_1<a_2\le R_1\), (2) applies with bounded inner height as \(x\downarrow a_2\), while the wider height tends to infinity. If \(a_1=a_2\), both heights diverge and their graphs remain strictly ordered; strict positivity of \(\partial_y\operatorname{Re}v\) between them contradicts their two zero values. These are all cases.

For equal real equatorial radii, both walls have the same equatorial point and radial normal by regularity and symmetry. Each field has a holomorphic Dirichlet extension at the common equator. The outward equatorial ray lies in the unbounded common exterior because this circle is outermost in the equatorial plane for both bodies. The local outward sides of the two regular wall graphs share a real open patch meeting that ray. Exterior equality there identifies both analytic germs. Distinct wall germs would have the same noncharacteristic tangent, the preceding double-factor contradiction. If the two connected walls are analytic globally, equality of germs extends along the compact embedded analytic walls by the identity theorem in local graph charts. Thus both bound the same solid.

## A family with arbitrary degree, levels, and common or different foci

In fixed axial and equatorial coordinates take the solids of revolution with signed meridian
\[
       |c+(-1)^{n+1}(z+i\rho)^{2n}|<L,\qquad 0<c<L,\quad n\ge1.
\]
All have a smooth connected analytic boundary and connected exterior. Their equatorial radius \(R=(c+L)^{1/(2n)}\) bounds the transverse radius everywhere by the triangle inequality. The required positive decreasing graph is
\[
 \sigma(x)=\left(c+\frac{L^2}{x^{2n}-c}\right)^{1/(2n)},\qquad
         x>a=c^{1/(2n)} .
\]
Hence one axial complex far field at any positive frequency determines the entire obstacle within this family. In particular two levels of the **same polynomial**, whose complex affine wall equations have no common solution, are distinguished. For instance the solids \(|1+(z+i\rho)^2|<2\) and \(|1+(z+i\rho)^2|<4\) are strictly nested, nonspherical, and contain both foci. The difference of their squared wall levels is the constant twelve, precluding any affine intersection. Their single-wave far fields differ at every positive frequency.

For nonaxial incident directions, the established common-axis uniqueness theorem of Borges and Lai applies to these solids. The proof above treats the axial directions for which the rotational orbit of the incident direction is a singleton. [Borges–Lai, Theorem 3.1](https://arxiv.org/pdf/2005.01541#page=6)

For a concrete crossing comparison, take \(n=1,L=4\) and \(c=1,2\). The first wall has axial radius \(\sqrt3\) and equatorial radius \(\sqrt5\); the second has axial radius \(\sqrt2\) and equatorial radius \(\sqrt6\). Each solid has points outside the other. [Lean verification of the family equations and examples](../InverseScattering/CassiniLevels.lean)

The [unbounded-endpoint theorem](collapsing-schwarz-tail.md) permits any positive continued cylindrical radius on a decreasing branch reaching infinite height, including a radius tending to zero at arbitrary speed. Its proof uses [growth on a cone](incoming-wave-cone.md) or [logarithmic and narrow-strip comparisons](critical-schwarz-tail.md). A general smooth meridian need not have such an analytic continuation.
