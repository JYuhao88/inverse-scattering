# A capacity threshold independent of the gap between coaxial walls

Fix a bounded smooth nonempty sound-soft obstacle \(O\) with connected exterior, a rotation axis and an equatorial reflection plane \(z=0\). There is \(c_O>0\) such that any strictly enclosed smooth sound-soft obstacle \(D\) with connected exterior and the same axis, satisfying \(z n_z\ge0\) on \(\partial D\), must have
\[
                   \operatorname{cap}(\overline D)>c_O
\]
if it gives the same complex far field as \(O\) for one plane wave at any \(k>0\). Capacity is normalized by \(\operatorname{cap}(\overline B_r)=r\). The bound applies even when the inner walls approach the outer wall, vary in topology, or have unbounded curvature. The inner need not have equatorial reflection symmetry. The sign condition applies, for example, to smooth bodies whose vertical fibers are intervals containing the equatorial plane whenever they are nonempty. The conclusions persist uniformly for outer obstacles in a sufficiently small smooth axisymmetric mirror-preserving normal-graph neighborhood of the fixed wall.

## A high-frequency test away from both the axis and the plane

Write \(b=\max_{\overline O}\rho>0\). By reflection there is a wall point attaining this radius in \(z\le0\). At that point the meridian tangent is vertical. There is consequently a short patch \((p(z),0,z)\) at strictly negative heights with \(\rho=p(z)>b/2\) and with \(|p'|\) as small as desired. If the maximum is attained on the equator, choose a compact subinterval of the graph just below zero. At an axial source in a fixed ball and a target with \(\rho>b/2\), the axial component of the source-to-target unit vector is bounded above by some \(\beta<1\), uniformly even if their heights differ greatly: one can use horizontal distance \(b/4\) for sources within radius \(b/4\) of the axis. First choose the slope bound \((1-\beta)/2\), then fix a support interval with \(z<-s<0\).

By the [cylindrical capacity bound](axial-small-capacity-geometry.md), small-capacity inner obstacles are contained in
\[
            \{\rho<t\}\ \cup\ \{|z|<t\}
\]
within a fixed ball, for any prescribed \(t>0\) once the capacity is sufficiently small. Choose \(t\) less than \(\min(b/16,s/4)\). Use a fixed smooth function equal to zero near the intersection of this thickened union with the common containing ball and one outside a slightly enlarged neighborhood. Its transition support is inside a fixed larger ball and satisfies either \(\rho\le b/4\) or \(|z|<s/2\). Such a cutoff follows by taking the union inside the ball first and smoothing within a small fixed distance. Fix the larger ball before choosing the number \(\beta\). This gives positive distance between its transition and the support interval. Multiplication of the inner scattered field by this cutoff produces a compact commutator source \(f\) with \(\|f\|_1\le C(1+k)^2\) at large \(k\), uniformly in the inner wall. The [parabolic-trapping proof](small-inner-capacity.md) uses only the sign and fixed observation radii at this step. It does not use the distance between the two physical walls.

For every source \(Y\) in that transition, the derivative of the demodulated phase for \(d=+e_z\) satisfies
\[
 \frac{d}{dz}\big(|(p(z),0,z)-Y|-z\big)
 = p'(z)\frac{p(z)-Y_x}{|(p(z),0,z)-Y|}
    +\frac{z-Y_z}{|(p(z),0,z)-Y|}-1
 \le -(1-\beta)/2 .
\]
For sources near the axis the second term is at most \(\beta\), and for sources near the equatorial plane it is nonpositive because the target lies below them. Three integrations against a compactly supported smooth unit-mass weight show that the inner physical total-field average differs from its incident value one by \(O(k^{-1})\), uniformly in \(D\). This excludes every sufficiently large frequency. Reflection supplies the upper patch needed for \(d=-e_z\), since the same support control and the same sign bound hold whether or not the inner wall has mirror symmetry. The patch estimates are strict, so a small \(C^4\) change of the outer meridian preserves them with fixed constants.

## Compact frequencies without a separated outer-wall measurement

On a fixed enclosing sphere \(\Sigma\) strictly outside a ball containing all outer obstacles and their small perturbations, the inner scattered field satisfies
\[
               \sup_\Sigma |u_D^s|\le C_K\operatorname{cap}(\overline D),
                          \qquad 0<k\le K .
\]
In the [bounded-band duality estimate](small-inner-capacity.md) the test cutoff for small capacity is supported inside a ball containing the inner obstacles; that ball can be chosen strictly inside \(\Sigma\). The separated local elliptic estimate is used at \(\Sigma\), not at the moving inner boundary. Its constant has no dependence on the wall-to-wall clearance. This part holds without the sign condition.

For the fixed outer wall the scattered field cannot vanish identically on \(\Sigma\) at any positive frequency. Exterior Dirichlet uniqueness would make it zero beyond the sphere, continuation would make it zero in the outer exterior, and the incident wave has modulus one on the sound-soft wall. On any compact positive band the minimum of \(\|u_O^s\|_{C(\Sigma)}\) is therefore strictly positive for the two axial incidences. It remains positive for small outer perturbations by continuity of the separated combined-layer solution. The small-capacity bound then rules out equality on \(\Sigma\). Equal far fields would imply equality there by Rellich. To cover the endpoint at zero, enclose the entire family in a vertical slab of width \(W\). A match gives a nonzero Dirichlet shell mode, so zero extension and the slab Poincaré inequality require \(k\ge\pi/W\). Take \([\pi/W,K]\) for the compact band after choosing the high-frequency cutoff \(K\).

For a nonaxial incident direction, rotations generate infinitely many distinct directions with the same pair of matching far fields if one direction matched. Their inner total fields would give linearly independent shell eigenfunctions. Indeed any finite linear relation on the shell would extend to the inner exterior and imply that the corresponding finite sum of plane waves decays along every ray. Choose a ray giving different directional projections for these finitely many directions. The long-interval mean-square of the sum tends to the sum of the squared coefficients, forcing all of them to vanish. The bounded Dirichlet shell has finite multiplicity. This proves the claim for the remaining directions even without a capacity restriction. [Common-axis rotational argument, Borges–Lai](https://arxiv.org/pdf/2005.01541#page=6)

In particular for mirror-symmetric nested pairs the quantitative obstruction tests the physical Neumann match even if the two axisymmetric parity spaces at \(k^2\) have dimension at least two. At unrestricted inner capacity, possible matches with a vanishing physical trace on the entire outer wall remain outside this exclusion. [Trace and far-field equivalence](shell-matching.md)
