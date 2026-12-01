# One exceptional direction and the tenth annular eigenvalue

Let \(D_1,D_2\) be distinct smooth bounded connected sound-soft obstacles with connected exteriors. Both contain \(B_a(c)\) and lie in \(B_R(c)\), \(0<a<R\). Write \(A=B_R(c)\setminus\overline B_a(c)\) and count all real Dirichlet multiplicities. Call a direction exceptional at \(k>0\) if the two full complex scattered far fields coincide for the traveling plane wave in that direction.

| Geometry of the fixed pair | Band with at most one exceptional direction | Sufficient explicit bound at \(a/R=1/3\) |
| --- | --- | --- |
| Any pair, including arbitrary pockets | \(k^2\le\lambda_5(A)\) | \(kR\le121/20\) |
| Incomparable pair with a choice of disjoint open discrepancy chambers, one per protrusion | \(k^2\le\lambda_{10}(A)\) | \(kR\le7\) |

The second row includes incomparable pairs with connected common exterior. A closed common core and a common star center in its interior suffice for connected common exterior when the closed solids are star-shaped about that center. The single-wave consequence applies whenever an isometry \(x\mapsto Qx+b\) preserves the **unordered** pair. If \(Qd\ne d\), incidence \(d\) distinguishes the pair in the respective band. In particular, two distinct solids exchanged by central inversion are distinguished in **every** individual direction in these bands. No invariance of either individual solid is required. This uses an internal consequence of the proposed equality for the given geometries. The observational input is still one wave.

## Why two incident directions cost five real modes in each chamber

Take the filled exterior and chambers as in the [one-wave counting argument](annular-discrepancy-count.md). A match for either direction gives two real Dirichlet quadratures at \(k^2\) in each chamber. If distinct directions \(d_1,d_2\) both match, all four are independent. Indeed, a relation would give \(\operatorname{Re}(a u_{d_1}+b u_{d_2})=0\) on an open set and hence throughout the connected physical exterior on that side. If \(d_1\ne\pm d_2\), evaluate on a ray with four distinct frequencies \(\pm k d_j\cdot v\). Their real trigonometric combination tends to zero because the scattered corrections decay. Its long-interval squared mean is the sum of squared moduli of the four coefficients, so all vanish. For \(d_2=-d_1\) the same reasoning instead gives \(b=-\bar a\). The incident combination is now purely imaginary; the real part of the outgoing scattered combination vanishes identically. An outgoing field with vanishing real part has zero far pattern, as is seen by taking the real part at two sequences of radii with leading phases \(1,i\). Rellich and continuation make it zero everywhere. If \(a\ne0\), the total wall condition would put the entire boundary on the parallel nodal planes of \(\operatorname{Im}(a e^{ikd_1\cdot x})\), impossible for a bounded smooth solid. For example a single closed connected wall component would have to be contained in a plane, contrary to invariance of domain. This also treats antipodal incidences.

The connected chamber's simple ground state is strictly below \(k^2\), giving the fifth independent real trial. Its entire five-dimensional span has Rayleigh quotient at most \(k^2\). On one chamber, or on any disjoint collection, restricting the projection onto the strict lower annular spectrum is injective on the corresponding direct sum whenever the trials miss an open subset of \(A\). Otherwise a nonzero vector in its kernel would be an annulus eigenfunction vanishing there. The [outer-sphere and core arguments](annular-discrepancy-count.md#counting-discrepancy-chambers) give the requisite open omission. The only one-sided exception would be the two full concentric balls, which cannot match since their zeroth and first angular degrees would require incompatible radial phase increases. Thus two incident directions cost five strict lower modes in the first row and ten in the second. Rotating or reflecting the same pair sends an exceptional direction to \(Qd\) by rigid scattering covariance, proving the single-wave consequence. [Incidence transport for permuted obstacles](permuting-symmetry-incidence-budget.md)

In either row, any exceptional direction also has first-order joint separation in \(k,d\) locally on the pair. Indeed if every selected chamber had multiplicity at least four, its four eigenvectors and ground state would give the same five- or ten-dimensional contradiction. At least one chamber therefore has multiplicity two or three, and the [joint detuning estimate](discrepancy-joint-detuning.md) has angular exponent one. The constants depend on the actual pair, match and observation aperture. In particular, if \(A(k',d')\) denotes the difference of the two patterns, then on each fixed nonempty open aperture \(U\) there are \(C>0\) and a neighborhood of the match \((k,d)\) on which
\[
 \|A(k',d')\|_{L^2(U)}\ge C\bigl(|k'-k|+|d'-d|\bigr).
\]

## Certifying the threshold at seven

The first radial levels in degrees zero, one and two occupy the first nine positions in \(A\) with multiplicities \(1,3,5\). The tenth is the lesser of the first radial level in degree three and the second in degree zero. This follows by strict centrifugal comparison at fixed radial index and by the [degree-two phase ordering](annular-discrepancy-count.md#computing-the-sixth-threshold). The degree-zero second root is \(k(R-a)=2\pi\), strictly above \(kR=7\) at \(a/R=1/3\).

For degree three use the reduced outgoing radial solution at \(x=kr\),
\[
 w(x)=e^{ix}\bigl(1-15/x^2+i(6/x-15/x^3)\bigr).
\]
Its phase derivative is \(g_3(x)=x^6/(x^6+6x^4+45x^2+225)\), either by direct differentiation or the radial Wronskian. The Dirichlet determinant vanishes iff the phase gain is a positive multiple of \(\pi\). For \(x_R=kR,\ a/R=1/3\), the gain \(\int_{x_R/3}^{x_R}g_3(x)\,dx\) is strictly increasing, since \(g_3>0\) is increasing. On \([7/3,7]\) the imaginary part of the parenthesized factor is positive, so take its argument \(\delta\) in \((0,\pi)\). The exact endpoints are
\[
 \delta(7/3)=\pi-\arctan(477/602),\qquad
 \delta(7)=\arctan(279/238).
\]
Since \(477\cdot279<602\cdot238\), the sum of the two positive arctangents is less than \(\pi/2\). Consequently the phase gain is less than \(14/3-\pi/2<\pi\). This proves \(R\sqrt{\lambda_{10}(A)}>7\). [NIST spherical Hankel formulas](https://dlmf.nist.gov/10.49) · [Lean phase calculation](../InverseScattering/ThirdAnnularPhase.lean) · [Axiom audit](../experiments/devcloud/20261201T212313Z-91d51769/lean-target-axioms.log)

The result allows a single exceptional direction for unrelated obstacles. Without two disjoint chambers, shared pockets need not supply a direct sum, and the tenth-eigenvalue conclusion then requires further information about their physical fields.

Native Danus reviewed the two chamber counts, the linear detuning inequality and the inverted analytic example. [Signed review](../experiments/danus/signed-runs/tenth-annular-incidence-and-inverted-rim/receipt.json)
