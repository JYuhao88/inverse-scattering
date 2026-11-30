# Single-measurement inverse obstacle scattering

We study whether the complex far field from one incident plane wave at a fixed wavenumber determines a smooth, sound-soft obstacle in three dimensions. The current focus is a strictly nested pair of coaxial obstacles under axial incidence. [AIM #054](https://github.com/MColbrook/AIM/blob/main/problems/054-single-wave-obstacle.md) · [Clopen OP-00559](https://clopen.solutions/OP-00559/) · [Left to Solve proposal #139165](https://github.com/lefttosolve2/open-math-agents/pull/139165)

| Location | Contents |
|---|---|
| [History and literature](notes/history.md) | Attribution, one-wave milestones, related variants, and the point-source lifting issue in published claims. |
| [Mathematical notes](notes/uniqueness.md) | Exact shell matching criterion, the known oblique-incidence theorem, and the four-mode necessary condition for axial incidence with mirror symmetry. |
| [Boundary witnesses](notes/trace-witness.md) | Fredholm and far-field characterization of detecting tests, a residual bound, and an explicit witness for concentric spheres. |
| [Shell modes and matching traces](notes/shell-matching.md) | The Lean proof from equal plane-wave far fields to a nonzero classical shell mode with the prescribed normal trace, four independent real modes from one mirror-related incidence, and four distinct points detecting their normal traces on any regular outer wall patch. |
| [Double resonance on a fixed pair](notes/meridian-trace-ode.md) | Exact meridional trace ODE on a connected analytic outer wall and finite derivative tests at ordinary points, poles and equators. |
| [Convex shell thickness](notes/convex-shell-width.md) | Every matched enclosure of a convex inner body must reach an outward distance greater than 2.404825… divided by the wavenumber. |
| [Boundary and size obstructions](notes/analytic-boundary.md) | Necessary analyticity, and [strict parity spectral counts](notes/parity-spectral-count.md) giving the circumscribing radius test kR > 9.095011… in an equatorial shell component. |
| [Confocal spheroids](notes/confocal-spheroids.md) | Axial uniqueness for every positive wavenumber for confocal prolate and oblate pairs, with high angular modes as explicit detecting tests. |
| [All axially illuminated spheroids](notes/spheroidal-focal-obstruction.md#identifying-a-spheroid-among-all-axially-illuminated-spheroids) | The continued fields identify the whole focal support, and the confocal comparison fixes the remaining radius. The two candidates can have different centers and types. |
| [High-frequency exclusion](notes/high-frequency-upstream.md) | A fixed smooth strictly convex inner body with positive principal curvatures excludes every strictly enclosing competitor at all sufficiently high frequencies. The estimate reaches the inner wall on the upstream ray. |
| [Boundary contact](notes/touching-nodal-boundaries.md) | Distinct matching nested obstacles with connected smooth boundaries must be strictly separated. Tangent nodal surfaces in the open exterior coincide as germs. |
| [Generic axial uniqueness](notes/generic-axial-uniqueness.md) | For a fixed axial wave, an open dense set of smooth inner shapes with the common axis and mirror excludes every strictly enclosing mirror-symmetric comparison. [Shape response ranks](notes/shape-transversality.md) and [nodal stability](notes/enclosing-genericity.md) give further tests. |
| [All frequencies, including a single equatorial circle](notes/meridian-phase-jets.md) | Paper proof of residual uniqueness under axial incidence. A logarithmic term in the meridional Dirichlet-to-Neumann kernel gives independent shape derivatives at distinct marks. The same residual class works for every positive wavenumber. |
| [General smooth shapes and crossing obstacles](notes/generic-shape-extensions.md) | The shape-derivative argument with point sources yields a residual class in unrestricted smooth three-dimensional charts. Exposed boundary patches handle crossing competitors. |
| [Exceptional frequencies](notes/exceptional-frequencies.md) | For a fixed inner obstacle, compact positive frequency band and fixed positive collar, the matching frequencies form a finite union of intervals and points. An inclusion-nondecreasing choice of matching outer shapes can occur at only finitely many frequencies on each compact band. |
| [All-frequency equatorial probes](notes/all-frequency-two-rings.md) | In a smooth axial chart with two marked equatorial circles a residual set of inner shapes excludes every strictly enclosing mirror-symmetric comparison at every positive frequency. The paper also treats a mirror-only chart with marked points. |
| [Single equatorial circle](notes/single-ring-rank.md) | One- and two-site real rank tests, the pure-even second-derivative probe and the remaining weighted phase condition in the nondegenerate single-ring case. |
| [Equatorial candidates](notes/equatorial-tests.md) | For a fixed smooth axisymmetric, mirror-symmetric inner obstacle and fixed frequency, finiteness of candidate connected outer boundaries, and four Green identities on the equatorial section. |
| [An escaping ray](notes/escaping-ray.md) | At fixed inner obstacle and plane wave, a finite bound on the number of strictly enclosing connected smooth boundaries, without symmetry. Each crossing is counted by its analytic vanishing order. |
| [Counting nonzero components](notes/nodal-count.md) | A fixed field has finitely many bounded nonzero components. These determine finitely many enclosing candidates even when the two boundaries touch. Under axial and mirror symmetry every bounded joint component needs four independent Dirichlet modes. |
| [Capacity and frequency](notes/capacity-obstruction.md) | An upper bound on outer capacity from the inner normal trace. Together with a spectral volume bound it excludes every strictly enclosing obstacle at sufficiently low frequency for a fixed inner shape. |
| [Meridional current](notes/current-obstruction.md) | Conservation of cross-sectional flux and necessary current reversal. An interior-zero test applies to meridional sections with a single boundary curve. |
| [Trace perturbation](notes/trace-perturbation.md) | Quantitative persistence of a reference trace witness, and a frequency derivative identity at a hypothetical match for a fixed pair, and [two observation directions](notes/trace-perturbation.md#fixed-observation-directions-for-a-prescribed-pair) detecting all its matching frequencies. |
| [Ball and arbitrary enclosing obstacle](notes/sphere-inner.md) | The equatorial estimate together with a [verified upstream interval](notes/sphere-upstream-certificate.md) excludes all strictly enclosing smooth obstacles with connected exterior through ka = 12, without a symmetry condition on the comparison. |
| [Odd equatorial field of a ball](notes/sphere-all-frequency.md) | A signed partial-wave estimate and exact rational certificate exclude mirror-symmetric enclosing obstacles through ka = 12. The continuing ball field forces its center into the interior of any matching smooth comparison at any positive frequency. |
| [Ball as reference in arbitrary position](notes/ball-reference.md) | Automatic rotational symmetry and clipped variational modes give uniqueness through ka = 5.763459… against arbitrary connected smooth comparisons, and through 7.725251… with the equatorial mirror. |
| [Relative far-field factorization](notes/relative-factorization.md) | A bounded layer operator detects the exact shell normal traces at resonance. Its derivative on the kernel is the positive shell mass form. |
| [Nonspherical inner obstacles](notes/escape-stability.md) | Escape-curve stability for small smooth perturbations of the ball, uniformly over incident directions and all strictly enclosing obstacles. |
| [Shape and incidence derivatives](notes/shape-matching.md) | Shape derivatives impose boundary moments on each eigenspace. [Incidence jets](notes/incidence-jets.md) give an angular-order cutoff and explain the data needed to evaluate it. |
| [Time reversal](notes/time-reversal.md) | A measured column gives a common smooth Herglotz incidence. Ordinary iteration requires further invariance of the matching space. |
| [Exterior Rellich proof](notes/rellich.md) | Weighted decay, surface integrals, polynomial angular moments, and continuation across the common exterior. |
| [Parallel proof search and review](notes/proof-search.md) | Codex LB workers, a reproducible Danus submission through its native verifier, the retained fact graph, and a failed mathematical shortcut checked in Lean. |
| [Lean roadmap](notes/lean-roadmap.md) | Implementation status, upstream declarations, and the PDE lemmas needed to finish the formalization. |
| [Numerical experiments](experiments/README.md) | Reproduction instructions and results from the Guo-initialized searches. |
| [Lean source](InverseScattering/) | Exterior Helmholtz theory, the radiation and far-field definitions, and the trace and shell dimension arguments. |

Universal axial uniqueness remains open for exceptional inner shapes. The paper arguments give a residual class in each smooth axial, mirror-symmetric chart for which one axial plane wave suffices at every positive wavenumber, even against an arbitrarily positioned mirror-symmetric comparison. In an unrestricted smooth chart the four-site extension allows the same residual class for every incident direction and positive wavenumber. Within the family of balls and axially illuminated spheroids, the focal-set and confocal arguments determine the individual body at every positive frequency. The formalization covers exterior Rellich, the necessary shell trace match and individual obstruction lemmas. [Meridional phase argument](notes/meridian-phase-jets.md) · [Unrestricted shape argument](notes/generic-shape-extensions.md) · [Lean coverage](notes/lean-roadmap.md)

## Build the Lean code

~~~sh
lake exe cache get Mathlib.LinearAlgebra.Dimension.Finite \
  Mathlib.LinearAlgebra.Eigenspace.Basic Mathlib.Topology.Instances.Real.Lemmas \
  Mathlib.Analysis.InnerProductSpace.Projection.Submodule \
  Mathlib.Analysis.Complex.Basic Mathlib.Analysis.Complex.Trigonometric \
  Mathlib.Analysis.InnerProductSpace.Laplacian Mathlib.Analysis.InnerProductSpace.Adjoint \
  Mathlib.Analysis.Calculus.ParametricIntegral Mathlib.Analysis.SpecialFunctions.Exponential \
  Mathlib.MeasureTheory.Constructions.HaarToSphere \
  Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace \
  Mathlib.MeasureTheory.Integral.DivergenceTheorem Mathlib.Analysis.Analytic.Order \
  Mathlib.Topology.ContinuousMap.StoneWeierstrass Mathlib.Algebra.MvPolynomial.PDeriv \
  Mathlib.Tactic.Ring Mathlib.Tactic.LinearCombination
lake build
~~~
