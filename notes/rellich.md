# Exterior Rellich in dimension three

Let \(w=u-v\) be the difference of two classical fields with the same complete far field and the same positive wavenumber. Choose \(R\geq 0\) so the whole region \(|x|>R\) is in the common exterior. The goal is to prove that \(w\) vanishes on the unbounded connected component of that exterior.

## Surface decay and the projected equation

[SphericalDecay](../InverseScattering/SphericalDecay.lean) uses Mathlib's polar-coordinate measure on \(S^2\). Dilating that measure to radius \(r\) and multiplying by \(r^2\) gives surface area. Consequently,

\[
\int_{|x|=r}|w(x)|^2\,dS(x)
=\int_{S^2}|r w(r\omega)|^2\,dS(\omega)\longrightarrow 0.
\]

The convergence follows from uniform angular decay, and Cauchy–Schwarz gives decay of each fixed continuous test moment of \(r w(r\omega)\). [RadialProjection](../InverseScattering/RadialProjection.lean) differentiates the corresponding unnormalized moment \(M_P(r)\) twice by differentiating \(w(r\omega)\) under the integral. Compactness of \(S^2\) supplies local uniform bounds.

The weight matters because the sphere has area \(4\pi r^2\). For instance \(w(x)=e^{ik|x|}/|x|\) decays uniformly to zero on large spheres, yet its squared surface norm is \(4\pi\). Equality of the complex amplitudes gives the stronger uniform limit \(r w(r\omega)\to0\). The Lean theorem `sphereL2_tendsto_zero_of_exterior_uniform_weighted_decay` takes the square root of the surface integral to obtain the norm limit; only exterior continuity is needed.

For a multi-index \(d\), let \(P_d(x)=\prod_i x_i^{d_i}\) and \(n=\sum_i d_i\). The projected equation is

\[
r^2 M_{P_d}''+2rM_{P_d}'+(k^2r^2-n(n+1))M_{P_d}
+\sum_{i:d_i\ge 2}d_i(d_i-1)M_{P_{d-2e_i}}=0.
\]

The polar Laplacian and angular integration by parts give the projected equation. Put \(L_{ij}=x_i\partial_j-x_j\partial_i\). In dimension three,

\[
|x|^2\Delta=(x\cdot\nabla)^2+x\cdot\nabla+\sum_{i<j}L_{ij}^2 .
\]

Each \(L_{ij}\) is skew-adjoint on the sphere. Differentiate preservation of surface measure by the corresponding rotation to obtain this fact, and apply it twice to transfer \(L_{ij}^2\) from the field to the test. On a homogeneous monomial, the two Euler-operator terms contribute \(n(n+1)P_d\). The Euclidean Laplacian of that monomial gives the lower-degree sum. This route uses Mathlib's polar measure and avoids a separate theory of spherical harmonics. [Schweizer's Rellich notes](https://analysis.mathematik.tu-dortmund.de/storages/analysis-mathematik/r/dokumente/Kurzskripte/Rellich-Lemma-20260316.pdf) use harmonic modes.

## From moments to equality of fields

The normalized moments \(v_d=rM_{P_d}\) satisfy a coupled radial system. Strong induction on total degree removes the forcing terms. Each remaining equation is \(v_d''+(k^2-n(n+1)/r^2)v_d=0\). [RellichCore](../InverseScattering/RellichCore.lean) proves that a decaying mode is zero at every \(r>R\), including radii before the decay estimates apply. For a real mode and \(a=n(n+1)\), the energy \(e^{-a/(kr)}((v')^2+k^2v^2)\) is nonnegative, nondecreasing and tends to zero. Apply the result to both real components. [PolynomialRellich](../InverseScattering/PolynomialRellich.lean) supplies the degree induction and [SphericalModes](../InverseScattering/SphericalModes.lean) uses Stone–Weierstrass to recover the pointwise field from its monomial moments.

[Helmholtz](../InverseScattering/Helmholtz.lean) uses the Mathlib Laplacian. [SphereSymmetry](../InverseScattering/SphereSymmetry.lean) proves angular integration by parts via the flow of a skew-adjoint operator and invariance of the sphere measure. [HelmholtzProjection](../InverseScattering/HelmholtzProjection.lean) projects the equation against smooth tests. [MonomialCalculus](../InverseScattering/MonomialCalculus.lean) computes the angular Laplacian of each monomial.

[ExteriorRellich](../InverseScattering/ExteriorRellich.lean) checks the composition through equality on the connected common exterior. It derives the same projection on positive annuli around any center in a local ball. If a field is zero near that center, all moments have zero data at a small positive radius. The local radial initial-value theorem extends vanishing to the entire ball, and [BallContinuation](../InverseScattering/BallContinuation.lean) propagates it through the connected open region. The public theorem `eqOn_zero_of_surfaceDecay_on_connected_exterior` takes the exterior equation and the squared surface mass limit directly. Its proof uses a representative that agrees with the field outside a ball and is zero inside the closed ball and concentration of surface measure on each sphere. Applying it to the field difference yields `eqOn_of_same_physicalFarField`.

## Proof workflow

Danus provides a persistent dependency graph and separate worker and reviewer agents for mathematical proof search. Its correctness verdict comes from a fresh Codex judge. For these Lean tasks, use the repository imports as the dependency graph, split work at explicit theorem statements, and run the Lean build and axiom checks on the integrated code. The [bounded Danus pilot](proof-search.md) now records two model-reviewed facts on the axial trace problem and an independent Lean counterexample to a proposed shortcut. [Danus Codex branch](https://github.com/frenzymath/Danus/tree/codex) · [Trust model](https://github.com/frenzymath/Danus/blob/codex/docs/security-and-trust.md)
