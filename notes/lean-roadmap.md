# Lean 4 formalization plan

The checked module starts at the linear-algebra step. Its hypotheses explicitly provide a finite-dimensional eigenspace and an independent family. The physical definitions and PDE results are separate mathematical obligations.

| Obligation | Reference and status |
|---|---|
| Finite-dimensionality of the real shell eigenspace | [EllipticPDE](https://github.com/alejandro-soto-franco/EllipticPDE/blob/main/lean/EllipticPdes/Spectrum/Multiplicity.lean) proves the result for the nonzero eigenvalue \(\mu=1/k^2\) of the Dirichlet solution operator. Bridge classical vanishing smooth traces to \(H^1_0\), and identify the weak eigenproblem with the resolvent eigenspace. |
| Dimension obstructions once independence is given | [Local Lean module](../InverseScattering/SpectralObstruction.lean) uses Mathlib's finite-dimensional linear algebra. |
| Phase restriction for real standing-wave incidence | [Local Lean module](../InverseScattering/StandingWave.lean) derives a real-valued field from a linear dependence of its real and imaginary parts and a nonzero real limiting value. Unique continuation, the asymptotics along a ray, and outgoing uniqueness supply the remaining PDE steps. |
| Boundary witness and radial determinant | [TraceWitness](../InverseScattering/TraceWitness.lean) verifies the orthogonal trace test and residual bound. [SphericalShell](../InverseScattering/SphericalShell.lean) verifies that the first two radial determinants cannot both vanish at distinct radii. The link from those lemmas to the exterior PDE uses the separation of variables and Green identities in the [boundary witness notes](trace-witness.md). |
| Unique continuation | [Mathlib's analytic identity principle](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/Analysis/Analytic/Uniqueness.lean) and the [Tau Ceti PDE roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PDE/README.md) are useful. The harmonic lift \(u(x)e^{kt}\) reduces the constant-coefficient step to real analyticity for harmonic functions in four dimensions. No importable end-to-end Helmholtz continuation theorem was identified. |
| Matching traces and weak gluing | Define the smooth interface and shared normal, then prove the cancellation of the interface terms. For the dimension argument alone, only restriction to the shell and the zero Dirichlet trace are needed. |
| Far field, outgoing uniqueness, Rellich's lemma | No complete publicly importable Lean implementation was identified. [Schweizer's Rellich notes](https://analysis.mathematik.tu-dortmund.de/storages/analysis-mathematik/r/dokumente/Kurzskripte/Rellich-Lemma-20260316.pdf) give a route without requiring Bessel-function asymptotics. This is separate from the Rellich–Kondrachov compactness already available in EllipticPDE. |

The project pins Lean and Mathlib v4.35.0, matching EllipticPDE's public configuration. EllipticPDE is a reference until the shell bridge is implemented.
