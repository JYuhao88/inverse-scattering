# Shape derivatives of exterior nodal data

Fix the wavenumber \(k>0\) and one incident plane wave. Let \(D\) be a smooth bounded sound-soft obstacle with connected exterior \(E\), let \(\Gamma=\partial D\), let \(\nu\) point into \(E\), and let \(u\) be the total field. The following arguments concern real smooth normal-graph perturbations of \(D\). All observation points lie in the open exterior. A compact set of observation points in \(E\) remains outside \(D\) for sufficiently small graph perturbations.

## Evaluation kernels and real rank

Normalize the outgoing Dirichlet Green function by \((\Delta_y+k^2)G_D(y,x)=-\delta_x\). Write \(g=\partial_\nu u|_\Gamma\). The Eulerian shape derivative \(w[h]\) at fixed spatial coordinates is outgoing and has boundary data \(-h g\), where \(h\) is the real normal velocity. Green's formula gives
\[
   w[h](x)=-\int_\Gamma h(y)g(y)\,\partial_{\nu_y}G_D(y,x)\,dS_y .
   \tag{1}
\]
In the exterior convention used here the Green formula for an outgoing field with boundary data \(f\) has the positive sign \(\int_\Gamma f\,\partial_{\nu_y}G_D\). The boundary normal of the truncated exterior is \(-\nu\), and the two outgoing terms on the large sphere cancel in the limit. The same representation can be differentiated in \(x\) over compact exterior sets. The standard sound-soft domain derivative gives \(-h g\). Using pulled-back boundary potentials on separated compact sets also gives continuous first derivatives of the evaluated fields and their spatial derivatives in any finite-dimensional smooth graph family. [Kirsch, Theorem 2.1](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf#page=4) · [Potthast, boundary integral operators](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/POT94.pdf)

For a list of scalar complex observations of the field or its derivatives, let \(K(y)\) be the vector of the corresponding Green kernel products in (1), including the incident normal trace appropriate to each observation. The real image of the shape derivative is exactly
\[
   \operatorname{span}_{\mathbb R}\{K(y):y\in\Gamma\}\subset\mathbb C^N.
   \tag{2}
\]
The inclusion in the span follows by integration and finite-dimensional closedness. Conversely a sequence of real normalized bumps converging to a point mass shows each \(K(y)\) belongs to the closure of the image, which is already closed. For symmetry-invariant velocities replace \(K\) by its group average. Indeed invariant velocities give the same integral against the averaged kernel, and averaging the real bumps over the group proves the converse inclusion. For a single complex observation, real rank two is equivalent to having two noncollinear values of its averaged kernel. For example, a fixed complex line can contain a nonzero kernel everywhere and still give real rank one.

## Unconditional first-jet rank

For unrestricted real normal velocities and any \(x\in E\), the complex span of the image of the shape derivative of
\[
   J(u,x)=(u(x),\partial_{x_1}u(x),\partial_{x_2}u(x),\partial_{x_3}u(x))
   \tag{3}
\]
is \(\mathbb C^4\). To prove this, suppose a complex linear functional with coefficients \(a,b_1,b_2,b_3\) annihilates the image. By (1) and arbitrary real bumps, \(g\,\partial_\nu V=0\) on \(\Gamma\), where
\[
   V(y)=aG_D(y,x)+\sum_j b_j\partial_{x_j}G_D(y,x).
\]
The Neumann trace \(g\) cannot vanish identically on any open boundary patch. Otherwise extending by zero across the patch yields a Helmholtz solution vanishing on one side, and interior unique continuation propagates the zero through \(E\). At infinity the total field has modulus tending uniformly to \(1\). Thus \(\partial_\nu V=0\) on an open patch where \(g\ne0\). The Dirichlet trace of \(V\) there is zero as well. The same local extension and unique continuation, now in \(E\setminus\{x\}\), force \(V=0\) away from \(x\). The Green function and its first source derivatives are locally integrable in three dimensions, with leading bounds \(O(|y-x|^{-1})\) and \(O(|y-x|^{-2})\), respectively. Thus \(V=0\) as a distribution. The independent distributions \(\delta_x\) and \(\partial_{x_j}\delta_x\) occur as its Helmholtz source, forcing all coefficients to be zero.

This proves real rank at least four, since the complex span of a real vector space of real dimension \(r\) has complex dimension at most \(r\). The same argument with independent point and dipole sources gives complex span of the concatenated first jets at any finite list of distinct exterior points. This argument gives lower bounds on real rank and does not require a priori surjectivity over \(\mathbb R\). The dimension comparison is machine-checked for a real-linear map into \(\mathbb C^N\), with complex spanning as input. [Lean rank comparison](../InverseScattering/ShapeJetRank.lean)

One consequence is open dense absence of \(u=0,\nabla u=0\) on a fixed compact observation set \(K\) that stays in the exterior throughout a normal-graph chart. Fix any base shape in the chart. Cover the zeros of \(J\) in \(K\) by finitely many small spatial neighborhoods. In each choose four real linear projections of \(J\) and finitely many velocities whose derivatives surject onto \(\mathbb R^4\) at the base zero. Put all chosen velocities in a common finite-dimensional parameter space \(\mathbb R^m\). After shrinking the spatial neighborhoods and parameter range the projected maps are submersive there. The zero locus of each projection in that neighborhood has dimension \(m+3-4<m\), so its image in the perturbation parameter space has Lebesgue measure zero. This dimension assertion follows by applying local coordinates on the zero locus and the measure-zero property of locally Lipschitz images of lower-dimensional spaces. Compactness controls the complement, where the unperturbed jet is nonzero. Hence arbitrarily small graph perturbations remove all such zeros in \(K\). Openness follows from a positive minimum of \(\|J\|\) on \(K\).

A countable compact exhaustion gives residual absence of these fully singular zeros on the whole open exterior in a Baire smooth normal-graph chart. One can transport a fixed exhaustion by the tubular diffeomorphisms of the chart. At any one shape, a given transported compact set remains in a slightly larger fixed spatial compact set contained in the exteriors of all sufficiently nearby shapes. Apply the preceding density argument to the larger set and use continuity for openness on the transported compact set. This yields a countable intersection of open dense conditions, each limited to one compact set.

This result excludes simultaneous vanishing of the complex field and its entire gradient. A regular real nodal hypersurface may still be shared by both real components when \(u=0\) and the real rank of \((\operatorname{Re}u,\operatorname{Im}u)\)'s spatial differential is one. This rank-one possibility is the one that matters for an enclosing matching boundary. Nonanalyticity of the inner boundary does not enter the Green argument. Exterior analyticity gives an obstruction on the **outer** boundary of a putative pair, since that boundary is strictly inside the exterior of the inner obstacle. [Analyticity of a matching outer boundary](analytic-boundary.md)

## Axisymmetric mirror geometry and the equatorial test

Take the incident axis to be \(z\), let \(S(\rho,z)=(\rho,-z)\), and suppose the obstacle and admissible velocities are invariant under axial rotations and \(S\). Write \(u_+=(u+u\circ S)/2\), \(u_-=(u-u\circ S)/(2i)\), and \(g_\pm=\partial_\nu u_\pm|_\Gamma\). Each parity field is nonzero by its incident part at infinity. Let \(G_{\pm,x}\) be the rotation average of
\[
  \tfrac12\big(G_D(y,x)\pm G_D(y,Sx)\big)
\]
in the source variable. At a point \(x=(r,0,0)\) on the equator, the relevant observations are
\[
  F(D,r)=\big(u_+(x),\partial_z u_-(x)\big).
  \tag{4}
\]
Their kernel products in (2) are
\[
  K_+(y;x)=g_+(y)\partial_{\nu_y}G_{+,x}(y),\qquad
  K_-(y;x)=g_-(y)\partial_{\nu_y}\partial_{x_z}G_{-,x}(y).
  \tag{5}
\]
The source derivative for the odd kernel is taken before setting \(x_z=0\). Each product is invariant under both symmetry operations.

Each separate observation in (4) has real derivative rank at least one at every exterior \(r>0\). Its Green source is the equatorial ring mass or the vertical dipole of that ring, respectively. These distributions are nonzero. A zero set of the Neumann trace of either Green kernel cannot contain an open boundary patch, by the Cauchy uniqueness argument above. In using unique continuation, the exterior minus one or finitely many embedded circles or points is connected, since paths in an open subset of \(\mathbb R^3\) can be perturbed to avoid a finite union of submanifolds of codimension at least two. Rotational averages of the Green function and its first source derivatives are locally integrable, by integration of the three-dimensional local bounds over the compact rotation group. Thus vanishing off the source supports would imply vanishing as distributions. The analogous nonvanishing-on-patches property holds for \(g_\pm\), so neither product in (5) is identically zero.

The same source argument gives complex span of the first meridional jet of either parity on the open stratum \(\rho>0,\ z>0\). The ring and its radial and vertical dipoles on the upper orbit are independent distributions, as can be checked by test functions prescribing their value and first derivatives at the quotient point. The reflected sources have disjoint support and preserve this independence. Applying the compact argument with real rank at least three in a two-dimensional meridian gives generic absence of fully singular zeros of each parity there. On an equatorial interval, the rank-at-least-one evaluation result also makes the complex zeros of either entry of (4) simple with respect to \(r\), on an open dense set of shapes. For this last result, use one real scalar projection of the entry at each baseline zero and choose a shape direction where that projection has nonzero derivative. The projections are submersive locally on parameter times interval. Sard's theorem applied to the projection of their zero loci onto the perturbation parameters gives nonzero \(r\) derivative of the selected projection at its zeros for almost every parameter. A zero of the complex entry is also a zero of the selected real projection. A finite cover, compactness and the same derivative continuity give the open dense assertion.

If a strictly enclosing smooth rotation- and mirror-invariant outer obstacle has the same far field, then at its first equatorial exit on a ray from an interior point on the ray one necessarily has \(F(D,r)=0\). By Rellich equality, the inner field vanishes there. The odd field vanishes on the equator automatically, while the outer boundary has reflection-invariant normal there. Hence the vertical direction is tangent and the odd vertical derivative vanishes too. See [equatorial tests and parity](equatorial-tests.md).

It follows that the following **local conditional exclusion** is sufficient. Let \(I\subset(0,\infty)\) be a compact interval on the equatorial exterior of a base shape. At every zero of (4) with \(r\in I\), suppose the image of its invariant shape derivative has real dimension at least two. Then in some neighborhood of the base shape, an open dense set of shapes has no zero of (4) in \(I\). Apply the same finite-parameter argument, now projecting the pair onto two real coordinates and using \(m+1-2<m\). The parameter domain for the argument can be chosen open and containing \(I\), so interval endpoints cause no problem. The condition also suffices if the derivative of the joint parameter-and-radius map has rank at least two at each zero, since the projected map is still a submersion. Continuity, compactness and finite witnesses allow the argument to be repeated around every shape in a sufficiently small neighborhood of the base shape.

An explicit sufficient rank witness at a given exterior radius is an equatorial boundary point \(y_0\) with \(K_+(y_0;x)\ne0\). Odd symmetry gives \(K_-(y_0;x)=0\). The nontriviality of \(K_-\) gives some \(y_1\) with \(K_-(y_1;x)\ne0\), so the pair of complex kernel values at \(y_0,y_1\) is independent over \(\mathbb R\). This witness can alternatively be sought by checking the real span of arbitrary boundary samples in (5). The algebraic two-response criterion and the distinct-phase test for a single complex observation are machine-checked, given kernel membership in the real response range. [Lean kernel rank tests](../InverseScattering/ShapeJetRank.lean)

The compact interval can cover every possible matching exit radius under an additional local collar condition. Suppose the base shape has an outermost crossing of the equatorial ray at \(a>0\), and \(\partial_\rho u_+(a,0)\ne0\) there. Smoothness, the radial boundary normal at this crossing, and the implicit function theorem give a smooth nearby crossing under small invariant graph deformations. Continuity of the first spatial derivative on pulled-back collars and the Dirichlet identity exclude further zeros of \(u_+\) on a short exterior ray interval adjoining the perturbed crossing. A fixed real projection of \(u_+\) with nonzero radial derivative at the base crossing suffices. The uniform far-zone estimate in a small shape neighborhood excludes zeros at large radii, by the fixed-enclosing-surface outgoing layer formula and continuity of its Cauchy data. The remaining possible exit radii lie in a fixed exterior compact interval \(I\), after shrinking the chart. A rank certificate as above at all its base zeros then gives open dense uniqueness against every smooth symmetric strictly enclosing outer obstacle in this neighborhood. [Uniform ray stability](escape-stability.md)

Boundary Cauchy uniqueness ensures that each kernel product is nonzero somewhere on the full boundary. It does not establish nonvanishing of the even product at a prescribed equatorial boundary orbit or rule out real collinearity of the two kernel products. The pointwise equatorial rank condition remains open at arbitrary radii. An [off-plane path from a boundary circle](generic-axial-uniqueness.md) gives an open dense one-sided uniqueness result using the same two-response rank test.
