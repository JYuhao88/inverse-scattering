module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two polar receivers and coherent axial inputs -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The two receiver powers split into the even and odd standing channels. -/
theorem polarReceiver_energy_identity (a b x y : ℂ) :
    2 * (‖a * x + b * y‖ ^ 2 + ‖b * x + a * y‖ ^ 2) =
      ‖a + b‖ ^ 2 * ‖x + y‖ ^ 2 + ‖a - b‖ ^ 2 * ‖x - y‖ ^ 2 := by
  simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.add_re,
    Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im]
  ring

private theorem polar_parallelogram (x y : ℂ) :
    ‖x + y‖ ^ 2 + ‖x - y‖ ^ 2 = 2 * (‖x‖ ^ 2 + ‖y‖ ^ 2) := by
  simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.add_re,
    Complex.add_im, Complex.sub_re, Complex.sub_im]
  ring

/-- Lower bounds on both standing-channel moduli give a uniform coherent gap. -/
theorem polarReceiver_coherent_gap {m : ℝ} (hm : 0 ≤ m) {a b : ℂ}
    (hplus : m ≤ ‖a + b‖) (hminus : m ≤ ‖a - b‖) (x y : ℂ) :
    m ^ 2 * (‖x‖ ^ 2 + ‖y‖ ^ 2) ≤
      ‖a * x + b * y‖ ^ 2 + ‖b * x + a * y‖ ^ 2 := by
  have hp := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hm hplus 2)
    (sq_nonneg ‖x + y‖)
  have hn := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hm hminus 2)
    (sq_nonneg ‖x - y‖)
  have h := add_le_add hp hn
  rw [← mul_add, polar_parallelogram, ← polarReceiver_energy_identity] at h
  linarith only [h]

/-- A common signed margin on the two standing-channel powers gives a total-power
gap between the receiver pairs for every coherent input. -/
theorem polarReceiver_power_gap {m : ℝ} {a b c d : ℂ}
    (hplus : ‖c + d‖ ^ 2 + m ≤ ‖a + b‖ ^ 2)
    (hminus : ‖c - d‖ ^ 2 + m ≤ ‖a - b‖ ^ 2) (x y : ℂ) :
    (‖c * x + d * y‖ ^ 2 + ‖d * x + c * y‖ ^ 2) +
      m * (‖x‖ ^ 2 + ‖y‖ ^ 2) ≤
        ‖a * x + b * y‖ ^ 2 + ‖b * x + a * y‖ ^ 2 := by
  have hp := mul_le_mul_of_nonneg_right hplus (sq_nonneg ‖x + y‖)
  have hn := mul_le_mul_of_nonneg_right hminus (sq_nonneg ‖x - y‖)
  have h := add_le_add hp hn
  rw [add_mul, add_mul, add_add_add_comm, ← mul_add m, polar_parallelogram,
    ← polarReceiver_energy_identity, ← polarReceiver_energy_identity] at h
  linarith only [h]

/-- A certified gap between limiting moduli survives the two complex amplitude errors. -/
theorem polarReceiver_modulus_gap {a b A B : ℂ} {e₁ e₂ m : ℝ}
    (ha : ‖a - A‖ ≤ e₁) (hb : ‖b - B‖ ≤ e₂) (hgap : ‖B‖ + m ≤ ‖A‖) :
    ‖b‖ + (m - e₁ - e₂) ≤ ‖a‖ := by
  have h₁ := (neg_le_abs (‖a‖ - ‖A‖)).trans ((abs_norm_sub_norm_le a A).trans ha)
  have h₂ := (le_abs_self (‖b‖ - ‖B‖)).trans ((abs_norm_sub_norm_le b B).trans hb)
  linarith only [h₁, h₂, hgap]

end InverseScattering
