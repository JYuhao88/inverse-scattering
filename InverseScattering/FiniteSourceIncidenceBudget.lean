module

public import InverseScattering.InterfaceSpectralBudget
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Radiation budget modulo finite-source amplitudes -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {K E Y M : Type*} [Field K] [AddCommGroup E] [Module K E]
  [AddCommGroup Y] [Module K Y] [AddCommGroup M] [Module K M]

/-- An incidence whose quotient radiation vanishes must itself vanish. -/
theorem injective_incidence_radiation_quotient
    (P : E →ₗ[K] Y) (I : M →ₗ[K] E) (F : Submodule K Y)
    (hI : ∀ v : M, P (I v) ∈ F → v = 0) :
    Function.Injective (F.mkQ.comp (P.comp I)) := by
  apply LinearMap.ker_eq_bot.mp
  rw [Submodule.eq_bot_iff]
  intro v hv
  apply hI
  rw [← F.ker_mkQ, LinearMap.mem_ker]
  exact hv

/-- Matching incidences are finite-dimensional, even when the space of all
angular data in which they were defined is infinite-dimensional. -/
theorem finite_matching_incidence_of_quotient_injective [Module.Finite K E]
    (P : E →ₗ[K] Y) (I : M →ₗ[K] E) (F : Submodule K Y)
    (hI : ∀ v : M, P (I v) ∈ F → v = 0) : Module.Finite K M := by
  apply Module.Finite.of_injective I
  intro v w h
  apply injective_incidence_radiation_quotient P I F hI
  simp only [LinearMap.comp_apply, h]

/-- In the radiation range, the finite-source directions and the incidence
directions consume disjoint parts of the rank. -/
theorem finrank_finite_source_add_incidence_le_radiatingRank [Module.Finite K E]
    (P : E →ₗ[K] Y) (I : M →ₗ[K] E) (F : Submodule K Y)
    (hI : ∀ v : M, P (I v) ∈ F → v = 0) :
    Module.finrank K (LinearMap.range P ⊓ F : Submodule K Y) + Module.finrank K M ≤
      Module.finrank K (LinearMap.range P) := by
  let S := LinearMap.range P
  let T := F.comap S.subtype
  let J : M →ₗ[K] S ⧸ T := T.mkQ.comp (P.rangeRestrict.comp I)
  have hJ : Function.Injective J := by
    apply LinearMap.ker_eq_bot.mp
    rw [Submodule.eq_bot_iff]
    intro v hv
    apply hI
    change P.rangeRestrict (I v) ∈ T
    rw [← T.ker_mkQ, LinearMap.mem_ker]
    exact hv
  have hT : Module.finrank K T =
      Module.finrank K (LinearMap.range P ⊓ F : Submodule K Y) := by
    rw [← Submodule.finrank_map_subtype_eq S T]
    exact congrArg (fun A : Submodule K Y => Module.finrank K A)
      (Submodule.map_comap_subtype S F)
  have hquot := T.finrank_quotient_add_finrank
  have hinc := J.finrank_le_finrank_of_injective hJ
  change _ + _ ≤ Module.finrank K S
  omega

/-- The shell dimensions used by nonradiating modes, finite-source radiation,
and matching incidences add without overlap. -/
theorem finrank_shell_ge_finite_source_incidence_budget [Module.Finite K E]
    (P : E →ₗ[K] Y) (I : M →ₗ[K] E) (F : Submodule K Y)
    (hI : ∀ v : M, P (I v) ∈ F → v = 0) :
    Module.finrank K (LinearMap.ker P) +
      Module.finrank K (LinearMap.range P ⊓ F : Submodule K Y) + Module.finrank K M ≤
        Module.finrank K E := by
  have h := finrank_finite_source_add_incidence_le_radiatingRank P I F hI
  have hr := P.finrank_range_add_finrank_ker
  omega

/-- The same incidence and finite-source dimensions enter the strict outer
spectral count once the split kernel injects into the shell radiation kernel. -/
theorem finrank_split_ge_finite_source_incidence_budget [Module.Finite K E]
    {V X : Type*} [AddCommGroup V] [Module K V] [Module.Finite K V]
    [AddCommGroup X] [Module K X] [Module.Finite K X]
    (L : V × E →ₗ[K] X) (P : E →ₗ[K] Y)
    (J : LinearMap.ker L →ₗ[K] LinearMap.ker P) (hJ : Function.Injective J)
    (I : M →ₗ[K] E) (F : Submodule K Y)
    (hI : ∀ v : M, P (I v) ∈ F → v = 0) :
    Module.finrank K V +
      Module.finrank K (LinearMap.range P ⊓ F : Submodule K Y) + Module.finrank K M ≤
        Module.finrank K X := by
  have h := finrank_finite_source_add_incidence_le_radiatingRank P I F hI
  have hs := finrank_split_add_radiatingRank_le L P J hJ
  omega

/-- At exact double multiplicity, two independent matching incidences exhaust
the shell. No nonradiating or nonzero finite-source direction survives. -/
theorem no_finite_source_defect_of_finrank_two [Module.Finite K E]
    (P : E →ₗ[K] Y) (I : M →ₗ[K] E) (F : Submodule K Y)
    (hI : ∀ v : M, P (I v) ∈ F → v = 0)
    (hE : Module.finrank K E = 2) (hM : 2 ≤ Module.finrank K M) :
    Function.Injective P ∧ (LinearMap.range P ⊓ F : Submodule K Y) = ⊥ ∧
      Function.Bijective I := by
  have h := finrank_shell_ge_finite_source_incidence_budget P I F hI
  let A : Submodule K Y := LinearMap.range P ⊓ F
  let j : A →ₗ[K] LinearMap.range P := Submodule.inclusion inf_le_left
  have : Module.Finite K A :=
    Module.Finite.of_injective j (Submodule.inclusion_injective _)
  have : Module.Finite K M := finite_matching_incidence_of_quotient_injective P I F hI
  have hKer : Module.finrank K (LinearMap.ker P) = 0 := by omega
  have hA : Module.finrank K (LinearMap.range P ⊓ F : Submodule K Y) = 0 := by omega
  have hEq : Module.finrank K M = Module.finrank K E := by omega
  have hInj : Function.Injective I := by
    intro v w hvw
    apply injective_incidence_radiation_quotient P I F hI
    simp only [LinearMap.comp_apply, hvw]
  exact ⟨LinearMap.ker_eq_bot.mp (Submodule.finrank_eq_zero.mp hKer),
    Submodule.finrank_eq_zero.mp hA,
    (LinearEquiv.ofInjectiveOfFinrankEq I hInj hEq).bijective⟩

end InverseScattering
