# Specular rigidity for a fixed convex inner wall near a spherical outer limit

Let \(D\) be a fixed bounded smooth convex sound-soft obstacle in \(\mathbb R^3\), let \(d\) be the fixed unit incident direction, and let \(O_j\) be smooth convex obstacles with \(\overline D\subset O_j\) and \(\overline O_j\to\overline B_a\) in Hausdorff distance. Suppose their full complex far fields match at \(k_j\to\infty\). Then
\[
                 \overline B_a\cap\{d\cdot x\le0\}\ \subseteq\ \overline D .
\]
If \(D\) is invariant under reflection in \(d^\perp\), it follows that \(\overline D=\overline B_a\). Thus a fixed distinct smooth convex mirror inner obstacle cannot admit an unbounded matching sequence with convex outer walls converging to this sphere. The inner principal curvatures may vanish, and the outer geometry is controlled only through convexity and Hausdorff convergence. The proof uses the fixed inner operator at transverse reflection and makes no estimate through glancing.

## A transverse hit has to reflect the incident direction

For an illuminated reference sphere point \(p=an\), put \(c=-d\cdot n>0\) and \(v=d+2cn\). Suppose \(p\notin\overline D\), and the backward segment from \(p\) in direction \(-v\) first hits \(\partial D\) transversely at \(y\). Then the outward normal \(\nu(y)\) satisfies
\[
                    v=d-2(d\cdot\nu(y))\nu(y),
                    \qquad \nu(y)=n.                                      \tag{1}
\]
This strengthens the ray-intersection requirement here because \(D\) is fixed and the hit is non-glancing.

To see this, assume the reflected incoming covector
\[
                    b=v-2(v\cdot\nu(y))\nu(y)
\]
is different from \(d\). Trace the bicharacteristic from \((p,v)\) backward. It meets \(y\) transversely, then follows the incoming half-line with direction \(b\) back out to a distant sphere. Convexity precludes another encounter: this part of the reversed ray moves outward in the supporting half-space of \(y\). The two segments have spatial covectors \(v\) and \(b\), both different from \(d\). The same holds on a small phase-space tube by the fixed positive angle at this one impact.

Let \(w_h\) be the physical scattered field, \(h=k^{-1}\). Subtract the smooth lifting \(-\eta(x)e^{id\cdot x/h}\), where \(\eta\) is compactly supported, equals one near \(\partial D\), and vanishes near \(p\). The outgoing difference has homogeneous Dirichlet data on the fixed inner wall. Its forcing is supported away from the wall and has semiclassical spatial momentum only \(d\). It is therefore negligible to all orders microlocally on the entire chosen tube. The outgoing condition supplies absence of incoming wavefront at the distant sphere. It can also be checked from the free outgoing potential there, using a compact volume source with polynomial norm and the phase gradients \((x-z)/|x-z|\) from bounded source positions \(z\). The local polynomial bounds needed for stationary microlocal propagation follow from the star-shaped volume resolvent after a Dirichlet lifting, as in the [separated volume-source construction](convex-transverse-limit.md#the-inner-outgoing-field-in-the-separated-box). Standard transverse Dirichlet reflection and interior propagation show that \(w_h\) is \(O(h^\infty)\) microlocally near \((p,v)\). No result at zero normal covector is invoked. For instance one may use classical inhomogeneous propagation and the stationary lacunary lift, local along the two transverse branches. [Fixed-operator stationary lift](fixed-inner-shell-volume.md#up-to-wall-error-estimate-for-the-fixed-operator) · [Lafontaine, Appendix A.3–A.4](https://arxiv.org/pdf/1709.03836) · [Melrose–Sjöstrand, boundary propagation](https://doi.org/10.1002/cpa.3160350202)

There is a strict \(n\)-support gap at \(p\), because \(\overline D\subseteq\overline B_a\) and \(p\) is the unique sphere support point in that direction. Thus in a fixed box at \(p\) the physical inner field has the compact upward angular representation from a volume source below a separating plane. Its angular cutoff can now be taken to vanish near the tangential projection of \(v\), because that semiclassical wavefront is absent. More explicitly, the free potential first bounds all wavefront in a compact upward cone by its separated source geometry. The neighborhood just proved empty removes the only upward unit covector with tangential component \(d_T\). A horizontal angular cutoff equal to one near the remaining compact angular support therefore changes the field by \(O(h^\infty)\) in the box. Local semiclassical regularity and rescaled Sobolev embedding give this in pointwise norm as well. The exact upward flat evolution for the filtered field and the uniform plane \(L^2\) bound are unchanged.

On the moving outer upper graph, the angular partition and single convex integration by parts in the [near-sphere chord test](near-sphere-reflected-chords.md#a-local-test-at-an-illuminated-support-point) now show that the dephased cap average tends to zero. That calculation only requires a compact angular cutoff separated from \(d_T\), regardless of whether the separation comes from the source positions or from cancellation proved by propagation. At a match the outer Dirichlet condition makes the same average \(-1\). This contradiction proves \(b=d\) and hence the first equation in (1). Since \(v-d=2cn\ne0\), and the true impact has positive outward \(v\cdot\nu(y)\), the reflecting normal is \(n\), proving the second equation.

## The support differential equation

Write \(H=\{n\in S^2:d\cdot n<0\}\), with \(c(n)=-d\cdot n\). Let \(U\subset H\) be the open set of sphere normals at which \(p=an\) lies outside \(\overline D\) and the first backward hit is transverse. The first-hit parameter \(s(n)>0\) varies smoothly locally on \(U\), by the implicit function theorem for the fixed smooth wall and the nonzero normal ray velocity. Convexity and transversality ensure that the nearby intersection remains the first hit. Equation (1) shows that
\[
 y(n)=an-s(n)v(n),\qquad h_D(n)=n\cdot y(n)=a-s(n)c(n).
\]
Here \(y(n)\) is a supporting point of \(D\). Even if the support face is not a priori unique, this smooth choice implies smoothness of \(h_D\) on \(U\) and
\(\nabla_{S^2}h_D=y-(n\cdot y)n\), because \(n\cdot dy=0\). With \(g=a-h_D\) this gives
\[
       y-(n\cdot y)n=-s d_T,\qquad
       \nabla_{S^2}g=(g/c)d_T,\qquad
       \nabla_{S^2}c=-d_T,\qquad
       \nabla_{S^2}(cg)=0.                                                  \tag{2}
\]
The calculation uses only the transverse first hit and its common normal. [Support-product derivative in Lean](../InverseScattering/SpecularSupportInvariant.lean)

On any nonempty connected component \(U_0\) of \(U\), (2) gives \(cg=C>0\). If \(n_i\in U_0\) converges to \(n_*\in H\), then by continuity \(g(n_*)=C/c(n_*)>0\) and the first-hit locations satisfy
\[
 y(n_i)\ \longrightarrow\
 y_* =an_*-\frac{g(n_*)}{c(n_*)}v(n_*).
\]
The point \(y_*\) is on \(\partial D\), with normal \(n_*\). Before it the backward ray lies strictly outside the supporting plane of \(D\), and it crosses the wall transversely there, since \(n_*\cdot v(n_*)=c(n_*)>0\). Thus \(n_*\in U\), and a small connected neighborhood of \(n_*\) in \(U\) meets \(U_0\). This puts \(n_*\) in \(U_0\). The component is both open and closed in the connected hemisphere \(H\), so it would have to equal \(H\). This is impossible since \(g\) is bounded and \(c\) tends to zero toward the equator. Hence \(U=\varnothing\).

## A gap would create a transverse hit

The general near-sphere chord result at fixed inner \(D\), by taking the illuminated normals to a transverse normal, gives \(h_D(e)=a\) for every unit \(e\perp d\). Each \(ae\) is the unique sphere support point in its direction and belongs to \(\overline D\). Convexity gives the entire closed equatorial disk.

Consider the contact set \(C=\{n\in H:h_D(n)=a\}\). If it is nonempty and proper, its relative boundary in \(H\) contains a point \(n_0\) with \(p_0=an_0\in\partial D\) and outward inner normal \(n_0\). The backward ray at \(p_0\) initially enters the interior of \(D\), since \(v(n_0)\cdot n_0>0\). A short interior ray point remains interior for all nearby \(n\). On the gap side \(p\notin\overline D\), so each nearby such ray actually enters the interior and its first hit is transverse. A tangent supporting plane at the first hit could not contain a later interior ray point. This produces a point in \(U\), a contradiction.

If \(C\) is empty, the axial ray from \(p=-ad\) in direction \(+d\) intersects the interior of \(D\). Indeed choose an interior point \(x_0\) and, for sufficiently small \(t>0\), take the convex combination \(t x_0+(1-t)e_0\), where \(e_0=-t (x_0)_T/(1-t)\) is in the equatorial disk. The combination is interior and lies on the axis. The axial backward ray therefore has a transverse first hit, again contradicting \(U=\varnothing\). The only remaining case is \(C=H\). By continuity all the closed upstream sphere belongs to \(\overline D\), and its convex hull is the claimed closed half-ball. Reflection of \(D\) across \(d^\perp\) gives the other half.

For moving inner walls under Hausdorff convergence alone, the decisive additional input would be uniform absence of the non-specular wavefront near a transverse reflection of the inner limit. The separated half-space angular calculation bypasses such an estimate when the backward ray misses all possible sources. A ray that reaches a moving wall requires a genuinely different boundary estimate. The proof above uses the ordinary fixed-boundary propagation theorem and therefore does not assert this stronger moving-inner conclusion.

## General smooth strictly convex outer references

The same fixed-inner argument applies if the spherical limit is replaced by a smooth strictly convex reference body \(R\), with a smooth inverse Gauss map \(p(n)\). Positive principal curvatures suffice. Its conclusion is
\[
         h_D(n)=h_R(n)\qquad(d\cdot n\le0).
\]
If \(D\) and \(R\) both have the equatorial mirror, this forces \(D=R\). Here and above equality of bodies means equality of the closed bodies, and thus of their open interiors.

The local chord test and the fixed-inner transverse reflection proof use only the smooth unique support point \(p(n)\), so the same proof gives \(\nu(y(n))=n\). Put \(g=h_R-h_D\). The normal component of \(p-y=s v\) gives \(g=sc\), and its tangent component gives \(\nabla_{S^2}g=s d_T\). The derivative of \(cg\) is zero just as before, and the positive-constant continuation argument still excludes every gap with a transverse first hit. Near an upstream contact the backward ray enters \(D\) from the common support point by transversality, so a boundary of the contact set still produces such a hit on its gap side.

For the case of no upstream contacts, the local chord requirement applied as \(n\to e\perp d\) gives \(h_D(e)=h_R(e)\). Indeed the ray length to the compact inner body stays bounded and the limiting ray direction is \(d\), which is orthogonal to \(e\). Hence \(D\) and \(R\) have the same closed projection to \(d^\perp\). The projection of \(p(-d)\) belongs to the interior of that common projection. Otherwise a transverse supporting direction at its projected boundary would also support \(R\) at \(p(-d)\), contrary to the unique smooth normal \(-d\) there. For a full-dimensional convex body, the projection of its interior is the interior of its projection. One direct argument is to project an interior point \(x_0\). For a prescribed interior projected point \(z\), continue the line from the projection of \(x_0\) through \(z\) just beyond \(z\) within the projection. Lift the farther point to the body and take the appropriate convex combination with \(x_0\). This gives an interior lift of \(z\). Applying this to the transverse projection of \(p(-d)\) yields a point of the axial backward ray in the interior of \(D\). The first hit must be transverse, a contradiction. The contact set must therefore fill the illuminated hemisphere.

For either a sphere or a spheroid with the common mirror, and with \(D\) fixed and distinct from the reference, the compact-band comparison results combine with this high-frequency exclusion. A sequence of matching convex outers converging to the reference would have either bounded frequencies along a subsequence or a subsequence tending to infinity. Both are impossible. Thus some Hausdorff tolerance around the reference excludes every positive frequency for this fixed \(D\), provided it is the strictly enclosed inner obstacle. The tolerance can depend on \(D\). [Sphere compact-band result](hausdorff-near-ball.md) · [Spheroid compact-band result](convex-comparisons-near-spheroids.md)
