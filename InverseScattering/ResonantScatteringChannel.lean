module

public import InverseScattering.RelativeScattering
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Finite-dimensional budgets for physical scattering channels -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [AddCommGroup E] [Module ℂ E]

/-- The overlap of a purely atomic space with its corrected time reverse
consists exactly of the shared atomic data that do not scatter. -/
theorem atomic_timeReverse_inf_eq
    {C : E →ₛₗ[starRingEnd ℂ] E} {S : Module.End ℂ E}
    {U Atoms Regular : Submodule ℂ E}
    (hC : Function.Involutive C)
    (hChannel : ∀ x, S (timeReverseScattering C S x) = C x)
    (hU : U ≤ Atoms) (hCU : U.map C ≤ Atoms) (hDisjoint : Disjoint Atoms Regular)
    (hRegular : ∀ x, S x - x ∈ Regular)
    (hConjRegular : ∀ x ∈ Regular, C x ∈ Regular) :
    U ⊓ U.map (timeReverseScattering C S) =
      (U ⊓ U.map C) ⊓ scatteringCoincidence S LinearMap.id := by
  ext x
  constructor
  · rintro ⟨hx, hxMap⟩
    obtain ⟨v, hv, rfl⟩ := Submodule.mem_map.mp hxMap
    have hreg : timeReverseScattering C S v - C v ∈ Regular := by
      change C (S v) - C v ∈ Regular
      rw [← map_sub]
      exact hConjRegular _ (hRegular v)
    have hatom : timeReverseScattering C S v - C v ∈ Atoms :=
      Atoms.sub_mem (hU hx) (hCU (Submodule.mem_map_of_mem hv))
    have heq : timeReverseScattering C S v = C v :=
      sub_eq_zero.mp ((Submodule.disjoint_def.mp hDisjoint) _ hatom hreg)
    refine ⟨⟨hx, ?_⟩, mem_scatteringCoincidence.mpr ?_⟩
    · exact Submodule.mem_map.mpr ⟨v, hv, heq.symm⟩
    · exact (hChannel v).trans heq.symm
  · rintro ⟨⟨hx, hxMap⟩, hFixed⟩
    obtain ⟨v, hv, rfl⟩ := Submodule.mem_map.mp hxMap
    have hcv : S (C v) = C v := mem_scatteringCoincidence.mp hFixed
    have hReverse : timeReverseScattering C S (C v) = v := by
      change C (S (C v)) = v
      rw [hcv, hC]
    have hvFixed := hChannel (C v)
    rw [hReverse, hC] at hvFixed
    refine ⟨hx, Submodule.mem_map.mpr ⟨v, hv, ?_⟩⟩
    change C (S v) = C v
    rw [hvFixed]

private theorem finrank_map_star_involutive
    (T : E →ₛₗ[starRingEnd ℂ] E) (hT : Function.Involutive T) (U : Submodule ℂ E) :
    Module.finrank ℂ (U.map T) = Module.finrank ℂ U := by
  let e : E ≃ₛₗ[starRingEnd ℂ] E := LinearEquiv.ofInvolutive T hT
  let q : U ≃ₛₗ[starRingEnd ℂ] (U.map T) := e.submoduleMap U
  have hr : Module.rank ℂ U = Module.rank ℂ (U.map T) :=
    rank_eq_of_equiv_equiv (starRingEnd ℂ) q.toAddEquiv star_involutive.bijective
      (fun c x => map_smulₛₗ q c x)
  exact congrArg Cardinal.toNat hr.symm

/-- A regular channel subspace that cannot contain a nonzero time-reversal
correction adds its full dimension to the traveling-incidence count. -/
theorem two_atomic_add_regular_finrank_le_coincidence_add_nonScattering
    {C : E →ₛₗ[starRingEnd ℂ] E} {S₁ S₂ : Module.End ℂ E}
    [Module.Finite ℂ (scatteringCoincidence S₁ S₂)]
    {U Atoms Regular N : Submodule ℂ E}
    (hC : Function.Involutive C)
    (h₁ : ∀ x, S₁ (timeReverseScattering C S₁ x) = C x)
    (h₂ : ∀ x, S₂ (timeReverseScattering C S₂ x) = C x)
    (hMatch : U ≤ scatteringCoincidence S₁ S₂)
    (hU : U ≤ Atoms) (hCU : U.map C ≤ Atoms) (hDisjoint : Disjoint Atoms Regular)
    (hRegular : ∀ x, S₁ x - x ∈ Regular)
    (hConjRegular : ∀ x ∈ Regular, C x ∈ Regular)
    (hN : N ≤ scatteringCoincidence S₁ S₂ ⊓ Regular)
    (hNoCorrection : ∀ x ∈ U, timeReverseScattering C S₁ x - C x ∈ N → S₁ x = x) :
    2 * Module.finrank ℂ U + Module.finrank ℂ N ≤
      Module.finrank ℂ (scatteringCoincidence S₁ S₂) +
      Module.finrank ℂ ((U ⊓ U.map C) ⊓ scatteringCoincidence S₁ LinearMap.id : Submodule ℂ E) := by
  let T := timeReverseScattering C S₁
  let M := scatteringCoincidence S₁ S₂
  let W := U ⊔ U.map T
  have hMap : U.map T ≤ scatteringCoincidence S₁ S₂ := by
    intro x hx
    obtain ⟨v, hv, rfl⟩ := Submodule.mem_map.mp hx
    exact timeReverseScattering_mem_coincidence h₁ h₂ (hMatch hv)
  let _ : Module.Finite ℂ U :=
    Module.Finite.of_injective (Submodule.inclusion hMatch) (Submodule.inclusion_injective hMatch)
  let _ : Module.Finite ℂ (U.map T) :=
    Module.Finite.of_injective (Submodule.inclusion hMap) (Submodule.inclusion_injective hMap)
  have hW : W ≤ M := sup_le hMatch hMap
  have hNM : N ≤ M := hN.trans inf_le_left
  let _ : Module.Finite ℂ W :=
    Module.Finite.of_injective (Submodule.inclusion hW) (Submodule.inclusion_injective hW)
  let _ : Module.Finite ℂ N :=
    Module.Finite.of_injective (Submodule.inclusion hNM) (Submodule.inclusion_injective hNM)
  have hWN : Disjoint W N := by
    refine Submodule.disjoint_def.mpr ?_
    intro w hw hwN
    obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hw
    obtain ⟨v, hv, rfl⟩ := Submodule.mem_map.mp hb
    have hdiff : T v - C v ∈ Regular := by
      change C (S₁ v) - C v ∈ Regular
      rw [← map_sub]
      exact hConjRegular _ (hRegular v)
    have hdecomp : a + T v = (a + C v) + (T v - C v) := by abel
    have hAtom : a + C v ∈ Atoms :=
      Atoms.add_mem (hU ha) (hCU (Submodule.mem_map_of_mem hv))
    have hReg : a + C v ∈ Regular := by
      have heq : (a + T v) - (T v - C v) = a + C v := by abel
      rw [← heq]
      exact Regular.sub_mem (hN hwN).2 hdiff
    have hzero := (Submodule.disjoint_def.mp hDisjoint) _ hAtom hReg
    rw [hdecomp, hzero, zero_add] at hwN ⊢
    change C (S₁ v) - C v = 0
    rw [hNoCorrection v hv hwN, sub_self]
  have hDim := Submodule.finrank_sup_add_finrank_inf_eq U (U.map T)
  have hDimMap := finrank_map_star_involutive T (timeReverseScattering_involutive hC h₁) U
  have hOverlap : U ⊓ U.map T = (U ⊓ U.map C) ⊓ scatteringCoincidence S₁ LinearMap.id :=
    atomic_timeReverse_inf_eq hC h₁ hU hCU hDisjoint hRegular hConjRegular
  rw [hDimMap, hOverlap, ← two_mul] at hDim
  have hDimN := Submodule.finrank_sup_add_finrank_inf_eq W N
  rw [hWN.eq_bot, finrank_bot, add_zero] at hDimN
  have hBound := Submodule.finrank_mono (sup_le hW hNM)
  change Module.finrank ℂ W + _ = _ at hDim
  change _ ≤ Module.finrank ℂ M + _
  omega

/-- Two copies of the matched atomic space consume dimensions except for
their shared non-scattering channels. -/
theorem two_atomic_finrank_le_coincidence_add_nonScattering
    {C : E →ₛₗ[starRingEnd ℂ] E} {S₁ S₂ : Module.End ℂ E}
    [Module.Finite ℂ (scatteringCoincidence S₁ S₂)]
    {U Atoms Regular : Submodule ℂ E}
    (hC : Function.Involutive C)
    (h₁ : ∀ x, S₁ (timeReverseScattering C S₁ x) = C x)
    (h₂ : ∀ x, S₂ (timeReverseScattering C S₂ x) = C x)
    (hMatch : U ≤ scatteringCoincidence S₁ S₂)
    (hU : U ≤ Atoms) (hCU : U.map C ≤ Atoms) (hDisjoint : Disjoint Atoms Regular)
    (hRegular : ∀ x, S₁ x - x ∈ Regular)
    (hConjRegular : ∀ x ∈ Regular, C x ∈ Regular) :
    2 * Module.finrank ℂ U ≤ Module.finrank ℂ (scatteringCoincidence S₁ S₂) +
      Module.finrank ℂ ((U ⊓ U.map C) ⊓ scatteringCoincidence S₁ LinearMap.id : Submodule ℂ E) := by
  simpa only [finrank_bot, add_zero] using
    two_atomic_add_regular_finrank_le_coincidence_add_nonScattering hC h₁ h₂ hMatch hU hCU
      hDisjoint hRegular hConjRegular (N := ⊥) bot_le fun x _ hx => by
        have hzero : timeReverseScattering C S₁ x - C x = 0 := by
          simpa only [Submodule.mem_bot] using hx
        exact hC.injective (sub_eq_zero.mp hzero)

/-- A standing atomic datum with a nonzero real scattering increment has
a regular time-reversal correction that scatters. The physical optical
identity supplies nonvanishing of the real increment at the atom. -/
theorem standingCorrection_ne_fixed
    {C : E →ₛₗ[starRingEnd ℂ] E} {S : Module.End ℂ E} {f : E}
    (hChannel : ∀ x, S (timeReverseScattering C S x) = C x)
    (hReal : C f = f) (hIncrement : (S f - f) + C (S f - f) ≠ 0) :
    S (timeReverseScattering C S f - f) ≠ timeReverseScattering C S f - f := by
  intro hFixed
  rw [map_sub, hChannel, hReal] at hFixed
  have hCorrection : timeReverseScattering C S f - f = C (S f - f) := by
    change C (S f) - f = C (S f - f)
    rw [map_sub, hReal]
  apply hIncrement
  rw [← hCorrection, ← hFixed, add_comm, sub_add_sub_cancel, sub_self]

/-- Every pre-existing regular non-scattering channel consumes an
additional dimension beyond a matching standing atom and its radiating
regular correction. -/
theorem regular_nonScattering_finrank_add_two_le_of_standing_match
    {C : E →ₛₗ[starRingEnd ℂ] E} {S₁ S₂ : Module.End ℂ E}
    [Module.Finite ℂ (scatteringCoincidence S₁ S₂)]
    {N Regular : Submodule ℂ E} {f : E}
    (hC : Function.Involutive C)
    (h₁ : ∀ x, S₁ (timeReverseScattering C S₁ x) = C x)
    (h₂ : ∀ x, S₂ (timeReverseScattering C S₂ x) = C x)
    (hRegular : ∀ x, S₁ x - x ∈ Regular)
    (hConjRegular : ∀ x ∈ Regular, C x ∈ Regular)
    (hN : N ≤ scatteringCoincidence S₁ S₂ ⊓ Regular)
    (hNSilent : N ≤ scatteringCoincidence S₁ LinearMap.id)
    (hf : f ∈ scatteringCoincidence S₁ S₂) (hAtom : f ∉ Regular)
    (hReal : C f = f) (hIncrement : (S₁ f - f) + C (S₁ f - f) ≠ 0) :
    Module.finrank ℂ N + 2 ≤ Module.finrank ℂ (scatteringCoincidence S₁ S₂) := by
  let M := scatteringCoincidence S₁ S₂
  let R := M ⊓ Regular
  let _ : Module.Finite ℂ R :=
    Module.Finite.of_injective (Submodule.inclusion inf_le_left)
      (Submodule.inclusion_injective inf_le_left)
  have hScat : S₁ f ≠ f := by
    intro h
    exact hIncrement (by rw [h, sub_self, map_zero, add_zero])
  have hCf : C f ∈ M := hReal.symm ▸ hf
  have hCorrection := timeReverseScattering_correction h₁ h₂ hRegular hConjRegular hf hCf hScat hC
  dsimp only at hCorrection
  rw [hReal] at hCorrection
  have hhR : timeReverseScattering C S₁ f - f ∈ R := ⟨hCorrection.1, hCorrection.2.1⟩
  have hhN : timeReverseScattering C S₁ f - f ∉ N := by
    intro hh
    exact standingCorrection_ne_fixed h₁ hReal hIncrement
      (mem_scatteringCoincidence.mp (hNSilent hh))
  have hNR : N < R := lt_of_le_of_ne hN (fun heq => hhN (heq.symm ▸ hhR))
  have hRM : R < M := lt_of_le_of_ne inf_le_left (fun heq =>
    hAtom (show f ∈ R from heq.symm ▸ hf).2)
  have hDim := Submodule.finrank_lt_finrank_of_lt hNR
  have hDim' := Submodule.finrank_lt_finrank_of_lt hRM
  change Module.finrank ℂ N + 2 ≤ Module.finrank ℂ M
  omega

end InverseScattering
