# Single-measurement inverse obstacle scattering

We study whether the complex far field from one incident plane wave at a fixed wavenumber determines a smooth, sound-soft obstacle in three dimensions. The current focus is a strictly nested pair of coaxial obstacles under axial incidence. [AIM #054](https://github.com/MColbrook/AIM/blob/main/problems/054-single-wave-obstacle.md) · [Clopen OP-00559](https://clopen.solutions/OP-00559/) · [Left to Solve proposal #139165](https://github.com/lefttosolve2/open-math-agents/pull/139165)

| Location | Contents |
|---|---|
| [Mathematical notes](notes/uniqueness.md) | Exact shell matching criterion, the known oblique-incidence theorem, and the four-mode necessary condition for axial incidence with mirror symmetry. |
| [Lean roadmap](notes/lean-roadmap.md) | Implementation status, upstream declarations, and the PDE lemmas needed to finish the formalization. |
| [Numerical experiments](experiments/README.md) | Reproduction instructions and results from the Guo-initialized searches. |
| [Lean source](InverseScattering/) | The dimension arguments and the phase restriction for real incidence, with the PDE hypotheses explicit. |

The axial uniqueness statement remains unresolved. The next mathematical target is to use the [finite-dimensional trace test](notes/uniqueness.md#finite-dimensional-trace-test-for-a-resonant-shell) to rule out matching even when both parity eigenspaces have dimension at least two.

## Build the Lean code

~~~sh
lake exe cache get Mathlib.LinearAlgebra.Dimension.Finite \
  Mathlib.LinearAlgebra.Eigenspace.Basic Mathlib.Topology.Instances.Real.Lemmas
lake build
~~~
