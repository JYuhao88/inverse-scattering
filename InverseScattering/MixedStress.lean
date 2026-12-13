module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Scalar rigidity in the mixed-stress argument

The PDE and the continuation of the line identity are separate inputs.
All Gram entries are real. The planar block uses the coordinates
(d + p, q; q, d - p), with axial entry a and mixed entries b,c. -/

public section

set_option autoImplicit false
namespace InverseScattering

/-- With the factor 2a left in place, the singular Gram condition gives
the circle equation without any division by the axial entry. -/
theorem mixed_stress_circle (a b c d p q : ℝ)
    (h : a * ((d + p) * (d - p) - q ^ 2) - b ^ 2 * (d - p) -
      c ^ 2 * (d + p) + 2 * b * c * q = 0) :
    (2 * a * p - b ^ 2 + c ^ 2) ^ 2 + (2 * a * q - 2 * b * c) ^ 2 =
      (2 * a * d - b ^ 2 - c ^ 2) ^ 2 := by
  linear_combination -4 * a * h

/-- Three samples including the zero displacement identify the center. -/
theorem mixed_stress_center (u v w z p q r s : ℝ) (hn : u * z - v * w ≠ 0)
    (h₁ : (p + u)^2 + (q + v)^2 = p^2 + q^2)
    (h₂ : (p + w)^2 + (q + z)^2 = p^2 + q^2)
    (h₃ : (r + u)^2 + (s + v)^2 = r^2 + s^2)
    (h₄ : (r + w)^2 + (s + z)^2 = r^2 + s^2) :
    p = r ∧ q = s := by
  have hp : (u*z - v*w) * (p-r) = 0 := by
    linear_combination (z/2)*h₁ - (v/2)*h₂ - (z/2)*h₃ + (v/2)*h₄
  have hq : (u*z - v*w) * (q-s) = 0 := by
    linear_combination -(w/2)*h₁ + (u/2)*h₂ + (w/2)*h₃ - (u/2)*h₄
  exact ⟨sub_eq_zero.mp ((mul_eq_zero.mp hp).resolve_left hn),
    sub_eq_zero.mp ((mul_eq_zero.mp hq).resolve_left hn)⟩

/-- Axial entries with equal Schur traces have at most two possible values. -/
theorem mixed_stress_axial (a b k m : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h : k - a - m / a = k - b - m / b) : a = b ∨ a * b = m := by
  have he : (a - b) * (a*b - m) = 0 := by
    field_simp at h
    linarith
  exact (mul_eq_zero.mp he).imp sub_eq_zero.mp sub_eq_zero.mp

/-- A positive rank-one stress cannot acquire a pole on a complete line. -/
theorem mixed_stress_line (f : ℝ → ℝ) (h : ℝ) (hp : 0 < f 0)
    (he : ∀ s : ℝ, (1 + h * s) * f s = f 0) : h = 0 := by
  by_contra hn
  have hx := he (-(h⁻¹))
  rw [mul_neg, mul_inv_cancel₀ hn, add_neg_cancel, zero_mul] at hx
  exact hp.ne hx

/-- A bounded affine scalar along a null translation has zero slope. -/
theorem mixed_stress_no_drift (a b C : ℝ) (hc : 0 ≤ C)
    (h : ∀ s : ℝ, a + s * b ≤ C) : b = 0 := by
  by_contra hn
  have hx := h ((2*C + 1 - a) / b)
  rw [div_mul_cancel₀ _ hn] at hx
  linarith

open scoped InnerProductSpace

/-- The differentiated constant-norm identity saturates the whole next
tensor budget once all preceding mixed jets vanish. Here w is the
order m-1 axial vector, u the order m+1 one, a = k^2, and r is the
sum of squared norms of the remaining ordered derivatives. -/
theorem axial_jet_saturation {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (u w : E) (a r : ℝ) (hr : 0 ≤ r)
    (hpair : ⟪w, u⟫_ℝ = -a * ‖w‖ ^ 2)
    (hbudget : ‖u‖ ^ 2 + r = a ^ 2 * ‖w‖ ^ 2) :
    u = -(a • w) ∧ r = 0 := by
  have h : ‖a • w + u‖ ^ 2 + r = 0 := by
    rw [norm_add_sq_real, real_inner_smul_left, norm_smul, Real.norm_eq_abs,
      mul_pow, sq_abs, hpair]
    linear_combination hbudget
  have hz : ‖a • w + u‖ ^ 2 = 0 := by nlinarith [sq_nonneg ‖a • w + u‖]
  have he : a • w + u = 0 := norm_eq_zero.mp (sq_eq_zero_iff.mp hz)
  exact ⟨eq_neg_of_add_eq_zero_right he, by linarith⟩

end InverseScattering
