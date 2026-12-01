module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exact angular integrals for reciprocal point-source error certificates -/

public section

set_option autoImplicit false

namespace InverseScattering

open Set
open scoped Interval InnerProductSpace

/-- Splitting the squared transverse chord term leaves an affine lower
bound in the squared chord length, while retaining a strictly positive gap. -/
theorem pointSourceAngular_sq_lower {a C A t g β : ℝ}
    (hA : 0 < A) (ht : 0 ≤ t) (hg : 0 ≤ g) (hβ : β < 1)
    (hgap : g ≤ |a| + C * Real.sqrt t) :
    g ^ 2 / (1 + C ^ 2 / ((1 - β) * A)) + β * A * t ≤ a ^ 2 + A * t := by
  let b := (1 - β) * A
  have hb : 0 < b := mul_pos (sub_pos.mpr hβ) hA
  have hden : 0 < 1 + C ^ 2 / b := by positivity
  have hsq : g ^ 2 ≤ (|a| + C * Real.sqrt t) ^ 2 :=
    (sq_le_sq₀ hg (hg.trans hgap)).2 hgap
  have hcs : b * (|a| + C * Real.sqrt t) ^ 2 ≤
      (b + C ^ 2) * (a ^ 2 + b * t) := by
    calc
      _ ≤ b * (|a| + C * Real.sqrt t) ^ 2 + (C * |a| - b * Real.sqrt t) ^ 2 :=
        le_add_of_nonneg_right (sq_nonneg _)
      _ = _ := by
        nth_rw 3 [← Real.sq_sqrt ht]
        rw [← sq_abs a]
        ring
  have hcs' : g ^ 2 / (1 + C ^ 2 / b) ≤ a ^ 2 + b * t := by
    apply (div_le_iff₀ hden).2
    have hmul := (mul_le_mul_of_nonneg_left hsq hb.le).trans hcs
    have heq : (a ^ 2 + b * t) * (1 + C ^ 2 / b) = (b + C ^ 2) * (a ^ 2 + b * t) / b := by
      field_simp [hb.ne']
    rw [heq, le_div_iff₀ hb, mul_comm (g ^ 2)]
    exact hmul
  change g ^ 2 / (1 + C ^ 2 / b) + β * A * t ≤ a ^ 2 + A * t
  calc
    _ ≤ a ^ 2 + b * t + β * A * t := add_le_add_left hcs' _
    _ = _ := by dsimp only [b]; ring

/-- Exact inverse-square distance integral in the angular variable, whose
surface measure is `π dt` after azimuthal integration. -/
theorem pointSourceAngular_integral_inv {D b : ℝ} (hD : 0 < D) (hb : 0 < b) :
    Real.pi * (∫ t in (0 : ℝ)..4, (D + b * t)⁻¹) =
      Real.pi / b * Real.log (1 + 4 * b / D) := by
  have hu : D < D + b * 4 := lt_add_of_pos_right _ (by positivity)
  rw [intervalIntegral.integral_comp_add_mul (f := fun x : ℝ => x⁻¹) hb.ne' D,
    mul_zero, add_zero, smul_eq_mul, integral_inv_of_pos hD (hD.trans hu)]
  rw [show (D + b * 4) / D = 1 + 4 * b / D by field_simp [hD.ne'] ]
  ring

/-- Exact inverse-fourth-power distance integral, with the same angular
normalization as the logarithmic integral. -/
theorem pointSourceAngular_integral_inv_sq {D b : ℝ} (hD : 0 < D) (hb : 0 < b) :
    Real.pi * (∫ t in (0 : ℝ)..4, ((D + b * t) ^ 2)⁻¹) =
      4 * Real.pi / (D * (D + 4 * b)) := by
  have hu : D < D + b * 4 := lt_add_of_pos_right _ (by positivity)
  have hder : ∀ x ∈ uIcc D (D + b * 4),
      HasDerivAt (fun y : ℝ => -y⁻¹) (x ^ 2)⁻¹ x := by
    intro x hx
    rw [uIcc_of_le hu.le] at hx
    change HasDerivAt (-(fun y : ℝ => y⁻¹)) (x ^ 2)⁻¹ x
    simpa only [neg_neg] using (hasDerivAt_inv ((hD.trans_le hx.1).ne')).neg
  have hi : (∫ x in D..(D + b * 4), (x ^ 2)⁻¹) = -(D + b * 4)⁻¹ - (-D⁻¹) :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt hder
      ((continuousOn_id.pow 2).inv₀ (by
        rw [uIcc_of_le hu.le]
        exact fun x hx => pow_ne_zero _ (hD.trans_le hx.1).ne')).intervalIntegrable
  rw [intervalIntegral.integral_comp_add_mul (f := fun x : ℝ => (x ^ 2)⁻¹) hb.ne' D,
    mul_zero, add_zero, smul_eq_mul, hi, mul_comm b 4]
  field_simp [hD.ne', hb.ne', (by positivity : 0 < D + 4 * b).ne']
  ring

/-- The static part of the point-source multiplier gains one inverse
distance and depends on the observation radius rather than the source radius. -/
theorem pointSource_abs_real_multiplier_le {H : Type*}
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] {c x y : H} (hxy : x ≠ y) :
    |1 - ⟪y - c, y - x⟫_ℝ / ‖x - y‖ ^ 2| ≤ ‖x - c‖ / ‖x - y‖ := by
  have hpos : 0 < ‖x - y‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hxy)
  have heq : ‖x - y‖ ^ 2 - ⟪y - c, y - x⟫_ℝ = ⟪x - c, x - y⟫_ℝ := by
    rw [← real_inner_self_eq_norm_sq, show y - x = -(x - y) by abel, inner_neg_right,
      sub_neg_eq_add, ← inner_add_left]
    congr 1
    abel
  have hone : 1 - ⟪y - c, y - x⟫_ℝ / ‖x - y‖ ^ 2 =
      (‖x - y‖ ^ 2 - ⟪y - c, y - x⟫_ℝ) / ‖x - y‖ ^ 2 := by
    field_simp [hpos.ne']
  rw [hone, heq, abs_div, abs_of_pos (sq_pos_of_pos hpos)]
  calc
    _ ≤ (‖x - c‖ * ‖x - y‖) / ‖x - y‖ ^ 2 :=
      div_le_div_of_nonneg_right (abs_real_inner_le_norm _ _) (sq_nonneg _)
    _ = _ := by field_simp [hpos.ne']

end InverseScattering
