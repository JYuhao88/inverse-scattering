module

public import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Imaginary-part bound for a complex cylindrical radius -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Either square root of the complex bilinear horizontal square has imaginary
part bounded by the Euclidean norm of the imaginary horizontal coordinates. -/
theorem complexCylindricalRadius_im_sq_le {z₁ z₂ w : ℂ}
    (hw : w ^ 2 = z₁ ^ 2 + z₂ ^ 2) :
    w.im ^ 2 ≤ z₁.im ^ 2 + z₂.im ^ 2 := by
  have hnorm : ‖w‖ ^ 2 ≤ ‖z₁‖ ^ 2 + ‖z₂‖ ^ 2 := by
    calc
      ‖w‖ ^ 2 = ‖z₁ ^ 2 + z₂ ^ 2‖ := by rw [← hw, Complex.norm_pow]
      _ ≤ ‖z₁‖ ^ 2 + ‖z₂‖ ^ 2 := by
        rw [← Complex.norm_pow, ← Complex.norm_pow]
        exact norm_add_le _ _
  have hre := congrArg Complex.re hw
  simp only [pow_two, Complex.add_re, Complex.mul_re] at hre
  simp only [Complex.sq_norm, Complex.normSq_apply] at hnorm
  linarith

theorem complexCylindricalRadius_abs_im_le {z₁ z₂ w : ℂ}
    (hw : w ^ 2 = z₁ ^ 2 + z₂ ^ 2) :
    |w.im| ≤ Real.sqrt (z₁.im ^ 2 + z₂.im ^ 2) := by
  rw [← Real.sqrt_sq_eq_abs]
  exact Real.sqrt_le_sqrt (complexCylindricalRadius_im_sq_le hw)

/-- The strip estimate is valid on either sheet, including at radius zero. -/
theorem complexCylindricalRadius_norm_cos_le {z₁ z₂ w : ℂ}
    (hw : w ^ 2 = z₁ ^ 2 + z₂ ^ 2) (n : ℝ) :
    ‖Complex.cos ((n : ℂ) * w)‖ ≤
      Real.exp (|n| * Real.sqrt (z₁.im ^ 2 + z₂.im ^ 2)) := by
  let v := (n : ℂ) * w
  have him : |v.im| ≤ |n| * Real.sqrt (z₁.im ^ 2 + z₂.im ^ 2) := by
    change |((n : ℂ) * w).im| ≤ _
    rw [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero, abs_mul]
    exact mul_le_mul_of_nonneg_left (complexCylindricalRadius_abs_im_le hw) (abs_nonneg _)
  have hplus : Real.exp v.im ≤
      Real.exp (|n| * Real.sqrt (z₁.im ^ 2 + z₂.im ^ 2)) :=
    Real.exp_le_exp.mpr ((le_abs_self _).trans him)
  have hminus : Real.exp (-v.im) ≤
      Real.exp (|n| * Real.sqrt (z₁.im ^ 2 + z₂.im ^ 2)) :=
    Real.exp_le_exp.mpr ((neg_le_abs _).trans him)
  have hsum := norm_add_le (Complex.exp (v * Complex.I)) (Complex.exp (-v * Complex.I))
  rw [← Complex.two_cos, Complex.norm_mul, Complex.norm_ofNat, Complex.norm_exp_mul_I,
    Complex.norm_exp_mul_I, Complex.neg_im, neg_neg] at hsum
  change ‖Complex.cos v‖ ≤ _
  linarith

end InverseScattering
