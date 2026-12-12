module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # One opening on a resonant sphere

The angular coordinates are independent away from parallel axes.
The first identity eliminates the response coefficients without dividing
by any of the fields. The next two lemmas detect a nonconstant flux test.
The final lemma records the exact two-ray amplitude defect.
-/

public section

open scoped ComplexConjugate
set_option autoImplicit false

namespace InverseScattering

/-- A common sheet forces a determinant independent of the two coefficients. -/
theorem resonantLatitude_det {f g p q df dg dp dq c b : ℂ}
    (hf : f + c*p = 0) (hg : g + b*q = 0)
    (ht : df*(b*dq) - dg*(c*dp) = 0) :
    (df*g)*(p*dq) - (f*dg)*(dp*q) = 0 := by
  rw [eq_neg_of_add_eq_zero_left hf, eq_neg_of_add_eq_zero_left hg]
  linear_combination -p*q*ht

/-- A projection killing both nonconstant Legendre modes has zero weight. -/
theorem resonantLatitude_twoModes {c z w : ℂ}
    (h : (z * conj w).im ≠ 0) (hz : (c * conj z).im = 0)
    (hw : (c * conj w).im = 0) : c = 0 := by
  simp [Complex.mul_im] at h hz hw
  apply Complex.ext
  · rw [Complex.zero_re]
    apply mul_right_cancel₀ h
    linear_combination -w.re * hz + z.re * hw
  · rw [Complex.zero_im]
    apply mul_right_cancel₀ h
    linear_combination -w.im * hz + z.im * hw

/-- The reduced degree-one and degree-two Hankel factors have
strictly positive real pairing at every positive inverse argument. -/
theorem resonantLatitude_hankel {s : ℝ} (hs : 0 < s) :
    0 < ((-(1 + Complex.I * (s : ℂ))) *
        conj (Complex.I * (1 + 3 * Complex.I * (s : ℂ) - 3 * (s : ℂ)^2))).re := by
  simp [Complex.mul_re, Complex.mul_im, pow_two]
  have hp : 0 < 2*s + 3*s^3 := by positivity
  linarith

/-- The squared-modulus defect sees the real projection of a paired sum,
even for two pairs of equal weight. -/
theorem pairedPhase_defect (z w : ℂ) :
    2 * ((z + w) * conj z).re = ‖z+w‖^2 + ‖z‖^2 - ‖w‖^2 := by
  simp [Complex.sq_norm, Complex.normSq_apply, Complex.mul_re]
  ring

end InverseScattering
