module

public import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Ring

/-! # The normalized complex growth of a real standing plane wave -/

public noncomputable section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

private theorem norm_standing_coefficient (A B : ℝ) :
    ‖((A : ℂ) + (B : ℂ) * Complex.I) / 2‖ = Real.sqrt (A ^ 2 + B ^ 2) / 2 := by
  rw [norm_div, Complex.norm_two, Complex.norm_def, Complex.normSq_apply]
  simp [Complex.mul_re, Complex.mul_im, pow_two]

private theorem standing_normalized_error_bound_aux (A B : ℝ) (z : ℂ) :
    |Real.exp (-z.im) * ‖(A : ℂ) * Complex.cos z + (B : ℂ) * Complex.sin z‖ -
      Real.sqrt (A ^ 2 + B ^ 2) / 2| ≤
      (Real.sqrt (A ^ 2 + B ^ 2) / 2) * Real.exp (-2 * z.im) := by
  let C := Real.sqrt (A ^ 2 + B ^ 2) / 2
  let P : ℂ := ((A : ℂ) + (B : ℂ) * Complex.I) / 2
  let Q : ℂ := ((A : ℂ) - (B : ℂ) * Complex.I) / 2
  have hP : ‖P‖ = C := norm_standing_coefficient A B
  have hQ : ‖Q‖ = C := by
    simpa [Q, C, sub_eq_add_neg] using norm_standing_coefficient A (-B)
  let p := P * Complex.exp (-z * Complex.I)
  let q := Q * Complex.exp (z * Complex.I)
  have hSplit : (A : ℂ) * Complex.cos z + (B : ℂ) * Complex.sin z = p + q := by
    dsimp only [p, q, P, Q]
    rw [Complex.cos, Complex.sin]
    ring
  have hMain : Real.exp (-z.im) * ‖p‖ = C := by
    dsimp only [p]
    rw [norm_mul, hP, Complex.norm_exp_mul_I, Complex.neg_im, neg_neg, ← mul_assoc,
      mul_comm (Real.exp (-z.im)) C, mul_assoc, ← Real.exp_add, neg_add_cancel,
      Real.exp_zero, mul_one]
  have hError : Real.exp (-z.im) * ‖q‖ = C * Real.exp (-2 * z.im) := by
    dsimp only [q]
    rw [norm_mul, hQ, Complex.norm_exp_mul_I, ← mul_assoc,
      mul_comm (Real.exp (-z.im)) C, mul_assoc, ← Real.exp_add]
    rw [show -z.im + -z.im = -2 * z.im by ring]
  change |Real.exp (-z.im) * ‖(A : ℂ) * Complex.cos z + (B : ℂ) * Complex.sin z‖ - C| ≤
    C * Real.exp (-2 * z.im)
  rw [hSplit, ← hError, ← hMain, ← mul_sub, abs_mul, abs_of_nonneg (Real.exp_pos _).le]
  apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
  simpa using abs_norm_sub_norm_le (p + q) p

/-- For any real standing-wave coefficients, the error after removing the
exponential growth is bounded by the opposite exponential branch. -/
theorem standing_normalized_error_bound (A B : ℝ) (z : ℂ) :
    |Real.exp (-|z.im|) * ‖(A : ℂ) * Complex.cos z + (B : ℂ) * Complex.sin z‖ -
      Real.sqrt (A ^ 2 + B ^ 2) / 2| ≤
      (Real.sqrt (A ^ 2 + B ^ 2) / 2) * Real.exp (-2 * |z.im|) := by
  by_cases hz : 0 ≤ z.im
  · simpa only [abs_of_nonneg hz] using standing_normalized_error_bound_aux A B z
  · rw [abs_of_neg (lt_of_not_ge hz)]
    simpa only [Complex.neg_im, Complex.ofReal_neg, Complex.cos_neg, Complex.sin_neg,
      neg_mul_neg, neg_sq] using standing_normalized_error_bound_aux A (-B) (-z)

/-- Along an arbitrary filter where the absolute imaginary part tends to
infinity, the normalized standing-wave norm tends to half the Euclidean norm
of its two coefficients. -/
theorem tendsto_standing_normalized_norm_of_abs_im_atTop
    {T : Type*} {l : Filter T} {z : T → ℂ} (A B : ℝ)
    (hz : Tendsto (fun t => |(z t).im|) l atTop) :
    Tendsto (fun t => Real.exp (-|(z t).im|) *
      ‖(A : ℂ) * Complex.cos (z t) + (B : ℂ) * Complex.sin (z t)‖)
      l (𝓝 (Real.sqrt (A ^ 2 + B ^ 2) / 2)) := by
  have ht := Real.tendsto_exp_atBot.comp (hz.const_mul_atTop_of_neg (by norm_num : (-2 : ℝ) < 0))
  have hb := ht.const_mul (Real.sqrt (A ^ 2 + B ^ 2) / 2)
  rw [mul_zero] at hb
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hb
  exact Eventually.of_forall fun t => by
    simpa only [Real.norm_eq_abs, Function.comp_apply] using
      standing_normalized_error_bound A B (z t)

end InverseScattering
