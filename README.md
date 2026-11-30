# Single-measurement inverse obstacle scattering

We study whether the complex far field from one incident plane wave at a fixed wavenumber determines a smooth, sound-soft obstacle in three dimensions. The current focus is a strictly nested pair of coaxial obstacles under axial incidence. [AIM #054](https://github.com/MColbrook/AIM/blob/main/problems/054-single-wave-obstacle.md) · [Clopen OP-00559](https://clopen.solutions/OP-00559/) · [Left to Solve proposal #139165](https://github.com/lefttosolve2/open-math-agents/pull/139165)

| Location | Contents |
|---|---|
| [History and literature](notes/history.md) | Attribution, one-wave milestones, related variants, and the point-source lifting issue in published claims. |
| [Mathematical notes](notes/uniqueness.md) | Exact shell matching criterion, the known oblique-incidence theorem, and the four-mode necessary condition for axial incidence with mirror symmetry. |
| [Boundary witnesses](notes/trace-witness.md) | Fredholm and far-field characterization of detecting tests, a residual bound, and an explicit witness for concentric spheres. |
| [Shell modes and matching traces](notes/shell-matching.md) | The Lean proof from equal plane-wave far fields to a nonzero classical shell mode with the prescribed normal trace, the mirror decomposition, and finite point certificates. |
| [Boundary and size obstructions](notes/analytic-boundary.md) | Necessary analyticity of the outer boundary and size bounds for a doubly resonant axial shell. |
| [Confocal spheroids](notes/confocal-spheroids.md) | Axial uniqueness for every positive wavenumber for confocal prolate and oblate pairs, with high angular modes as explicit detecting tests. |
| [Generic axial uniqueness](notes/generic-axial-uniqueness.md) | For a fixed axial wave, an open dense set of smooth inner shapes with the common axis and mirror excludes every strictly enclosing mirror-symmetric comparison. [Shape response ranks](notes/shape-transversality.md) and [nodal stability](notes/enclosing-genericity.md) give further tests. |
| [Equatorial candidates](notes/equatorial-tests.md) | For a fixed smooth axisymmetric, mirror-symmetric inner obstacle and fixed frequency, finiteness of candidate connected outer boundaries, and four Green identities on the equatorial section. |
| [An escaping ray](notes/escaping-ray.md) | At fixed inner obstacle and plane wave, a finite bound on the number of strictly enclosing connected smooth boundaries, without symmetry. Each crossing is counted by its analytic vanishing order. |
| [Counting nonzero components](notes/nodal-count.md) | A fixed field has finitely many bounded nonzero components. These determine finitely many enclosing candidates even when the two boundaries touch. Under axial and mirror symmetry every bounded joint component needs four independent Dirichlet modes. |
| [Capacity and frequency](notes/capacity-obstruction.md) | An upper bound on outer capacity from the inner normal trace. Together with a spectral volume bound it excludes every strictly enclosing obstacle at sufficiently low frequency for a fixed inner shape. |
| [Meridional current](notes/current-obstruction.md) | Conservation of cross-sectional flux and necessary current reversal. An interior-zero test applies to meridional sections with a single boundary curve. |
| [Trace perturbation](notes/trace-perturbation.md) | Quantitative persistence of a reference trace witness, and a frequency derivative identity at a hypothetical match for a fixed pair. |
| [Ball and arbitrary enclosing obstacle](notes/sphere-inner.md) | A zero-free equatorial ray for ka ≤ 2π + 1/20. A smooth connected obstacle enclosing the ball with connected exterior must coincide with it if their far fields agree, even at boundary contact. |
| [Nonspherical inner obstacles](notes/escape-stability.md) | Escape-curve stability for small smooth perturbations of the ball, uniformly over incident directions and all strictly enclosing obstacles. |
| [Shape and incidence derivatives](notes/shape-matching.md) | Shape derivatives impose boundary moments on each eigenspace. [Incidence jets](notes/incidence-jets.md) give an angular-order cutoff and explain the data needed to evaluate it. |
| [Time reversal](notes/time-reversal.md) | A measured column gives a common smooth Herglotz incidence. Ordinary iteration requires further invariance of the matching space. |
| [Exterior Rellich proof](notes/rellich.md) | Weighted decay, surface integrals, polynomial angular moments, and continuation across the common exterior. |
| [Lean roadmap](notes/lean-roadmap.md) | Implementation status, upstream declarations, and the PDE lemmas needed to finish the formalization. |
| [Numerical experiments](experiments/README.md) | Reproduction instructions and results from the Guo-initialized searches. |
| [Lean source](InverseScattering/) | Exterior Helmholtz theory, the radiation and far-field definitions, and the trace and shell dimension arguments. |

Universal axial uniqueness remains unresolved. For fixed frequency an open dense set of connected smooth axisymmetric, mirror-symmetric inner obstacles admits a stable escape path and excludes all strictly enclosing mirror-symmetric comparisons. Concentric spheres and confocal spheroids admit a proof at every positive frequency. An inner ball and its sufficiently small smooth perturbations exclude every strictly enclosing obstacle for ka ≤ 2π + 1/20. For any fixed smooth inner obstacle the component count gives finitely many matching enclosing candidates. At general frequencies a proof still has to exclude every surviving candidate. [Confocal spheroids](notes/confocal-spheroids.md) · [Component count](notes/nodal-count.md) · [Equatorial tests](notes/equatorial-tests.md)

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
