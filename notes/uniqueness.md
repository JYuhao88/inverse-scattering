# Strict nesting and one incident plane wave

Let \(D_{\rm in}\) and \(D_{\rm out}\) be bounded smooth sound-soft obstacles with connected exteriors and \(\overline D_{\rm in}\subset D_{\rm out}\). Let \(k>0\), \(d\in S^2\), \(\Omega=D_{\rm out}\setminus\overline D_{\rm in}\), and \(\Gamma=\partial D_{\rm out}\). The total field \(u_D\) vanishes on \(\partial D\), solves the exterior Helmholtz equation, and differs from \(e^{ikd\cdot x}\) by an outgoing scattered field. Smooth boundaries allow the classical traces below.

## Exact Cauchy matching criterion

Write \(E_\Omega(k^2)=\{v\in H^1_0(\Omega;\mathbb C): -\Delta v=k^2v\}\). Use the outward normal of \(D_{\rm out}\) on both sides of \(\Gamma\). Then equal complex far fields are equivalent to

\[
\partial_\nu u_{D_{\rm out}}\big|_\Gamma
\in
\{\partial_\nu v\big|_\Gamma : v\in E_\Omega(k^2)\}.
\]

Equal far fields give equal total fields outside \(D_{\rm out}\) by Rellich's lemma and unique continuation. The inner obstacle's total field is defined across \(\Gamma\) and restricts to the desired shell eigenfunction. Conversely, glue the shell eigenfunction to the exterior total field of \(D_{\rm out}\). Both traces on \(\Gamma\) are zero and the normal derivatives agree. Integration by parts on both sides cancels the interface terms, so the glued field is a weak Helmholtz solution outside \(D_{\rm in}\). It vanishes on \(\partial D_{\rm in}\) and has the same outgoing correction. Forward uniqueness gives the claim. [Colton–Kress survey](https://num.math.uni-goettingen.de/kress/looking-back.pdf)

The [classical Lean proof](shell-matching.md) establishes shell nontriviality and equality of the one-sided normal derivatives, and proves the converse by gluing classical representatives under the stated interface regularity.

If either obstacle is a ball or a spheroid of revolution, the [complex nodal-set argument](spheroidal-oblique-projection.md) excludes the trace membership above for every \(k>0\), every \(d\), and any smooth strictly nested comparison of connected exterior. The [ball proof](ball-nodal-rigidity.md) has a particularly short radial conclusion using just two spherical harmonics. These written proofs do not require a multiplicity bound. In particular they cover axial incidence when both axisymmetric mirror sectors at \(k^2\) have dimension at least two.

On a [rational radial wall arc](rational-wall-atomic-escape.md), every matched standing sector must supply two independent real trace radiations. At exact multiplicity two the radiation map is injective, even at simultaneous solid resonances. For data from a specified member of the pair, [Gram reconstruction](gram-cauchy-recovery.md) reduces the remaining Cauchy discrepancy to a solid eigenfield that can be tested at finitely many interior points.

At higher finite multiplicity a nonradiating subspace can leave several angular candidates. The [solid defect modulo that subspace](gram-cauchy-recovery.md) is tested on the other wall using preselected evaluations when the measurement comes from the outer obstacle. An [explicit pair of angular scattering operators](rank-two-optical-model.md) realizes the rank-two data and the angular optical identities simultaneously in both parities. The outstanding exclusion requires information from the physical shell and its wall traces.

For a [dense open set of positive-curvature inner shapes](robust-convex-enclosure.md) in the smooth axial mirror chart, this trace membership fails at all positive frequencies for every strict mirror-symmetric enclosure. Each such shape has a whole neighborhood with that property. The [spectral budget](interface-spectral-budget.md) gives a separate fixed-pair test using the individual inner, shell and outer spectra. At rank one the test also explains why discovering an entire corrected incident wave with both walls in its zero set is insufficient: the [odd examples](standing-corrected-nodes.md) have different far fields for the pure standing wave.

For a general pair, a nonzero [rotational boundary moment](fixed-rotation-tests.md) detects failure of the trace match at a specified frequency. No proof forces at least one such moment to differ for every pair. The [fixed-source calculation](meridian-continuation-radius.md) also locates a singular quadratic distance along every escaping complex radial path for the uncontracted numerical pair. A proof through that layer representation would have to control the continuation of the integrated field through those points. The [boundary and size restrictions](analytic-boundary.md) give other necessary conditions.

Two geometric exclusions hold at arbitrary shell multiplicity. For analytic patches that open from finite-order contact at positive speed, a complex intersection contradicts the local Helmholtz angle condition for every sufficiently small family parameter and every frequency. The walls may have arbitrary shapes away from the patches. For a polynomial lemniscate outer meridian, a focus outside the filled inner projection excludes even coincident far axial near fields when that projection lies strictly inside the meridian component. [Near-contact theorem](near-tangent-analytic-walls.md) · [Missed-focus theorem and explicit pair](lemniscate-focal-test.md)

For the Guo-initialized fitted radial walls, a verified complex intersection excludes a match for every \(k>0\) and every incident direction throughout independent coefficient variations of half-width 0.03. For another class of analytic meridians, a tail derivative estimate gives determination from a single axial plane wave even when the bodies cross or their complex wall equations have no affine intersection. [Fitted-pair proof and rational checker](refined-goursat-certificate.md) · [Monotone meridian theorem](monotone-schwarz-meridians.md) · [Unbounded meridian endpoints, including arbitrary collapse](collapsing-schwarz-tail.md)

For analytic meridians returning through a simple fold, its first real characteristic abscissa is determined by one axial wave. A positive fold gives a finite list of possible wall germs, even without nesting. [Returning branches](returning-schwarz-branches.md) · [Real singular circle and finite inverse fiber](real-fold-ring.md)

For two globally analytic walls with algebraic meridians admitting a single regular returning fold and an escaping tail, one axial far field determines the obstacle even if the fold heights and polynomial degrees are unknown. The outgoing continuation has just one zero on each sufficiently late cross section. For strict enclosure this excludes shell normal matching even with simultaneous resonances of arbitrary multiplicity. The estimate distinguishes an explicit pair whose complexified wall gap closes faster than every inverse power. [Algebraic class and geometric hypotheses](characteristic-fold-tail.md) · [Strictly nested example](equal-fold-nested-example.md) · [Arbitrarily slow nonalgebraic tails](slow-fold-tail.md)

Strict nesting yields a stronger one-sided result. The ordering of the real equatorial radii persists on the common lift, placing the continued outer zero strictly above the inner zero on every late section. Thus the inner wall alone needs a no-second-zero estimate. The outer meridian can have unrestricted growth along its regular single returning branch, and both physical walls can be smooth away from their equatorial germs. [Nested ordering theorem](nested-fold-order.md)

The outer branch can also have multiple folds or a first finite zero or pole. For an inner returning profile with nondecreasing positive radius and the stated tail estimates, every strictly enclosing meromorphic squared-radius germ is excluded. A finite returning characteristic endpoint needs no decay-rate assumption. With the inner radial coefficient test, the same conclusion holds for every enclosing even rational radial germ, even when its imaginary axial height reverses. [First-contact and fold crossing proof](outer-meridian-continuation.md) · [Radial coefficient test](angular-meridian-continuation.md) · [Finite-endpoint derivative](finite-return-derivative.md) · [Finite noncharacteristic cusps](finite-meridian-cusps.md)

When both positive imaginary meridians have strictly positive ordinate derivative and finitely many simple turns, the full complex measurement identifies the sequence of sheet changes after cancellation of return trips. A second passage through the same singular endpoint on the outgoing determination restores the preceding sheet. The reduced sequence fixes the final direction and endpoint. At a finite endpoint a weighted estimate excludes a second zero. At a decreasing infinite endpoint a positive mixed coefficient gives a comparison on vertical sections. On an increasing leg escaping to infinity a closed-path formula controls the data for a moving-boundary energy estimate. Together these paper arguments identify the outermost equatorial germ for complete positive real algebraic meridians under the stated turn and ordinate conditions, for every fixed positive wavenumber. Strictly nested walls have different equatorial radii and therefore cannot match in this class. [Repeated abscissas and cancellation](repeated-critical-abscissas.md) · [Two equal minima on a real algebraic body](equal-minima-meridian.md) · [Decreasing final legs](decreasing-final-meridian.md) · [Closed-path kernel](fold-loop-kernel.md) · [Last-leg proof](last-return-energy.md)

For a degenerate characteristic point, comparing the convergent fractional power series fixes the minimal ramification order of the measured field. This permits the same final-sheet comparison through stationary inflections and turns of any finite order. For a complete positive algebraic meridian the critical points are automatically finite in number and of finite order. Thus the geometric hypotheses needed in this algebraic class are positivity and real analyticity on the entire specified imaginary ray and a strictly positive derivative of its characteristic ordinate, in addition to the shared axis, equatorial mirror and regular physical germ. [Finite-order argument](finite-order-meridian.md) · [Explicit equal minima of arbitrary order](higher-order-equal-minima.md)

For complete positive real analytic algebraic meridians the ordinate can even decrease below the equatorial value. Matching now requires the two functions \(F_j(h)-h\) to share a positive local-minimum value and a strictly larger positive local-maximum value. The [proof through odd-order characteristic branches](odd-ordinate-continuation.md) establishes the minimum, and [the second crossing](double-critical-obstruction.md) forces the maximum. A [rational root-isolation certificate](shared-minimum-example.md) separates a pair with an exactly shared minimum by its maxima. A [degree-49 exact elimination](disjoint-critical-example.md) excludes all positive wavenumbers for a rational-squared pair whose initial descending legs both fail the ordinary continuation test.

For any smooth hypothetical matching pair in the axial mirror class, the four standing quadratures and their twelve Cartesian first derivatives are independent on every exterior open set. This forces a real chamber covariance of rank exactly fifteen, providing a necessary test even for walls outside the continuation classes. [Joint parity derivatives](mixed-parity-jet-rank.md) · [Higher-order ranks and the curved-wall transport relation](rational-parity-amplitudes.md)

## Oblique incidence on a shared axis

Borges and Lai already established single-measurement uniqueness for a shared axis and incidence not parallel to that axis. Here is a proof for the strictly nested case that avoids azimuthal Bessel expansions. [Borges–Lai, Theorem 3.1](https://arxiv.org/pdf/2005.01541#page=6)

Rotate the data equality about the common axis. The orbit of the incident direction contains infinitely many distinct directions. The rotation covariance of the forward problem gives one equality for each direction in the orbit. The restrictions of the corresponding inner total fields belong to \(E_\Omega(k^2)\).

If a finite linear combination of those restrictions vanishes, unique continuation extends the equality throughout the inner obstacle's connected exterior. Choose a ray with direction \(a\) such that the projections \(d_j\cdot a\) are pairwise distinct, which is possible by avoiding finitely many planes. The incidence on the ray is \(\sum_j c_j e^{ikt d_j\cdot a}\), and the scattered correction is \(O(t^{-1})\). The average squared modulus of the incident sum on \([0,T]\) tends to \(\sum_j|c_j|^2\) by integrating each cross term. It also tends to zero since the incident sum tends to zero at infinity. Therefore every coefficient vanishes. This makes \(E_\Omega(k^2)\) infinite-dimensional, contradicting compactness of the bounded-domain Dirichlet resolvent.

## Axial incidence with a common mirror plane

Take the shared axis to be the \(z\)-axis and the mirror plane to be \(z=0\). Both obstacles are invariant under reflection across this plane. Equality of far fields for incidence \(e^{ikz}\) then gives equality for \(e^{-ikz}\). The same is true for the real incident fields \(\cos(kz)\) and \(\sin(kz)\) by linearity. Their total fields are respectively even and odd under reflection, and they are axisymmetric.

For each of the two real incident fields, the real and imaginary parts of the corresponding inner total field are linearly independent over \(\mathbb R\) on the shell. Otherwise, a nontrivial real linear combination would vanish on an open set and hence throughout the connected exterior. The total field would have a constant complex phase there. The incident field is real and attains a nonzero fixed value along a ray to infinity parallel to the mirror plane, while the scattered field decays. The phase must therefore be real up to sign. The scattered field is then real and outgoing. The imaginary part of the Sommerfeld condition forces it to be \(o(r^{-1})\), and Rellich's lemma forces it to vanish. Neither of the two incident fields can vanish on the entire boundary of a bounded nonempty obstacle. Choose an interior point with a nonsingular incident value and follow a horizontal ray to the boundary at the same \(z\).

Consequently:

\[
\dim_\mathbb R E_\Omega^{\rm axisym,\,even}(k^2)\ge 2,\qquad
\dim_\mathbb R E_\Omega^{\rm axisym,\,odd}(k^2)\ge 2.
\]

These are necessary conditions for equality. The earlier test requiring just one nearby eigenvalue in each sector was weaker. A proof of axial uniqueness must also contend with actual normal trace matching when these spectral obstructions do not apply.

In particular, if the second Dirichlet eigenvalue in either axisymmetric parity sector is strictly above \(k^2\), the pair has different far fields. Eigenvalues here are counted with multiplicity. A simple eigenvalue at \(k^2\) in either sector also rules out equality.

## Finite-dimensional trace test for a resonant shell

For axial incidence with mirror symmetry, let \(g_+\) and \(g_-\) be the exterior Neumann traces for the real cosine and sine incident fields. Let \(T_+\) and \(T_-\) be the real subspaces of \(L^2(\Gamma)\) spanned by the outer normal traces of the real axisymmetric shell eigenfunctions of each parity at \(k^2\). Take an orthonormal basis \(\{\psi_{\pm,j}\}\) of each trace space, with surface measure on \(\Gamma\). Then the exact test is

\[
Q_\pm=\sum_{\alpha\in\{\operatorname{Re},\operatorname{Im}\}}
\left(\|\alpha g_\pm\|_{L^2(\Gamma)}^2-
\sum_j|\langle \alpha g_\pm,\psi_{\pm,j}\rangle_{L^2(\Gamma)}|^2\right)=0
\]

in both sectors. This is the squared norm of the part of the exterior trace orthogonal to the allowed shell traces. Both equalities are equivalent to Cauchy matching for the two standing waves. By linearity and mirror symmetry, that is equivalent to matching for the original axial plane wave. The test needs an actual shell eigenspace at \(k^2\). Projecting onto modes at nearby eigenvalues in a floating-point computation only gives a diagnostic.

The same real-phase argument proves that \(\operatorname{Re}g_\pm\) and \(\operatorname{Im}g_\pm\) are linearly independent on \(\Gamma\). A nontrivial dependence would give a real linear combination of the exterior field components with zero Dirichlet and Neumann data. Gluing that combination to zero across the boundary and using unique continuation gives a global phase relation, leading to the same contradiction. Thus the rank obstruction already holds at the level of the normal traces.

The [boundary witness derivation](trace-witness.md) recasts this test using Fredholm compatibility and the exterior far field. It gives an explicit witness for concentric spheres at every positive wavenumber.

For a fixed smooth strictly nested coaxial pair with a strictly star-shaped inner obstacle meeting the axis, the [returned-ray argument](normal-ray-gap.md) leaves at most finitely many positive wavenumbers at which the prescribed trace can match. It uses the phase-space flux of a single axial illumination and the analyticity of a matched outer wall. It does not assume small shell multiplicities. For the ten-parameter neighborhood of the Guo-initialized fit, the [quantitative trace certificate](refined-farfield-certificate.md) gives an explicit margin near one. The [complex intersection](refined-goursat-certificate.md) rules out matching at every positive frequency.
