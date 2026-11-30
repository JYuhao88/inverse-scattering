module

public import InverseScattering.RelativeScattering
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Exact-double saturation of regular matching incidences -/

public section

open Set
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- A matched representative of a nonzero atomic class complements the
regular matching data when the ambient quotient has dimension one. -/
theorem inf_sup_span_atom_of_quotient_finrank_one
    {K E : Type*} [Field K] [AddCommGroup E] [Module K E]
    {M Regular : Submodule K E} {f : E}
    (hQuot : Module.finrank K (E ⧸ Regular) = 1)
    (hf : f ∈ M) (hAtomic : f ∉ Regular) :
    (M ⊓ Regular) ⊔ K ∙ f = M ∧ Disjoint (M ⊓ Regular) (K ∙ f) := by
  have hAtom : Regular.mkQ f ≠ 0 := by
    intro h
    apply hAtomic
    rw [← Submodule.ker_mkQ Regular, LinearMap.mem_ker]
    exact h
  have hSpan : K ∙ f ≤ M := Submodule.span_le.mpr (Set.singleton_subset_iff.mpr hf)
  refine ⟨le_antisymm (sup_le inf_le_left hSpan) ?_, ?_⟩
  · intro x hx
    obtain ⟨a, ha⟩ := exists_smul_eq_of_finrank_eq_one hQuot hAtom (Regular.mkQ x)
    have hReg : x - a • f ∈ Regular := by
      rw [← Submodule.ker_mkQ Regular, LinearMap.mem_ker, map_sub, map_smul, ha, sub_self]
    exact Submodule.mem_sup.mpr
      ⟨x - a • f, ⟨M.sub_mem hx (M.smul_mem a hf), hReg⟩, a • f,
        (K ∙ f).smul_mem a (Submodule.mem_span_singleton_self f), sub_add_cancel _ _⟩
  · refine Submodule.disjoint_def.mpr ?_
    intro x hx hfx
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hfx
    by_cases ha : a = 0
    · simp [ha]
    · exact (hAtomic ((Regular.smul_mem_iff ha).mp hx.2)).elim

/-- The regular matching densities lose exactly one dimension to the
nonzero matched atomic class. -/
theorem finrank_regularMatch_add_one
    {K E : Type*} [Field K] [AddCommGroup E] [Module K E]
    {M Regular : Submodule K E} [Module.Finite K M] {f : E}
    (hQuot : Module.finrank K (E ⧸ Regular) = 1)
    (hf : f ∈ M) (hAtomic : f ∉ Regular) :
    Module.finrank K (M ⊓ Regular : Submodule K E) + 1 = Module.finrank K M := by
  obtain ⟨hSup, hDis⟩ := inf_sup_span_atom_of_quotient_finrank_one hQuot hf hAtomic
  have hf₀ : f ≠ 0 := fun h => hAtomic (h ▸ Regular.zero_mem)
  let _ : Module.Finite K (M ⊓ Regular : Submodule K E) :=
    Module.Finite.of_injective (Submodule.inclusion inf_le_left)
      (Submodule.inclusion_injective inf_le_left)
  have hDim := Submodule.finrank_sup_add_finrank_inf_eq (M ⊓ Regular) (K ∙ f)
  rw [hSup, hDis.eq_bot, finrank_bot, add_zero, finrank_span_singleton hf₀] at hDim
  exact hDim.symm

/-- Given a nonzero regular matching density, it spans all such densities
exactly when the full sector matching space has dimension two. -/
theorem regularMatch_eq_span_iff_finrank_two
    {K E : Type*} [Field K] [AddCommGroup E] [Module K E]
    {M Regular : Submodule K E} [Module.Finite K M] {f h : E}
    (hQuot : Module.finrank K (E ⧸ Regular) = 1)
    (hf : f ∈ M) (hAtomic : f ∉ Regular)
    (hhM : h ∈ M) (hhReg : h ∈ Regular) (hh₀ : h ≠ 0) :
    (M ⊓ Regular = K ∙ h) ↔ Module.finrank K M = 2 := by
  have hDim := finrank_regularMatch_add_one hQuot hf hAtomic
  constructor
  · intro hSpan
    rw [hSpan, finrank_span_singleton hh₀] at hDim
    exact hDim.symm
  · intro hTwo
    have hh : h ∈ M ⊓ Regular := ⟨hhM, hhReg⟩
    rw [hTwo] at hDim
    exact eq_span_singleton_of_mem_of_finrank_eq_one (Nat.add_right_cancel hDim) hh hh₀

variable {E : Type*} [AddCommGroup E] [Module ℂ E]

/-- An additive correction to the time reverse spans the regular
sector whenever it is nonzero and the matched sector has dimension two. -/
theorem regularMatch_eq_span_of_reversal_eq_add
    {T : E →ₛₗ[starRingEnd ℂ] E} {M Regular : Submodule ℂ E} {f h : E}
    (hQuot : Module.finrank ℂ (E ⧸ Regular) = 1)
    (hTwo : Module.finrank ℂ M = 2)
    (hf : f ∈ M) (hAtomic : f ∉ Regular)
    (hTf : T f ∈ M) (hAdd : T f = f + h)
    (hhReg : h ∈ Regular) (hh₀ : h ≠ 0) :
    M ⊓ Regular = ℂ ∙ h := by
  let _ : Module.Finite ℂ M := Module.finite_of_finrank_pos (by rw [hTwo]; decide)
  have hhM := M.sub_mem hTf hf
  rw [hAdd, add_sub_cancel_left] at hhM
  exact (regularMatch_eq_span_iff_finrank_two hQuot hf hAtomic hhM hhReg hh₀).mpr hTwo


/-- The corrected time reverse of a real matched atomic datum spans all
regular common incidences in a sector of exact complex dimension two. -/
theorem regularMatch_eq_span_timeReverse_correction_of_finrank_two
    {C : E →ₛₗ[starRingEnd ℂ] E} {S₁ S₂ : Module.End ℂ E}
    {Regular : Submodule ℂ E} {f : E}
    (hC : Function.Involutive C)
    (h₁ : ∀ x, S₁ (timeReverseScattering C S₁ x) = C x)
    (h₂ : ∀ x, S₂ (timeReverseScattering C S₂ x) = C x)
    (hRegular : ∀ x, S₁ x - x ∈ Regular)
    (hConjRegular : ∀ x ∈ Regular, C x ∈ Regular)
    (hQuot : Module.finrank ℂ (E ⧸ Regular) = 1)
    (hTwo : Module.finrank ℂ (scatteringCoincidence S₁ S₂) = 2)
    (hf : f ∈ scatteringCoincidence S₁ S₂) (hAtomic : f ∉ Regular)
    (hReal : C f = f) (hScat : S₁ f ≠ f) :
    scatteringCoincidence S₁ S₂ ⊓ Regular = ℂ ∙ (timeReverseScattering C S₁ f - f) := by
  let _ : Module.Finite ℂ (scatteringCoincidence S₁ S₂) :=
    Module.finite_of_finrank_pos (by rw [hTwo]; decide)
  have hCf : C f ∈ scatteringCoincidence S₁ S₂ := hReal.symm ▸ hf
  have hCorrection := timeReverseScattering_correction h₁ h₂ hRegular hConjRegular
    hf hCf hScat hC
  dsimp only at hCorrection
  rw [hReal] at hCorrection
  exact (regularMatch_eq_span_iff_finrank_two hQuot hf hAtomic
    hCorrection.1 hCorrection.2.1 hCorrection.2.2).mpr hTwo

end InverseScattering
