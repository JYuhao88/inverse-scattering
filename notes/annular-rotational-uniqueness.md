# When one rotational symmetry of a single measured pattern gives uniqueness

Fix the size class \(B_a(c)\subset D\subset B_R(c)\) of smooth bounded connected sound-soft obstacles with connected exterior. The incident wave is \(e^{ikd\cdot x}\). Write \(A=B_R(c)\setminus\overline B_a(c)\), and suppose \(k^2\le\lambda_5(A)\), counting all real angular multiplicities. This includes \(a/R=1/3,\ kR\le121/20\). Test rotations around the line \(c+\mathbb R d\) on the far field in coordinates centered at \(c\), equivalently after multiplying the measured pattern by \(e^{-ik(d-\omega)\cdot c}\).

1. If the measured pattern is invariant under a rotation of angle different from \(0\) and \(\pi\) modulo \(2\pi\), it identifies at most one obstacle in the entire size class.
2. If a realizing obstacle is invariant under a half-turn about that line, its data identify it among **all** obstacles in the same size class. In particular this holds for an axisymmetric reference with axial incidence, including strictly nested comparisons with no assumed symmetry or mirror plane.
3. If only a half-turn symmetry of the pattern is given, two distinct candidates would have to be exchanged by that rotation and seal a bounded pocket together. Existence of one candidate star-shaped about \(c\), in particular a convex one, precludes this alternative.

The core and enclosing radius are a priori bounds for every candidate. Each conclusion uses just the one full complex far field and its known incident wave.

## Two individually invariant obstacles cannot match

Suppose two distinct candidates with the same data are each invariant under the same nonidentity rotation \(S\) about the line. Their physical totals are invariant by uniqueness of the outgoing direct problem, since the incident wave is unchanged. Choose a chamber \(W\) meeting an open protrusion of one solid beyond the other using the [filled common exterior](annular-discrepancy-count.md#counting-discrepancy-chambers). Both solids, the unbounded common exterior and the set of chambers on this side are preserved by \(S\). Its orbit on \(W\) is finite, even for a rotation by an irrational multiple of \(\pi\). Distinct component images are disjoint sets of the same positive volume in the bounded annulus.

On this whole orbit take the two physical quadratures, extended by zero off the orbit, and the sum of the \(L^2\)-normalized positive ground states of its components, extended in the same way. These three functions are invariant under \(S\). Positivity and simplicity fix the normalized ground state when a component is permuted back to itself. Restriction to \(W\) gives independence, and the Rayleigh quotient on their span is at most \(k^2\). They omit an open subset of \(A\) as soon as the obstacle with exterior containing \(W\) differs from \(B_a(c)\). If it equals that ball, the opposite obstacle contains it and either omits an open subset of \(A\) or equals \(B_R(c)\). The latter pair is excluded by the incompatible degree-zero and degree-one Dirichlet phases. [Concentric endpoint argument](annular-candidate-count.md#why-the-annular-count-is-strict)

Projection onto the strict lower eigenspace of \(A\) is injective on these trials by the energy and open omission argument. It commutes with rotations, so its image lies in the \(S\)-invariant part. Below \(\lambda_5(A)\) the only levels are the first radial level in degree zero and the first radial level in degree one. Degree-zero harmonics are constants; degree-one harmonics are the restrictions of real linear forms. The fixed linear forms for a nonidentity proper rotation are precisely the multiples of \(x\mapsto d\cdot x\) in centered coordinates. Thus the strict lower invariant eigenspace has dimension at most two. This contradicts the three trials. The argument includes equality at the fifth annular eigenvalue.

## From a symmetry of the data to a symmetry of the obstacles

The [annular candidate count](annular-candidate-count.md) shows that any such datum has at most two realizations since the strict lower multiplicity is at most four. A rotation \(T\) preserving the centered pattern permutes that set, by covariance and invariance of the size class. Its square fixes every member. If \(T\) has angle different from \(0,\pi\), its square is a nonidentity rotation, so the preceding argument rules out two candidates. For a half-turn fixing even one candidate, any second candidate is fixed as well, giving the same contradiction. In the remaining case a half-turn exchanges two congruent distinct candidates. Their volumes agree, which prevents proper containment, and their common exterior must have a bounded component by the [two-sided chamber bound](annular-discrepancy-count.md). If one is star-shaped about \(c\), its rotated copy is also star-shaped about \(c\), and all exterior points of their union have an escaping radial ray. This excludes the exchange in that class.

The native Danus review checked inheritance from a single measured pattern and the invariant spectral projection, including the half-turn alternative. [Review receipt](../experiments/danus/signed-runs/annular-rotational-uniqueness/receipt.json)

## A nonconvex half-turn reference at \(kR=6\)

Take \(d=e_3,\ c=0\), write \(\zeta=\omega_1+i\omega_2\), \(s(\omega_3)=1/2+\omega_3/4\), and prescribe the smooth radial wall
\[
 r(\omega)=R\left[\frac23+\frac13\big(s(\omega_3)\operatorname{Re}\zeta^6+
                  (1-s(\omega_3))\operatorname{Re}\zeta^2\big)\right].
\]
Both real parts are in \([-1,1]\), and their convex combination attains \(1\) at \(\pm e_1\) and \(-1\) at \(\pm e_2\). Its centered bounding radii are exactly \(R/3,R\). On the equator the two nonconstant Fourier orders are six and two, so its only nonidentity axial rotation is the half-turn. Reflection of height changes \(s\) where the two harmonics differ, giving no equatorial mirror symmetry. The planar equatorial section is nonconvex: at azimuth \(\pi/2\) one has \(r=R/3,\ r'=0,\ r''=20R/3\), and the polar curvature numerator \(r^2+2(r')^2-rr''\) is negative. The full solid is consequently nonconvex.

At \(k=6/R\) the explicit phase certificates place \(k^2\) above the degree-one threshold and below the degree-two threshold for these radii. The half-turn theorem therefore identifies this specific wall against every smooth comparison satisfying the same core and enclosing bounds. It covers comparisons which are asymmetric, touch the reference or seal a pocket. [Degree-one and degree-two phase audits](../experiments/devcloud/20261201T204531Z-ae2ed356/lean-target-axioms.log)
