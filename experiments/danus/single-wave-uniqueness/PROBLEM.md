# One incident plane wave for a three-dimensional sound-soft obstacle

固定一个正波数和一个平面波入射方向，判断所有观测方向上的复远场能否唯一确定任意有界光滑、外域连通的三维声软障碍物。完成条件是给出覆盖整个类别的唯一性证明，或构造两个不同的合格障碍物并严格证明它们在同一束波下的复远场完全相等。持续推进直到问题得到判定。

Fix \(k>0\) and \(d\in S^2\). Let \(D\subset\mathbb R^3\) be a bounded smooth domain with connected exterior. Its physical total field \(u_D=e^{ik d\cdot x}+u_D^s\) solves \((\Delta+k^2)u_D=0\) outside \(\overline D\), vanishes on \(\partial D\), and has an outgoing scattered part. Write \(a_D(\omega;d,k)\) for the complex coefficient of \(e^{ikr}/r\) in \(u_D^s(r\omega)\).

Prove that for every such \(k,d,D_1,D_2\), equality of \(a_{D_1}(\omega;d,k)\) and \(a_{D_2}(\omega;d,k)\) for every \(\omega\in S^2\) implies \(D_1=D_2\), or give a rigorous counterexample with distinct admissible domains and exactly equal far fields for the same \(k,d\).

## Initial search directions

* For containment, investigate whether the physical field of the inner obstacle can vanish on an entire enclosing wall. Include the possibility of touching boundaries.
* For mutually noncontained obstacles, start on the unbounded common exterior. Account for which wall patches the physical equality reaches and for disjoint or intersecting configurations.
* Pursue exact counterexamples or a different proof strategy independently. A candidate inferred from numerical data needs an argument establishing equality in every direction.

The main agent can change this decomposition as evidence accumulates. Track each dependency with its hypotheses and evidence from a published theorem, a Lean check, a rigorous numerical enclosure, or a written derivation. A project milestone is a new justified implication that settles a previously unresolved case or removes an assumption. Completion requires a proof or counterexample with the quantifiers above.

## Current research priorities

1. **Independently audit generic uniqueness in unrestricted smooth shape space.** The argument to review is `notes/generic-shape-extensions.md` in the inverse-scattering repository. Start at fixed wavenumber and direction. Check the shape derivative rank, the countable family of rational lines used to detect an exposed open nodal surface, and the separate exclusion of smaller competitors. Then audit the simultaneous claim for every positive wavenumber and every incident direction. In particular, justify real rank eight at four distinct exterior sites and the Baire argument across the continuous parameters. Report the strongest statement that survives with its exact quantifiers and chart topology, or identify the first unsupported implication. Hand an explicitly stated lemma and its dependencies to Archon for a Lean check.

2. **Seek a necessary condition or an exact construction for exceptional shapes.** Treat containment (including boundary contact) and mutually noncontained pairs in the unbounded common exterior. Identify where a proposed obstruction uses the prescribed incident plane wave and the outgoing scattered field. Test it against nonradiating interior eigenmode fluxes and the two-torus example (fact `ac5ccbd19e5718e5`). Investigate Fourier restriction of the physical boundary fluxes, common nodal surfaces, or a different route supported by the evidence. Continue the second-order construction (fact `8d875f83591cb81b`) where it can expose an obstruction or lead to an exact pair. Its standing-wave seed contributes an incoming component even if the expansion converges. An exact counterexample requires two admissible walls at an endpoint with precisely the prescribed plane wave.

3. **Use the triaxial family to test which arguments transfer.** The wavenumber-five affine-radial benchmark has an interval certificate and a written confinement argument for each incident direction. Keep the ongoing work at wavenumber six and direction (1,1,1)/sqrt(3), including partially covering nonsymmetric candidates subject to the focal-disk trace, carrier, reflected-flux and cut-domain spectral tests. For each new criterion, identify the ellipsoid properties it uses and give hypotheses under which another geometry could satisfy it. Route new heavy interval computations and full Lean builds to the project’s DevCloud workflow on `orbenchtest`.

The first paper audit in `notes/generic-four-site-audit.md` and the checked surface-chart and finite-site reduction in `InverseScattering/RegularWallProjection.lean` are available. Review their remaining analytical assumptions and concentrate discovery on an actual exceptional wall. For the triaxial benchmark, the star-shaped class and a larger class preserved by near-isotropic linear contractions have passed the signed-pressure exclusion; target candidates outside those classes.

At each research review, record a checkable change in mathematical coverage: a justified implication, a removed hypothesis, an excluded class, or a counterexample to a proposed intermediate claim. If a route stalls, name the missing implication and the evidence that would decide it.
