module

public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Positive clearance and the quadratic trace obstruction at nodal contacts -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- A nonempty compact set of positive critical values has a least positive
value, independently of the stratification used to obtain compactness. -/
theorem exists_pos_min_contact_value {K : Set ℝ} (hK : IsCompact K)
    (hKne : K.Nonempty) (hKpos : ∀ r ∈ K, 0 < r) :
    ∃ gap ∈ K, 0 < gap ∧ ∀ r ∈ K, gap ≤ r := by
  obtain ⟨gap, hgap, hmin⟩ := hK.exists_isMinOn hKne continuous_id.continuousOn
  exact ⟨gap, hgap, hKpos gap hgap, fun r hr => isMinOn_iff.mp hmin r hr⟩

/-- For a finite set of critical values, zero and negative values can
be discarded before extracting the least positive one. -/
theorem exists_pos_min_of_finite_contact_values {K : Set ℝ} (hK : K.Finite)
    (hPositive : (K ∩ Ioi 0).Nonempty) :
    ∃ gap ∈ K, 0 < gap ∧ ∀ r ∈ K, 0 < r → gap ≤ r := by
  obtain ⟨gap, hgap, hpos, hmin⟩ := exists_pos_min_contact_value
    (hK.inter_of_left _).isCompact hPositive (fun _ hr => hr.2)
  exact ⟨gap, hgap.1, hpos, fun r hr hp => hmin r ⟨hr, hp⟩⟩

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The normed-space Taylor estimate with the sharp coefficient one half.
The derivative functions suffice without a continuity assumption on the
second derivative or completeness of the target space. -/
theorem norm_sub_firstJet_le_quadratic
    {W V A : ℝ → E} {t C : ℝ} (ht : 0 ≤ t)
    (hW : ∀ s ∈ Icc 0 t, HasDerivAt W (V s) s)
    (hV : ∀ s ∈ Icc 0 t, HasDerivAt V (A s) s)
    (hA : ∀ s ∈ Icc 0 t, ‖A s‖ ≤ C) :
    ‖W t - W 0 - t • V 0‖ ≤ C * t ^ 2 / 2 := by
  have h0 : (0 : ℝ) ∈ Icc 0 t := ⟨le_rfl, ht⟩
  let R : ℝ → E := fun s => W s - W 0 - s • V 0
  have hR : ∀ s ∈ Icc 0 t, HasDerivAt R (V s - V 0) s := by
    intro s hs
    have hEq : R = (fun r => W r - W 0) - (fun r : ℝ => r • V 0) := by
      funext r
      simp only [R, Pi.sub_apply]
    rw [hEq]
    simpa only [one_smul] using ((hW s hs).sub_const (W 0)).sub
      ((hasDerivAt_id' s).smul_const (V 0))
  let B : ℝ → ℝ := fun s => C * s ^ 2 / 2
  have hB (s : ℝ) : HasDerivAt B (C * s) s := by
    convert ((hasDerivAt_pow 2 s).const_mul C).div_const 2 using 1
    ring
  have hR0 : ‖R 0‖ ≤ B 0 := by simp [R, B]
  change ‖R t‖ ≤ B t
  refine image_norm_le_of_norm_deriv_right_le_deriv_boundary
    (fun s hs => (hR s hs).continuousAt.continuousWithinAt)
    (fun s hs => (hR s (Ico_subset_Icc_self hs)).hasDerivWithinAt)
    hR0 hB ?_ ⟨ht, le_rfl⟩
  intro s hs
  have hLip := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun r hr => (hV r hr).hasDerivWithinAt) hA (convex_Icc 0 t) h0
    (Ico_subset_Icc_self hs)
  simpa only [sub_zero, Real.norm_eq_abs, abs_of_nonneg hs.1] using hLip

/-- A renormalized zero at offset `t` with vanishing first derivative at
the reference wall forces its reference value to be quadratically small. -/
theorem normalTrace_norm_le_of_renormalized_zero
    {W V A : ℝ → E} {t C : ℝ} (ht : 0 ≤ t)
    (hW : ∀ s ∈ Icc 0 t, HasDerivAt W (V s) s)
    (hV : ∀ s ∈ Icc 0 t, HasDerivAt V (A s) s)
    (hA : ∀ s ∈ Icc 0 t, ‖A s‖ ≤ C)
    (hZero : W t = 0) (hStationary : V 0 = 0) :
    ‖W 0‖ ≤ C * t ^ 2 / 2 := by
  simpa only [hZero, hStationary, smul_zero, sub_zero, zero_sub, norm_neg] using
    norm_sub_firstJet_le_quadratic ht hW hV hA

/-- In a function space where tangential derivative evaluation is bounded,
the same quadratic estimate controls each such evaluated jet. -/
theorem normalTrace_observation_le_of_renormalized_zero
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (L : E →L[ℝ] F) {W V A : ℝ → E} {t C : ℝ} (ht : 0 ≤ t)
    (hW : ∀ s ∈ Icc 0 t, HasDerivAt W (V s) s)
    (hV : ∀ s ∈ Icc 0 t, HasDerivAt V (A s) s)
    (hA : ∀ s ∈ Icc 0 t, ‖A s‖ ≤ C)
    (hZero : W t = 0) (hStationary : V 0 = 0) :
    ‖L (W 0)‖ ≤ ‖L‖ * (C * t ^ 2 / 2) :=
  (L.le_opNorm (W 0)).trans
    (mul_le_mul_of_nonneg_left
      (normalTrace_norm_le_of_renormalized_zero ht hW hV hA hZero hStationary) (norm_nonneg L))

/-- If every possible contact label is a positive compact critical value,
any family of offsets satisfying the quadratic obstruction shares a
positive lower bound. -/
theorem exists_uniform_nodalContact_clearance
    {K : Set ℝ} {C : ℝ} (hK : IsCompact K) (hKne : K.Nonempty)
    (hKpos : ∀ r ∈ K, 0 < r) (hC : 0 < C) :
    ∃ gap ∈ K, 0 < Real.sqrt (2 * gap / C) ∧
      ∀ r ∈ K, ∀ t : ℝ, 0 ≤ t → r ≤ C * t ^ 2 / 2 → Real.sqrt (2 * gap / C) ≤ t := by
  obtain ⟨gap, hgap, hgapPos, hmin⟩ := exists_pos_min_contact_value hK hKne hKpos
  have hRatio : 0 < 2 * gap / C := div_pos (by linarith) hC
  refine ⟨gap, hgap, Real.sqrt_pos_of_pos hRatio, ?_⟩
  intro r hr t ht hTrace
  apply le_of_sq_le_sq _ ht
  rw [Real.sq_sqrt hRatio.le, div_le_iff₀ hC]
  linarith only [hTrace, hmin r hr]

end InverseScattering
