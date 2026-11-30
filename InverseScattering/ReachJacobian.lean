module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Normal Jacobian comparison from a lower curvature bound -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Each normal Jacobian factor stays positive before the reach bound. -/
theorem reachJacobian_factor_pos {r τ κ : ℝ}
    (hr : 0 ≤ r) (hrτ : r < τ) (hκ : -1 / τ ≤ κ) :
    0 < 1 + r * κ := by
  have hτ : 0 < τ := hr.trans_lt hrτ
  have hlo := mul_le_mul_of_nonneg_left hκ hr
  have hpos : 0 < 1 + r * (-1 / τ) := by
    rw [← mul_div_assoc, mul_neg, mul_one, neg_div, ← sub_eq_add_neg, sub_pos]
    exact (div_lt_iff₀ hτ).2 (by simpa using hrτ)
  linarith

/-- The pointwise factor comparison is sharp at curvature `-1/τ`. -/
theorem reachJacobian_factor_compare {s t τ κ : ℝ}
    (hs : 0 ≤ s) (hst : s ≤ t) (htτ : t < τ) (hκ : -1 / τ ≤ κ) :
    (τ - t) / (τ - s) * (1 + s * κ) ≤ 1 + t * κ := by
  have hτ : 0 < τ := (hs.trans hst).trans_lt htτ
  have hκ' := (div_le_iff₀ hτ).1 hκ
  rw [div_mul_eq_mul_div, div_le_iff₀ (sub_pos.mpr (hst.trans_lt htτ))]
  have hdiff : 0 ≤ (t - s) * (1 + κ * τ) :=
    mul_nonneg (sub_nonneg.mpr hst) (by linarith)
  nlinarith only [hdiff]

/-- Uniform two-factor normal Jacobian comparison throughout the collar.
Only a lower bound on each principal curvature is needed. -/
theorem reachJacobian_compare {s t δ τ κ₁ κ₂ : ℝ}
    (hs : 0 ≤ s) (hst : s ≤ t) (htδ : t ≤ δ) (hδτ : δ < τ)
    (hκ₁ : -1 / τ ≤ κ₁) (hκ₂ : -1 / τ ≤ κ₂) :
    0 < (1 + s * κ₁) * (1 + s * κ₂) ∧
    0 < (1 + t * κ₁) * (1 + t * κ₂) ∧
    (1 - δ / τ) ^ 2 * (1 + s * κ₁) * (1 + s * κ₂) ≤
      (1 + t * κ₁) * (1 + t * κ₂) := by
  have ht := hs.trans hst
  have htτ := htδ.trans_lt hδτ
  have hsτ := hst.trans_lt htτ
  have hτ := ht.trans_lt htτ
  have hq : 0 ≤ 1 - δ / τ :=
    (sub_pos.mpr ((div_lt_iff₀ hτ).2 (by simpa using hδτ))).le
  have hratio : 1 - δ / τ ≤ (τ - t) / (τ - s) := by
    rw [le_div_iff₀ (sub_pos.mpr hsτ)]
    calc
      (1 - δ / τ) * (τ - s) ≤ (1 - δ / τ) * τ :=
        mul_le_mul_of_nonneg_left (sub_le_self _ hs) hq
      _ = τ - δ := by rw [sub_mul, one_mul, div_mul_cancel₀ _ hτ.ne']
      _ ≤ τ - t := sub_le_sub_left htδ _
  have hs₁ := reachJacobian_factor_pos hs hsτ hκ₁
  have hs₂ := reachJacobian_factor_pos hs hsτ hκ₂
  have ht₁ := reachJacobian_factor_pos ht htτ hκ₁
  have ht₂ := reachJacobian_factor_pos ht htτ hκ₂
  have h₁ := (mul_le_mul_of_nonneg_right hratio hs₁.le).trans
    (reachJacobian_factor_compare hs hst htτ hκ₁)
  have h₂ := (mul_le_mul_of_nonneg_right hratio hs₂.le).trans
    (reachJacobian_factor_compare hs hst htτ hκ₂)
  refine ⟨mul_pos hs₁ hs₂, mul_pos ht₁ ht₂, ?_⟩
  calc
    _ = ((1 - δ / τ) * (1 + s * κ₁)) * ((1 - δ / τ) * (1 + s * κ₂)) := by ring
    _ ≤ _ := mul_le_mul h₁ h₂ (mul_nonneg hq hs₂.le) ht₁.le

/-- The normal-direction weighted Poincaré estimate and the Helmholtz
energy identity give the reach-width threshold for any positive mass. -/
theorem reachWidth_threshold {δ τ k mass energy : ℝ}
    (hδ : 0 ≤ δ) (hk : 0 ≤ k) (hmass : 0 < mass)
    (hEnergy : energy = k ^ 2 * mass)
    (hPoincare : 2 * (1 - δ / τ) ^ 2 * mass ≤ δ ^ 2 * energy) :
    Real.sqrt 2 * (1 - δ / τ) ≤ k * δ := by
  rw [hEnergy, ← mul_assoc] at hPoincare
  have hsq := le_of_mul_le_mul_right hPoincare hmass
  have hsqrt : (Real.sqrt 2) ^ 2 = (2 : ℝ) := Real.sq_sqrt (by norm_num)
  apply le_of_sq_le_sq _ (mul_nonneg hk hδ)
  rw [mul_pow, hsqrt, mul_pow]
  simpa only [mul_comm (k ^ 2) (δ ^ 2)] using hsq

end InverseScattering
