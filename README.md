# Single-measurement inverse obstacle scattering

We study whether the complex far field from one incident plane wave at a fixed wavenumber determines a smooth, sound-soft obstacle in three dimensions. The current focus is a strictly nested pair of coaxial obstacles under axial incidence. [AIM #054](https://github.com/MColbrook/AIM/blob/main/problems/054-single-wave-obstacle.md) · [Clopen OP-00559](https://clopen.solutions/OP-00559/) · [Left to Solve proposal #139165](https://github.com/lefttosolve2/open-math-agents/pull/139165)

The catalogue statement used here is problem 054 in AIM Open Applied Problems. Clopen imported it from AIM. Menahem Max Schiffer proved the all-incidences theorem around 1960, and Lax and Phillips reported it in their 1967 book. Colton and Sleeman proved a one-wave result with a size restriction in 1983. The 2018 survey explicitly records the general one-wave question as open. These sources do not identify its original proposer. [Schiffer biography](https://www.amacad.org/person/menahem-max-schiffer) · [1983 paper](https://doi.org/10.1093/imamat/31.3.253) · [2018 survey, §2](https://num.math.uni-goettingen.de/kress/looking-back.pdf)

| Location | Contents |
|---|---|
| [Mathematical notes](notes/uniqueness.md) | Exact shell matching criterion, the known oblique-incidence theorem, and the four-mode necessary condition for axial incidence with mirror symmetry. |
| [Boundary witnesses](notes/trace-witness.md) | Fredholm and far-field characterization of detecting tests, a residual bound, and an explicit witness for concentric spheres. |
| [Lean roadmap](notes/lean-roadmap.md) | Implementation status, upstream declarations, and the PDE lemmas needed to finish the formalization. |
| [Numerical experiments](experiments/README.md) | Reproduction instructions and results from the Guo-initialized searches. |
| [Lean source](InverseScattering/) | The dimension arguments and the phase restriction for real incidence, with the PDE hypotheses explicit. |

The axial uniqueness statement remains unresolved. [Boundary witnesses](notes/trace-witness.md) proves separation for concentric spheres. For general geometry, the next mathematical target is to construct a shell-solvable boundary value whose outgoing field has nonzero far field in the reverse incidence direction, even when both parity eigenspaces have dimension at least two.

## Build the Lean code

~~~sh
lake exe cache get Mathlib.LinearAlgebra.Dimension.Finite \
  Mathlib.LinearAlgebra.Eigenspace.Basic Mathlib.Topology.Instances.Real.Lemmas \
  Mathlib.Analysis.InnerProductSpace.Projection.Submodule Mathlib.Tactic.Ring
lake build
~~~
