# What a smaller convex obstacle must intercept near a spherical outer wall

Fix a radius \(a>0\), a center at the origin and an axial unit direction \(d\). Consider smooth strictly nested convex sound-soft pairs \(D_j\Subset O_j\) with a common reflection across the fixed equatorial plane \(d^\perp\). Let the outer closures converge to the closed ball \(\overline B_a\) in Hausdorff distance. No uniform derivative or curvature bounds are imposed on either wall. If the full complex far fields match at \(k_j\to\infty\), every Hausdorff limit \(K\) of the inner closures satisfies
\[
            h_K(m)\ \ge\ a\sqrt{\frac{1+|m-(m\cdot d)d|}{2}}
                 \qquad(m\in S^2).                                      \tag{1}
\]
In particular \(\overline B_{a/\sqrt2}\subset K\), and the transverse support of \(K\) equals that of the sphere in every transverse direction. At nonaxial directions (1) gives a stronger constraint than inclusion of the ball of radius \(a/\sqrt2\).

There is also an **all-frequency consequence**. For each \(0<\gamma<a/\sqrt2\) there exists \(\epsilon(a,\gamma)>0\) such that if a smooth convex mirror-symmetric outer wall is within Hausdorff distance \(\epsilon\) of \(\overline B_a\), every strictly nested smooth convex mirror-symmetric inner body missing a point of \(\overline B_\gamma\) has different far fields for the single axial plane wave, for every \(k>0\). The same holds with a fixed positive deficit from the right side of (1) in some support direction, which may vary with the pair. Thus the range excluded at *every* wavenumber includes nonspherical pairs separated by a substantial fraction of the reference radius. The proof does not give the size of the tolerance.

## A local test at an illuminated support point

More generally, suppose a bounded varying star-shaped inner body converges as a closed set to \(K\), and the convex outer bodies converge to a full-dimensional convex body having a smooth patch near an exposed point \(p\) with outward normal \(n\). Assume \(p\) is its unique support point for \(n\) and \(d\cdot n<0\). Write \(v=d-2(d\cdot n)n\). At high-frequency matches the closed backward half-line
\[
                            \{p-sv:s\ge0\}                                \tag{2}
\]
must meet \(K\). No asymptotic expansion of a scattered field on a varying reflecting wall is needed. The proof only uses the zero Dirichlet value of the physical inner field on that wall.

If (2) misses \(K\), compactness separates it by a positive distance. By nesting \(K\) lies in the limiting outer body. Since \(p\notin K\) is the unique outer maximizer, \(h_K(n)<n\cdot p\). A fixed compact neighborhood of \(K\) still misses the half-line and stays strictly below the support plane. It includes every inner body eventually. Choose a smooth cutoff zero on a smaller neighborhood of \(K\), one outside this fixed compact neighborhood. The outgoing free potential of its commutator source represents the exact inner scattered field near \(p\). The source has \(L^1=O(k)\) uniformly and is supported away from (2), strictly below the support plane. The uniform star-shaped volume resolvent bound also gives \(L^2=O(1)\) for the scattered field on a fixed separated slab. [Volume source and half-space evolution](convex-transverse-limit.md#the-inner-outgoing-field-in-the-separated-box)

Use the tangent plane at \(p\) for coordinates \(q\in\mathbb R^2\), with vertical direction \(n\). Every possible ray direction \(w=(p-y)/|p-y|\) from the compact source support has positive vertical component, uniformly separated from zero. Its tangential component cannot be \(d_T=d-(d\cdot n)n\): the unique upward unit vector with this component is \(v\), which would put \(y\) on (2). These uniform angular gaps persist in a small box about \(p\). Choose a smooth angular cutoff there and partition it into finitely many pieces on each of which one particular coordinate of \(\xi-d_T\) is bounded away from zero with constant sign. The exact upward Fourier evolution with \(\Lambda(\xi)=\sqrt{1-|\xi|^2}\) and bounded plane data holds on this box by the separated-source argument. The earlier proof of that representation applies with the cutoff equal to one on these source directions, even if it is zero in a neighborhood of \(d_T\).

On a smaller rectangle the outer upper graphs \(z=f_j(q)\) are smooth and concave. They converge uniformly there to the limiting smooth graph, including convergence of their gradients on smaller compact sets. For the latter assertion the directional derivative of a concave graph is bounded between its two fixed-step difference quotients. First pass to the limit with the step fixed and then make the step small, using uniform continuity of the limiting gradient. The limiting slope at \(p\) is zero. In the integral on the graph, removing the incident phase gives derivative in the selected coordinate \(l\)
\[
                   \xi_l-(d_T)_l + (\Lambda-d\cdot n)\,\partial_l f_j .
\]
Choose a closed rectangle inside the projection of the limiting upper graph, with a slightly larger such rectangle about it. Interior points of those projections persist by convexity and support convergence; the upper graphs converge there by Hausdorff convergence and local concavity. Shrink the rectangle and then take large \(j\), so the second term is less than half the angular separation. Average with a smooth integral-one test compactly supported inside it. One integration by parts has no endpoint term and gives the weight \((1+|\partial_{ll}f_j|)dq\). Its projection to the other coordinate has uniformly bounded density by concavity and bounded slopes. The two-dimensional oscillatory kernel estimate gives an averaged dephased scattered field of size \(O(\sqrt{k_j^{-1}\log(2k_j)})\) after summing the finite angular partition. At a match this average equals \(-1\). This proves the chord condition. [Integration by parts and squared-kernel estimate](convex-transverse-limit.md#one-integration-by-parts-and-a-convex-curvature-estimate)

## Computing the support profile of the spherical limit

Take an arbitrary unit \(e\perp d\) and \(0<\theta\le\pi/4\). Use
\[
 n=\cos\theta\,e-\sin\theta\,d,\qquad p=an,\qquad
 v=\sin(2\theta)e+\cos(2\theta)d,\qquad
 m=\cos(2\theta)e-\sin(2\theta)d .
\]
Then \(m\cdot v=0\) and \(m\cdot p=a\cos\theta\). Any point of intersection of (2) with \(K\) proves \(h_K(m)\ge a\cos\theta\). As \(e,\theta\) vary these directions sweep the open upstream hemisphere through the pole. The equatorial case follows by continuity. Reflecting covers the downstream hemisphere, with \(\cos(2\theta)=|m-(m\cdot d)d|\) in the formula. The support-function characterization of convex containment proves the centered-ball inclusion. [Lean chord identities and lower bound](../InverseScattering/ReflectedChordSupport.lean)

For the all-frequency consequence take a sequence contradicting the tolerance statement. Suppose first that its wavenumbers have a bounded subsequence. Since the convex outer obstacles converge to the ball, they lie between the concentric balls of radii \(a\pm o(1)\). The [bounded-band convex comparison theorem](hausdorff-near-ball.md) excludes this subsequence. Otherwise pass to \(k_j\to\infty\) and a Hausdorff limit of the bounded convex inner closures, including possible lower-dimensional limits. Uniform convergence of support functions and (1) eventually give \(h_{D_j}(m)>\gamma\) for every unit \(m\), hence inclusion of \(\overline B_\gamma\) in the inner domain. A fixed directional deficit likewise contradicts uniform convergence. The remaining near-sphere candidates can contain a substantial central ball and have essentially full equatorial reach; (1) alone does not exclude them.

## A positive Neumann trace distance uniform over all wavenumbers

Under the mirror and convexity assumptions above, fix \(0<\gamma<a/\sqrt2\). There exist \(\epsilon>0\) and \(b>0\), both independent of \(k\), with the following property. If \(d_H(\overline O,\overline B_a)<\epsilon\) and \(D\Subset O\) misses a point of \(\overline B_\gamma\), then
\[
   \inf_{v\in E_{O\setminus\overline D}(k^2)}
   \|\partial_\nu u_O(\cdot;d)-\partial_\nu v\|_{L^2(\partial O)}
      \ \ge b \qquad\text{for all }k>0 .
\]
The norm uses physical surface area and includes every complex Dirichlet eigenfunction and its arbitrary scalar multiples. In the axially symmetric case at least one of the four real even/odd standing-wave trace residuals is at least \(b/2\), by orthogonality. The same uniform distance holds without symmetry for an inner convex body missing a point of any prescribed compact subset of the interior of the one-sided core \(T\) below.

For example, take \(\gamma=0.70a\). Any strictly nested convex mirror body whose polar support is at most \(0.69a\) misses \(0.70a\,d\). The result allows its equatorial radius to approach that of the outer wall. Neither body needs to be a surface of revolution for the complex trace estimate.

**From a small Neumann residual to a small Dirichlet value.** For \(k\ge1\), consider any smooth convex \(D\Subset O\) with \(B_{a/2}\subset O\subset B_{3a/2}\). All constants in the following estimates can depend on \(a\), and are uniform in the two walls and their clearance. Write \(\Gamma=\partial O\), \(g=\partial_\nu u_O\), \(r=g-\partial_\nu v\), and \(A=\|r\|_{L^2(\Gamma)}\) for any shell mode \(v\). Glue \(e=u_D-v\) in the shell to \(e=u_D-u_O\) outside. This is continuous through \(\Gamma\), zero on \(\partial D\), and outgoing. It solves the exterior Dirichlet equation in \(\mathbb R^3\setminus\overline D\) with a surface source on \(\Gamma\) of density \(r\) up to sign. On \(\Gamma\) it equals the physical inner total field.

For any \(H^1\) function \(z\) on a fixed ball containing the annulus \(a/3<|x|<2a\), one has the uniform multiplicative trace bound
\[
       \|z\|_{L^2(\Gamma)}^2\le C_a\|z\|_{L^2}
                              \big(\|z\|_{L^2}+\|\nabla z\|_{L^2}\big).
\]
Indeed \(dS_\Gamma/dS_\xi\) in radial coordinates is uniformly bounded by convexity and the two-ball squeeze. On each radial interval the supremum of \(|z|^2\) is bounded by its average plus the integral of \(2|z\,\partial_r z|\). Integrate in angle and use Cauchy–Schwarz. Apply this first to smooth functions and then by \(H^1\) density to zero extensions across the inner obstacle. [Radial interval estimate in Lean](../InverseScattering/RadialIntervalTrace.lean)

For a compactly supported \(L^2\) volume test \(f\) in a fixed larger ball, let \(w\) be the incoming Dirichlet resolvent of \(D\) applied to \(f\). Conjugation reduces it to the outgoing resolvent. The star-shaped volume estimate gives \(\|w\|_{L^2}\le Ck^{-1}\|f\|_2\) and \(\|\nabla w\|_{L^2}\le C\|f\|_2\) on that ball, also for varying star centers. Consequently \(\|w\|_{L^2(\Gamma)}\le Ck^{-1/2}\|f\|_2\). Green's identity for the outgoing \(e\) and the conjugate of the incoming test \(w\) cancels the term at infinity, and both fields have zero inner Dirichlet trace. It gives \(\left|\int e\bar f\right|=\left|\int_\Gamma r\bar w\right|\). By \(L^2\) duality,
\[
                          \|e\|_{L^2}\le Ck^{-1/2} A
\]
on the fixed ball. [Uniform volume resolvent estimate](convex-transverse-limit.md#the-inner-outgoing-field-in-the-separated-box)

Choose a fixed real cutoff \(\chi\) supported in that ball and equal to one on the whole radial annulus. Test the weak surface-source equation by \(\chi^2\bar e\) (equivalently use \(\chi^2 e\) as a sesquilinear test). With \(X=\|\chi e\|_2\), \(Y=\|\nabla(\chi e)\|_2\), \(Z=\|e\|_{L^2(\Gamma)}\), its real part gives \(Y^2\le Ck A^2+A Z\), including the cutoff error \(\|e\nabla\chi\|_2^2\). The trace inequality first gives \(Z\le C(X+Y)\). Since \(X\le Ck^{-1/2}A\), Young's inequality absorbs the \(AY\) term and gives \(Y\le Ck^{1/2}A\). Using the multiplicative bound again gives \(Z^2\le C X(X+Y)\le C A^2\). Thus
\[
             \|u_D(\cdot;d)\|_{L^2(\Gamma)}
                        \le C\,\|g-\partial_\nu v\|_{L^2(\Gamma)}
                        \qquad (k\ge1)
\]
without a loss growing with frequency. With \(h=k^{-1/2}\), the scalar implication from the volume, gradient and multiplicative trace estimates gives \(Z\le2C^2 A\) when their constants are enlarged to a common \(C\ge1\). [Verified rescaling and trace bound](../InverseScattering/InterfaceSourceBound.lean)

**Closing the all-frequency estimate.** If no tolerance and positive lower bound existed together, choose outer bodies converging to the ball and shell modes with residual norm tending to zero. Missing a point of \(\overline B_\gamma\) implies a support deficit from the reference ball of at least \(a-\gamma>0\) by convex separation. On every bounded frequency subsequence the [compact-band physical Neumann distance](hausdorff-near-ball.md#uniform-distance-from-all-shell-mode-neumann-traces) is already positive. On a subsequence with \(k_j\to\infty\), the estimate just proved gives \(\|u_{D_j}\|_{L^2(\partial O_j)}\to0\). At any proposed missed reflected ray, the compactly supported unit-mass graph test above then has dephased total-field average tending to zero by Cauchy–Schwarz; the graph area dominates the coordinate area. Subtracting the incident wave makes the scattered-field average tend to \(-1\), while the nonstationary estimate forces it to tend to zero. Thus every reflected ray must still be intercepted, and the resulting inner limit contains \(\overline B_{a/\sqrt2}\). Its uniform support clearance over \(\overline B_\gamma\) contradicts the missing point for all large indices.

For the version without symmetry, a fixed compact subset of \(\operatorname{int}T\) has maximal Euclidean norm strictly smaller than \(a\). Its missing point again implies a positive support deficit on a bounded band; at unbounded frequency its positive clearance within \(T\) gives the same contradiction. These are existential all-frequency lower bounds. Neither their magnitude nor the corresponding Hausdorff tolerance is calculated here.

## Sharpness of the geometric core and the spheroidal formula

The function on the right of (1) is itself a support function. At signed latitude \(\eta\) in a meridian let \(m_\eta=\cos\eta\,e+\sin\eta\,d\), \(t_\eta=\partial_\eta m_\eta\), and \(H(\eta)=a\cos(\eta/2)\). Form the convex hull of the rotations of the points \(P_\eta=H m_\eta+H't_\eta\), for \(-\pi/2\le\eta\le\pi/2\). Their cylindrical radii \(H\cos\eta-H'\sin\eta\) are nonnegative, so for any test latitude the meridional point gives the largest dot product over its rotations. For two latitudes the support surplus is
\[
 H(\zeta)-P_\eta\cdot m_\zeta
    =\int_\eta^\zeta \sin(\zeta-t)(H''+H)(t)\,dt\ge0 .
\]
Here \(H''+H=3H/4>0\), and the oriented interval has length at most \(\pi\). Equality at \(\zeta=\eta\) proves the support formula, including the poles. For a spherical reflected ray with \(0<\theta\le\pi/4\), the point \(P_{-2\theta}=p-(a/2)\sin\theta\,v\) is on its backward half-line. For \(\pi/4\le\theta\le\pi/2\), the closest point of that half-line to zero has radius \(a\cos\theta\le a/\sqrt2\) and belongs to the core. Hence the core meets all the illuminated spherical half-lines in (2). This is sharp for the ray-intersection requirement; it makes no assertion that the core is a matching scatterer.

For a spheroid of revolution with equatorial semiaxis \(A\), polar semiaxis \(B\) and axial incidence, the same normals, reflected directions, and transverse chord normals work. The point with normal \(n\) is now
\[
       p=(A^2\cos\theta\,e-B^2\sin\theta\,d)/
                   \sqrt{A^2\cos^2\theta+B^2\sin^2\theta}.
\]
For every \(0\le\theta\le\pi/4\) a limiting inner support must therefore satisfy
\[
 h_K(m)\ge p\cdot m
   =\frac{A^2\cos\theta\cos(2\theta)+B^2\sin\theta\sin(2\theta)}
           {\sqrt{A^2\cos^2\theta+B^2\sin^2\theta}} .
\]
It must reach at least \(A\) transversely and \(B^2/\sqrt{A^2+B^2}\) along each axial half-direction with the common mirror. At any fixed positive support deficit the [compact-band spheroid comparison](convex-comparisons-near-spheroids.md) excludes bounded wavenumbers for sufficiently close convex outer shapes. The same compactness argument as for the ball then excludes matches at **all** positive wavenumbers. The half-line test itself applies also at oblique incidence on any smooth exposed illuminated patch; the displayed scalar formula uses axial incidence.

There is also a positive physical Neumann trace margin, uniform in \(k>0\), for a fixed positive deficit below the displayed spheroidal support bound, with mirror symmetry and axial incidence. To check this extension, the uniform graph trace and surface-source bounds above use only that the convex outer body contains and is contained in two fixed concentric balls of positive radii. The constants now depend on the two semiaxes. A sequence of residuals tending to zero at unbounded \(k\) would therefore force every limiting chord to hit the inner body, contrary to the deficit. For \(k\) in a compact positive band, apply the reciprocal Green identity with uniform surface test norm as in the ball proof. Small residual makes the measured far-field difference tend uniformly to zero. Compact Cauchy data on a fixed distant sphere and the flat-limit and nodal-wall classifications for the spheroid force the inner body to converge to the whole reference spheroid. This contradicts the deficit, since the point \(p\) in the displayed formula belongs to the reference wall.

If \(k\downarrow0\), a fixed containing ball has first Dirichlet eigenvalue bounded away from zero, so the shell trace space is \(\{0\}\) by zero extension. The obstacle \(O\) contains a fixed ball, and its static capacity in radius units is bounded below by that ball's radius. The uniform static far-field approximation in the [ball estimates](hausdorff-near-ball.md#positive-data-separation-for-an-inner-convex-body-with-a-fixed-deficit) applies to every smooth obstacle inside a fixed containing ball. Thus \(|A_O|\) is bounded below for all sufficiently small \(k\). The standard sound-soft single-layer representation gives \(4\pi |A_O(\omega)|=|\int_\Gamma e^{-ik\omega\cdot y}\,\partial_\nu u_O(y)\,dS_y|\). Cauchy–Schwarz and the uniform area bound for the convex graphs give a positive lower bound on \(\|\partial_\nu u_O\|_2\) in that range. Together the three frequency alternatives yield the claimed margin.

## The part forced by a single wave without symmetry

Drop both rotation and mirror symmetry, keeping convexity, strict nesting and a single direction \(d\). The proof through the upstream half of (1) still holds. Taking \(\theta\downarrow0\) gives \(h_K(e)=a\) for every unit \(e\perp d\). Since \(K\subset\overline B_a\), the unique maximizer \(ae\) on the ball must belong to \(K\). Convexity now gives the entire equatorial disk, so that \(h_K(m)\ge a|m-(m\cdot d)d|\) also on the downstream hemisphere.

In particular \(K\) contains the closed upstream half-ball of radius \(a/\sqrt2\). In upstream directions its support is \(a/\sqrt2\); in downstream directions its support is \((a/\sqrt2)|m-(m\cdot d)d|\), attained on its equatorial disk. Thus for every compact subset of the **open** upstream half-ball there is a Hausdorff tolerance for the convex outer obstacle such that any matching inner obstacle would have to contain that compact set at every \(k>0\). This follows by the bounded-band theorem and uniform support convergence as above: if a compact set lies in the interior of every possible limiting core, its positive support clearance persists along any putative counterexample sequence. For example the compact set can be a closed ball of any radius \(\gamma<a/(2\sqrt2)\) centered at \(-a d/(2\sqrt2)\). The tolerance for this example is uniform in \(d\), by rotation.

More precisely, let \(S\) be the rotational convex body with support \(H(\eta)=a\cos(\eta/2)\) constructed above, and let \(T=S\cap\{x\cdot d\le0\}\). The support of \(T\) is \(H\) at upstream latitudes and \(a\cos\eta\) at downstream latitudes. For \(-\pi/2\le\eta\le0\), the point \(P_\eta\) giving equality for \(S\) has
\[
 d\cdot P_\eta=a\sin(\eta/2)\,[1+\tfrac12\cos\eta]\le0.
\]
It still belongs to \(T\). Downstream support is attained at the equator since \(T\subset\overline B_a\cap\{x\cdot d\le0\}\) and contains the equatorial disk of radius \(a\). Therefore \(T\subset K\), giving the all-frequency result for any compact subset of \(\operatorname{int}T\). The reflected rays for \(0<\theta\le\pi/4\) already hit \(P_{-2\theta}\in T\). For \(\theta\ge\pi/4\) their closest points \(a\cos\theta\,m\) lie in the closed upstream half-ball. Thus \(T\) itself meets all the reflected half-lines. Any further increase of this forced set requires information beyond their interception.
