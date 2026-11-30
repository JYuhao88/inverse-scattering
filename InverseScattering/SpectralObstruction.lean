module

public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.LinearAlgebra.Eigenspace.Basic

/-!
# Finite-dimensional obstructions for the shell eigenproblem

This module states the linear-algebra conclusions with the PDE inputs exposed as
hypotheses. It does not define far-field data or assume any scattering theorem.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- An infinite family of shell modes cannot be linearly independent in a single
finite-dimensional eigenspace. -/
theorem no_independent_infinite_family
    {𝕜 E ι : Type*} [DivisionRing 𝕜] [AddCommGroup E] [Module 𝕜 E]
    [Module.Finite 𝕜 E] [Infinite ι] (modes : ι → E) :
    ¬ LinearIndependent 𝕜 modes :=
  Module.Finite.not_linearIndependent_of_infinite modes

/-- Two independent modes of one parity force that parity space to have dimension
at least two. Apply this to the even and odd eigenspaces separately. -/
theorem two_le_finrank_of_independent_pair
    {𝕜 E : Type*} [DivisionRing 𝕜] [AddCommGroup E] [Module 𝕜 E]
    [Module.Finite 𝕜 E] {modes : Fin 2 → E}
    (independent : LinearIndependent 𝕜 modes) :
    2 ≤ Module.finrank 𝕜 E := by
  simpa using independent.fintype_card_le_finrank

/-- Two independent even modes and two independent odd modes give a lower bound
of four in the ambient shell eigenspace. Reflection enters through its
eigenvalues, so there is no need to model reflection coordinates here. -/
theorem four_le_finrank_of_parity_pairs
    {𝕜 E : Type*} [Field 𝕜] [AddCommGroup E] [Module 𝕜 E]
    [Module.Finite 𝕜 E] (reflection : Module.End 𝕜 E)
    (parities_distinct : (1 : 𝕜) ≠ -1)
    {even odd : Fin 2 → E}
    (even_independent : LinearIndependent 𝕜 even)
    (odd_independent : LinearIndependent 𝕜 odd)
    (even_mem : ∀ i, even i ∈ reflection.eigenspace 1)
    (odd_mem : ∀ i, odd i ∈ reflection.eigenspace (-1)) :
    4 ≤ Module.finrank 𝕜 E := by
  have separated : Disjoint (reflection.eigenspace 1) (reflection.eigenspace (-1)) :=
    reflection.disjoint_genEigenspace parities_distinct 1 1
  have even_span : Submodule.span 𝕜 (Set.range even) ≤ reflection.eigenspace 1 :=
    Submodule.span_le.mpr (Set.range_subset_iff.mpr even_mem)
  have odd_span : Submodule.span 𝕜 (Set.range odd) ≤ reflection.eigenspace (-1) :=
    Submodule.span_le.mpr (Set.range_subset_iff.mpr odd_mem)
  have independent := even_independent.sum_type odd_independent
    (separated.mono even_span odd_span)
  simpa using independent.fintype_card_le_finrank

end InverseScattering
