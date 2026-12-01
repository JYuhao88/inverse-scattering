# Flux on cuts of a matched meridian nodal partition

Suppose two smooth strictly nested sound-soft obstacles share a rotation axis and equatorial reflection, and the same axial plane wave gives equal complex far fields. Work on a mirror-invariant connected shell component meeting the equator. Its off-axis upper meridian \(M\) consists of the points \((\rho,z)\) with \(\rho,z>0\) in that component. Assume its compact planar closure has the finite piecewise smooth boundary and finite nodal graph described in the [global meridian index budget](meridian-global-index-budget.md). The statements below are conditional tests on the actual physical fields at any parity multiplicity.

Let \(f\) be a nonzero real projection of the odd standing total field, and let \(g\) be another real axisymmetric solution at the same energy, obtained from the physical standing quadratures. Both vanish on the two physical walls under the matching hypothesis. If \(g\) is odd, both also vanish on the equator. If \(g\) is even, its values on the equator need not vanish.

## The current on any nodal adjacency cut

Form a finite graph with one vertex for each sign chamber of \(f\) in \(M\). An open regular nodal edge, or a closed regular nodal circle without vertices, separates a positive and a negative chamber. Retain all such interfaces as graph edges, including parallel edges when two chambers share more than one arc. Orient each edge \(e\) from the positive to the negative chamber. Define its signed coefficient by
\[
 J_e=\int_e \rho\,g\,|\nabla f|\,ds.
\]
An overall factor \(2\pi\), converting to the three-dimensional area integral, has been omitted throughout. A chamber whose boundary is adjacent to an open equatorial interval has equatorial load
\[
 B_C=\int_{\partial C\cap\{z=0\}}\rho,g\,\partial_{\nu_C}f\,ds,
\]
where the integral uses its boundary intervals on that cut and the normal is outward from the upper chamber. This load is zero for odd \(g\).

The meridian equation is \(\operatorname{div}(\rho\nabla f)+k^2\rho f=0\), and likewise for \(g\). Thus \(\rho(g\nabla f-f\nabla g)\) is divergence free. Both fields have zero trace on the true walls, and the axis contributes zero by its factor \(\rho\). All components of this current are bounded up to the wall and axis, by the regularity of the physical fields. Small circular excisions of the finitely many critical points and boundary ends have flux tending to zero with their radii. Integrating the current on the remaining piecewise smooth chamber and passing to the limit gives
\[
           \sum_{e\text{ outgoing from }C}J_e
              -\sum_{e\text{ incoming to }C}J_e=B_C.
\]
The signs use \(\partial_{\nu_C}f=-|\nabla f|\) on the nodal side of a positive chamber, and the opposite sign for a negative chamber. Summing over any set \(A\) of chambers cancels its internal interfaces and gives
\[
       \sum_{e:\,+\in A,\,-\notin A}J_e
        -\sum_{e:\,-\in A,\,+\notin A}J_e=\sum_{C\in A}B_C .
 \tag{1}
\]
[Finite chamber cut and one-edge case in Lean](../InverseScattering/MeridianChamberFlux.lean)

If removing one edge disconnects its two endpoint chambers, choose the component containing its positive chamber for \(A\). For odd \(g\), (1) makes that individual bridge flux zero, even if both endpoint chambers touch other interfaces. For even \(g\), its bridge flux must equal the total actual equatorial load on that side. The test can use either quadrature, or the two equivariant even probes together componentwise. For instance, one strict sign of an odd probe along a bridge is impossible. For an even probe, a strict sign along a bridge must agree with the sign of the corresponding equatorial pairing. These constraints use the full cut and are stronger than the single-chamber sign test when a chamber has several interfaces. [Single-chamber Green balance](nodal-chamber-balance.md)

## Independent constraints on the common zeros

Choose \(g\) to be the other real quadrature after a constant phase rotation of the odd complex standing field \(O\), so \(f+ig=e^{-i\vartheta}O\). On any regular bridge interface either \(g\) is identically zero, or it takes both strict signs there. Indeed \(\rho|\nabla f|\) is positive on the open interface and its weighted integral against \(g\) is zero. Thus an open bridge arc forces at least one common zero of \(O\), and a regular closed bridge circle forces at least two distinct common zeros, unless there are already infinitely many by identically zero trace. Distinct bridge interiors give distinct zero points.

In particular suppose \(M\) is an open disk and the selected projection \(f\) has no critical zero in \(M\). Each of its nodal components is then a closed regular embedded curve in \(M\), hence either a circle or a proper line. Each separates the open disk, by Jordan separation and, for a proper line, one-point compactification. Every component is a bridge in the chamber adjacency graph: all other interfaces lie strictly on one side or the other, and the two local chambers on the two sides of the given curve cannot be connected through other interfaces. Let \(E_f\) count nodal ends at the boundary with multiplicity, let \(C_f^{\rm circ}\) count the regular circle components, and let \(Z\) be the set of all common zeros of \(\Re O,\Im O\) in the open upper meridian. Finiteness of the nodal graph gives \(E_f/2\) proper lines. When \(Z\) is finite, the bridge tests prove
\[
                      |Z|\ge \frac{E_f}{2}+2C_f^{\rm circ} . \tag{2}
\]
The strict nodal-domain spectral budget for this projection separately yields \(r_-\ge E_f/2+C_f^{\rm circ}\), where \(r_-\) is the odd axisymmetric count strictly below the matching energy. Thus boundary ends inferred from measured wall traces also require enough actual interior common zeros, independently of whether that count of strictly lower eigenvalues passes. In the special regime \(r_-=1\), there is one proper line or one circle for every odd projection. If the entire upper meridian has exactly one common zero, every projection must use a proper line. This removes the circle possibility in that particular case without a separate boundary convex-hull assumption. [Lowest-index topology of the projected nodal pencil](axial-phase-vortices.md#three-simple-vortices-at-the-lowest-possible-strict-count)

The result concerns a single finite nodal partition, and the even load uses actual equatorial values and derivatives. It does not give an unconditional excess lower-index bound for all matched smooth geometries. In particular one simple vortex and one regular projected line are consistent with the flux and existing index budgets.
