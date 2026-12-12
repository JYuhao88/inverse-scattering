module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Elimination of an unknown resonant response

The flux residual and its completed square use the outgoing convention.
Numerical enclosures, harmonic expansions and compactness are external.
-/

public section
open scoped ComplexConjugate
set_option autoImplicit false
namespace InverseScattering

noncomputable def circleResidual (T : ℝ) (F P q : ℂ) :=
  T * ‖F‖^2 - (conj F * P * q).im

/-- No division by either field, including at a simultaneous zero. -/
theorem circleResidual_vanish {T : ℝ} {F P q c : ℂ}
    (h : T * ‖c‖^2 = (c * conj q).im) (hz : F + c*P = 0) :
    circleResidual T F P q = 0 := by
  unfold circleResidual
  rw [eq_neg_of_add_eq_zero_left hz]
  simp only [Complex.sq_norm] at h ⊢
  simp [Complex.normSq_apply, Complex.mul_re, Complex.mul_im] at h ⊢
  linear_combination (P.re^2 + P.im^2) * h

/-- Completing the square with 2 T C = -i P q. -/
theorem circleResidual_square {T : ℝ} {F P q C : ℂ}
    (hc : 2 * (T : ℂ) * C = -Complex.I * P * q) :
    circleResidual T F P q = T * (‖F-C‖^2 - ‖C‖^2) := by
  have hr := congrArg Complex.re hc
  have hi := congrArg Complex.im hc
  unfold circleResidual
  simp [Complex.sq_norm, Complex.normSq_apply, Complex.mul_re, Complex.mul_im] at hr hi ⊢
  linear_combination F.re * hr + F.im * hi

/-- A sufficient check covering all incident phases at once. -/
theorem circleResidual_uniform {T : ℝ} {a B P q C : ℂ}
    (hT : 0 ≤ T) (ha : ‖a‖ = 1) (hc : 2 * (T : ℂ) * C = -Complex.I * P * q)
    (h : 0 ≤ 1 - ‖B+C‖) :
    T * ((1 - ‖B+C‖)^2 - ‖C‖^2) ≤ circleResidual T (a-B) P q := by
  rw [circleResidual_square hc, sub_sub]
  have h1 := norm_sub_norm_le a (B+C)
  rw [ha] at h1
  exact mul_le_mul_of_nonneg_left
    (sub_le_sub (pow_le_pow_left₀ h h1 2) le_rfl) hT

end InverseScattering
