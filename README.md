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
| [Exterior Rellich proof](notes/rellich.md) | Weighted decay, surface integrals, polynomial angular moments, and continuation across the common exterior. |
| [Lean roadmap](notes/lean-roadmap.md) | Implementation status, upstream declarations, and the PDE lemmas needed to finish the formalization. |
| [Numerical experiments](experiments/README.md) | Reproduction instructions and results from the Guo-initialized searches. |
| [Lean source](InverseScattering/) | Exterior Helmholtz theory, the radiation and far-field definitions, and the trace and shell dimension arguments. |

The axial uniqueness statement remains unresolved. [Boundary witnesses](notes/trace-witness.md) proves separation for concentric spheres. The [confocal spheroid argument](notes/confocal-spheroids.md) gives a nonspherical class at every frequency. For smooth strictly nested obstacles, a matching outer boundary must be real analytic. Under axial and mirror symmetry the odd sector forces the circumscribing radius to satisfy \(kR>6.987932\ldots\). For the remaining pairs the proof requires a witness separating the actual exterior normal trace from the shell trace space. The finite point criterion in [the matching notes](notes/shell-matching.md) applies at arbitrary spectral multiplicity.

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
  Mathlib.Topology.ContinuousMap.StoneWeierstrass Mathlib.Algebra.MvPolynomial.PDeriv \
  Mathlib.Tactic.Ring Mathlib.Tactic.LinearCombination
lake build
~~~
