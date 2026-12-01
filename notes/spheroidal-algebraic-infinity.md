# An algebraic infinity test for spheroidal scattering

Fix an oblate or prolate sound-soft spheroid with focal parameter \(c>0\), axis \(e_z\), and wavenumber \(k>0\). Suppose a smooth compact rotationally invariant comparison wall has a real algebraic meridian in \((v,z)=(\rho^2,z)\). Use the compact normalization of the irreducible meridian component reached from a real nodal patch in a hypothetical match, after adjoining the focal square roots and retaining the component through the physical sheet. Denote the resulting meromorphic coordinates by \(\xi,\eta\), so
\[
 v=c^2(\xi^2-\sigma)(1-\eta^2),\qquad z=c\xi\eta,
 \qquad v+z^2=c^2(\xi^2+\sigma\eta^2-\sigma),
\]
where \(\sigma=1\) for prolate and \(\sigma=-1\) for oblate. If this normalized curve has a point where \(\xi\) has a pole and \(\eta\) has smaller pole order or is bounded, the two far fields differ for every incident plane-wave direction. This applies to polynomial height graphs and distinct coaxial nonspherical spheroids, including arbitrary shifts of their centers along the axis.

## The outgoing branch after subtracting the companion

For a general incident direction \(d\), average both physical fields over rotations about the common axis. Equality of their far fields persists, and the two scattered corrections still radiate. Work in rigid coordinates centered at the reference spheroid with the common translation phases normalized. The averaged incidence is \(I_d=e^{ikd_z z}J_0(k|d_\perp|\rho)\). Its physical Cauchy coefficients retain the superexponential bound and are nonzero at arbitrarily large indices. The incoming leading coefficient in mode \(n\) is a nonzero constant times \(S_n(-d_z)\), and point evaluation has infinitely many nonzero modal coefficients. Hence the entire companion below is nonzero, because \(F_n(b)\ne0\) for all sufficiently large \(n\). [Coefficient bounds for every incident direction](spheroid-polynomial-incidence.md#azimuthal-averaging-and-the-actual-prolate-or-oblate-coefficients) · [Rigid coordinates and averaging](oblate-polynomial-wall.md#corollary-for-every-incident-direction-including-shifted-centers)

On a putative match choose a real nodal meridian patch accessible from the common exterior. For smooth compact coaxial walls, take a height extremum in a nonzero open half-space, using the maximum if it is positive and the minimum otherwise. In the local graph over its horizontal tangent plane, move slightly off the axis and follow the outward vertical ray. The local collar joins the part of the ray beyond the global extremal height, and the ray stays off the disk plane and axis. Rellich, unique continuation and continuity give the nodal trace there. [Physical continued fields and focal sets](spheroidal-focal-obstruction.md) · [Oblate extremal-patch argument](oblate-polynomial-wall.md#the-physical-zero-and-two-independent-square-roots)

Write \(\alpha=1\) or \(i\), respectively. For each mode the single-valued regular radial solution \(F_n\), normalized by \(F_n(\alpha)=1\), has \(F_n(-\alpha)^2=1\) by parity. If \(u_n\) is the physical radial coefficient, then
\[
 W_n=(\xi^2-\sigma)(F_nu_n'-F_n'u_n)
\]
is constant along continuation. The residues of \((u_n/F_n)'\) at the radial singularities \(+\alpha,-\alpha\) are \(W_n/(2\alpha)\) and \(-W_n/(2\alpha)\). Thus any two radial continuations to the same ordinary point differ by a scalar multiple of \(W_n F_n\), with the same scalar across all modes. The scalar is determined by the two winding numbers. Zeros of \(F_n\) away from the radial singularities do not affect this monodromy, since the original ordinary differential equation is regular there. [Prolate monodromy](prolate-polynomial-wall.md#the-physical-prolate-continuation-and-its-logarithmic-companion) · [Oblate monodromy](oblate-polynomial-wall.md#monodromy-forces-the-entire-field-to-vanish-on-the-polynomial-wall)

A pole of \(\xi\) makes it nonconstant, so the compact normalization also has a point where \(\xi=\alpha\). Removing finitely many points where coordinates have poles or \(\xi=\pm\alpha\) leaves a path-connected surface. A joining path and a fixed small loop about the point \(\xi=\alpha\) stay at finite angular values and avoid the radial singularities. The physical series converges normally there by the superexponential Cauchy coefficients and the compact-path subexponential-in-\(n\log n\) ordinary differential equation bounds. Even if \(\eta\) is infinite at the center of this loop, it is finite and bounded on the fixed loop and its neighborhoods. Subtracting the two continued zero germs gives a nonzero scalar multiple of the entire companion \(G=\sum_n W_n F_n S_n\) on the normalized curve. Consequently \(G(v,z)=0\) on its entire finite-coordinate locus by the identity theorem. As any radial continuation difference of the total field is a scalar times \(G\), the outgoing continuation of the physical branch is zero along the curve wherever that branch can be identified.

## A Green bound on large complex radial coordinates

Let \(y\) run over the real reference spheroid wall. The outgoing scattered field is a single layer with its actual fixed-frequency rotationally invariant physical density, whose sign is immaterial for bounds. Evaluate it at \(X=(\rho,0,z)\) using either square root \(\rho\) of \(v\). The source squared distance is bilinear and satisfies
\[
 q_y=v+z^2-2(\rho y_1+z y_3)+|y|^2
     =c^2\xi^2+O\bigl(1+|\eta|^2+|\xi|(1+|\eta|)\bigr).
\]
The error is uniform in \(y\), since the wall is bounded and \(|\rho|+|z|\le C|\xi|(1+|\eta|)\) for large \(|\xi|\). Choose \(\epsilon>0\) small and \(M\) large, depending only on the reference geometry, so \(|q_y/(c^2\xi^2)-1|<1/2\) throughout
\[
                  |\xi|>M,\qquad |\eta|<\epsilon|\xi|.
\]
Define \(r_y=c\xi\sqrt{q_y/(c^2\xi^2)}\) using the square root near one. This is the physical outgoing determination on the large real chart. It remains single-valued in \(\xi\) even if \(\xi\) circles infinity, because \(c\xi\) is the explicit factor and the other root has the fixed disk near one as its domain. Reversing the sign of \(\rho\) has no effect on the layer integral by rotating the source wall through \(\pi\), which preserves the density and changes the sign of \(y_1\). At \(\rho=0\), locally expanding the holomorphic integral in the signed transverse coordinate leaves only even powers. Thus the layer descends across these points as a holomorphic function of \((\xi,\eta)\). The displayed region is connected: shrink \(\eta\) to zero along its disk fiber and connect the resulting \(\xi\) coordinates outside the circle. On that region the layer gives the canonical outgoing branch, by agreement on the large physical real chart and holomorphic continuation.

Uniformly on this region, \(|r_y|\ge c|\xi|/\sqrt2\) and \(|r_y-c\xi|\le C(1+|\eta|)\). The second estimate follows by dividing the displayed error by \(|\xi|\) and using \(|\eta|<\epsilon|\xi|\). Since the layer density is integrable on the real wall, its scattered field \(U^s\) obeys
\[
 |U^s|\le C|\xi|^{-1}\exp\bigl(-kc\operatorname{Im}\xi+C(1+|\eta|)\bigr).
\]
For the axial incidence \(e^{ikz}\), the ratio satisfies
\[
 \frac{|U^s|}{|e^{ikz}|}
 \le C|\xi|^{-1}\exp\bigl(k\operatorname{Im}(z-c\xi)+C(1+|\eta|)\bigr).       \tag{1}
\]
For each point of the normalized curve in the indicated region, continue the physical modal solution along a radial path within the region from a large real coordinate and then vary the angular coordinate. This produces the canonical Green branch. The continuation along the curve may have followed a different radial path. Their difference is a scalar multiple of \(G\), and hence is zero here. This comparison identifies the vanishing total trace with the averaged incident field plus the canonical outgoing layer.

## Dominance along a pole

At a pole as in the criterion we have \(|\eta|/|\xi|\to0\), so the preceding region contains a punctured neighborhood on the curve. If \(\eta\) is bounded and \(z-c\xi\) is bounded, (1) tends to zero directly. If \(\eta\) is bounded but \(z-c\xi\) has a pole, choose a ray of the local uniformizer on which the leading Laurent term of \(z-c\xi\) has strictly negative imaginary part. The ratio again tends to zero. Finally, if \(\eta\) has smaller positive pole order than \(\xi\), then \(z-c\xi=c\xi(\eta-1)\) has pole order equal to the sum of those of \(\xi,\eta\). Choose the ray with strictly negative imaginary leading term. Its negative contribution to the exponent dominates \(C(1+|\eta|)\). This also makes the ratio tend to zero, contradicting the vanishing incident-plus-scattered total field on the curve.

For nonaxial incidence let \(h=|d_\perp|>0\), and adjoin a local square root \(\rho\) of \(v\) if necessary. This is at most a double local covering, and orders of the lifted meromorphic functions can all be taken in its uniformizer. Set \(D_\pm=d_z z\pm h\rho-c\xi\).

- If \(\xi,\eta\) have orders \(p>q>0\), then \(z=c\xi\eta\) has order \(p+q\) and \(\rho/z\to\pm i\) by the formula for \(v\). Thus both \(D_\pm\) have order \(p+q\), with nonzero leading coefficients proportional to \(d_z\pm ih\). This order is strictly larger than \(q\).
- If \(\eta\) is bounded with limit \(\eta_0\), then \(z/\xi\to c\eta_0\) and \(\rho/\xi\) tends to one determination of \(c\sqrt{1-\eta_0^2}\), which may be zero. Both order-\(p\) coefficients of \(D_\pm\) cannot vanish. Their simultaneous vanishing requires \(\eta_0^2=1\) and \(d_z\eta_0=1\), inconsistent with \(|d_z|<1\). At least one \(D_\pm\) therefore has order \(p\).

Choose a ray on which the leading term of such a \(D_\pm\) has strictly negative imaginary part. If \(\rho\) has a pole, also avoid the finitely many rays where its leading term is real. On the resulting fixed nonreal sector, the two Hankel expansions for \(J_0(kh\rho)\) have a unique dominant exponential. In modulus they give
\[
 |J_0(kh\rho)|\ge C^{-1}|\rho|^{-1/2} e^{kh|\operatorname{Im}\rho|}
\]
for sufficiently large \(|\rho|\) along the ray. One can replace \(\rho\) by \(-\rho\) to stay away from the negative-real branch cut in these expansions, since \(J_0\) is even. The layer-to-incidence ratio is therefore at most
\[
 C|\xi|^{-1}|\rho|^{1/2}
 \exp\bigl(k\operatorname{Im}D_\pm+C(1+|\eta|)\bigr).
\]
Either sign only weakens the bound, by \(-h|\operatorname{Im}\rho|\le\pm h\operatorname{Im}\rho\). The negative exponential dominates the prefactor because the selected phase pole order exceeds the pole order of the error \(C(1+|\eta|)\). [Hankel decomposition of \(J_0\)](https://dlmf.nist.gov/10.4.E4) · [Large complex argument asymptotics](https://dlmf.nist.gov/10.17.i)

If \(\rho\) is bounded, \(J_0(kh\rho)\) is holomorphic at the pole in the local uniformizer and has at worst a finite-order zero. The extremal wall patch contains varying \(\rho\), so \(v\) is nonconstant on the selected curve and \(\rho\) cannot be constant near the pole. Isolated Bessel zeros then give at most a fixed inverse power of the uniformizer in the same ratio. The term \(\pm h\rho\) is bounded, so the negative exponential still dominates. Thus the outgoing correction cannot cancel the averaged incident field for any direction. The axial direction \(d=-e_z\) also follows by reversing the axial coordinate in the argument for \(e^{ikz}\).

## Polynomial height graphs and shifted coaxial spheroids

Consider a compact smooth comparison wall obtained by rotating a bounded arc of \(\rho^2=P(z)\), where \(P\) is a real polynomial positive between two real zeros and the arc closes regularly at both poles. If \(\deg(P+z^2)=N\ge2\) and the wall differs from the reference boundary, the two bodies have different far fields for every common incident direction. To see this, first suppose that \(\xi\) is nonconstant on the normalized meridian. At a pole of \(\xi\), \(z=c\xi\eta\) must also have a pole. Indeed if \(z\) were bounded, then \(\eta=z/(c\xi)\) would tend to zero, contradicting the meromorphic identity \(P(z)+z^2=c^2(\xi^2+\sigma\eta^2-\sigma)\). If both \(\xi,\eta\) have poles of positive orders \(p,q\), the left side has pole order \(N(p+q)\), greater than the right side's upper bound \(2\max(p,q)\). Thus \(\eta\) is bounded, and the infinity test applies. The pole-order inequality for the actual polynomial evaluation over a valued function field is [verified in Lean](../InverseScattering/AlgebraicMeridianPole.lean).

If \(\xi\) is constant on the physical branch, its real meridian patch is confocal and agrees with its quadratic height graph on an interval. Polynomial identity makes the whole comparison wall that confocal level. Two distinct confocal levels also differ for every \(d\). At a match the radial modes of the averaged total field would vanish at both levels. For each sufficiently large angular eigenvalue, multiplying the radial equation by the conjugate mode and integrating between the levels forces the mode to vanish, since \(\lambda_n-k^2c^2\xi^2>0\) and \(p(\xi)>0\) there. This contradicts the arbitrarily high nonzero incoming coefficients. For \(\deg P=2\) with quadratic coefficient \(-1\), the bounded wall is a sphere, covered for every incidence direction by the separate [reference-ball theorem](ball-nodal-rigidity.md). Polynomials of degree at most one have too few zeros for a bounded arc with two distinct regular poles. In particular the infinity test covers every degree \(>2\). For example, \(P(z)=(1-z^2)(1+\delta z^4)\) on \([-1,1]\) has simple endpoint zeros giving regular tips. Its wall is a small smooth perturbation of the unit sphere as \(\delta\to0\), so it has strictly positive principal curvatures for small \(\delta>0\).

A nonspherical comparison spheroid with equatorial semiaxis \(a\), polar semiaxis \(b'\ne a\), and center \(z_0e_z\) has
\[
 v=a^2\bigl(1-(z-z_0)^2/b'^2\bigr).
\]
At every pole of \(z\), \(v+z^2\) has exactly twice the pole order of \(z\), by the nonzero leading coefficient \(1-a^2/b'^2\). If \(\xi\) is nonconstant, it has a pole on the compact normalization. At such a pole \(z\) must have a pole: otherwise \(v+z^2\) stays finite, forcing \(\eta\) to have a pole of the same order to cancel \(\xi^2\), which would make \(z=c\xi\eta\) diverge. If both \(\xi,\eta\) have poles of positive orders \(p,q\), the right side of the identity for \(v+z^2\) has pole order at most \(2\max(p,q)\), while the comparison relation makes the order exactly \(2(p+q)\). This is impossible. Thus \(\eta\) is bounded and the infinity test applies.

If \(\xi\) is constant on the physical branch, the real meridian patch is part of a confocal wall. Both walls are ellipsoidal quadrics, so agreement on an open meridian patch makes the full comparison spheroid a member of the same confocal family. The same radial sign test applies. This proves the coaxial nonspherical conclusion for every incidence direction. For axial incidence it is an independent proof of the existing focal-set comparison, which also treats distinct parallel axes and spheres. [Confocal exclusion](confocal-spheroids.md) · [Spheroid and ball focal-set comparison](spheroidal-focal-obstruction.md#identifying-a-spheroid-among-all-axially-illuminated-spheroids)

The separate [reference-ball theorem](ball-nodal-rigidity.md) covers the spherical endpoint for every direction and arbitrary relative placement.
