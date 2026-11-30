module

public import Mathlib.LinearAlgebra.Dual.Lemmas

/-! # Separating a target row from finitely many nuisance rows -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- A target linear functional lies outside the span of finitely many nuisance
functionals exactly when a single vector annihilates every nuisance functional
and takes the normalized value one under the target. The test space itself
may be infinite-dimensional. -/
theorem not_mem_span_iff_exists_localized_test
    {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V] [Finite ι]
    (nuisance : ι → V →ₗ[K] K) (target : V →ₗ[K] K) :
    target ∉ Submodule.span K (Set.range nuisance) ↔
      ∃ v : V, (∀ i, nuisance i v = 0) ∧ target v = 1 := by
  constructor
  · intro h
    have hv : ∃ v : V, v ∈ (⨅ i, LinearMap.ker (nuisance i)) ∧ target v ≠ 0 := by
      by_contra! hv
      apply h (mem_span_of_iInf_ker_le_ker ?_)
      intro v hmem
      exact LinearMap.mem_ker.mpr (hv v hmem)
    obtain ⟨v, hv, hval⟩ := hv
    refine ⟨(target v)⁻¹ • v, ?_, ?_⟩
    · intro i
      have hi := LinearMap.mem_ker.mp ((Submodule.mem_iInf _).mp hv i)
      simp [hi]
    · simp [hval]
  · rintro ⟨v, hv, hval⟩ hmem
    let ev : (V →ₗ[K] K) →ₗ[K] K := LinearMap.applyₗ v
    have hle : Submodule.span K (Set.range nuisance) ≤ LinearMap.ker ev := by
      apply Submodule.span_le.mpr
      rintro _ ⟨i, rfl⟩
      exact LinearMap.mem_ker.mpr (hv i)
    have hzero : target v = 0 := LinearMap.mem_ker.mp (hle hmem)
    exact zero_ne_one (hzero.symm.trans hval)

end InverseScattering
