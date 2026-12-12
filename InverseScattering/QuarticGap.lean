module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring

/-!
# A quartic lower bound for the two-mode quadratic defect

Here `s` represents the squared norm of the imaginary part of the direction.
The projection formula and the moment bounds are inputs from scattering theory.
-/

public section

set_option autoImplicit false

namespace InverseScattering

variable {P L a b r s m G τ : ℝ}

/-- Completing the square separates the free phase parameter `a` from the
determinant controlling the lower bound `L`. -/
theorem quarticGap_complete_square (P L a b r : ℝ) :
    (P - L) * ((1 + a ^ 2) * r ^ 2 * P - L * (P + (b - a * r) ^ 2)) =
      (a * r * (P - L) + L * b) ^ 2 + P * ((r ^ 2 - L) * (P - L) - L * b ^ 2) := by
  ring

/-- Strict separation holds for every phase if the determinant is positive. -/
theorem quarticGap_lt_projection (a : ℝ) (hL : 0 ≤ L) (hPL : L < P)
    (hdet : 0 < (r ^ 2 - L) * (P - L) - L * b ^ 2) :
    L < (1 + a ^ 2) * r ^ 2 * P / (P + (b - a * r) ^ 2) := by
  have hP := lt_of_le_of_lt hL hPL
  apply (lt_div_iff₀ (add_pos_of_pos_of_nonneg hP (sq_nonneg _))).mpr
  apply sub_pos.mp
  apply (mul_pos_iff_of_pos_left (sub_pos.mpr hPL)).mp
  rw [quarticGap_complete_square]
  exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos hP hdet)

/-- Both scalar tests follow from the two moment bounds. The final strictly
positive summand survives even if both estimates are equalities. -/
theorem quarticGap_moment_tests (hs : 0 < s) (hm : 0 < m)
    (hr : r ^ 2 = 2 * s * (1 + s)) (hb : b ^ 2 ≤ 2 * m)
    (hP : 2 * (s + m) ^ 2 ≤ P) :
    2 * s ^ 2 < P ∧
    0 < (r ^ 2 - 2 * s ^ 2) * (P - 2 * s ^ 2) - 2 * s ^ 2 * b ^ 2 := by
  constructor
  · exact lt_of_lt_of_le (mul_lt_mul_of_pos_left
      (pow_lt_pow_left₀ (lt_add_of_pos_right s hm) hs.le (by decide : 2 ≠ 0))
      zero_lt_two) hP
  · rw [hr]
    have heq : (2 * s * (1 + s) - 2 * s ^ 2) * (P - 2 * s ^ 2) - 2 * s ^ 2 * b ^ 2 =
        2 * s * (P - 2 * (s + m) ^ 2) + 2 * s ^ 2 * (2 * m - b ^ 2) +
          (2 * s) * (2 * m) * (s + m) := by ring
    rw [heq]
    exact add_pos_of_nonneg_of_pos
      (add_nonneg (mul_nonneg (mul_pos zero_lt_two hs).le (sub_nonneg.mpr hP))
        (mul_nonneg (mul_nonneg zero_lt_two.le (sq_nonneg _)) (sub_nonneg.mpr hb)))
      (mul_pos (mul_pos (mul_pos zero_lt_two hs) (mul_pos zero_lt_two hm)) (add_pos hs hm))

/-- The positive-`s` scalar implication. Only the normalized projection
identity is used, so no separate division by the calibrated mass is needed. -/
theorem quarticGap_strict (hs : 0 < s) (hm : 0 < m)
    (hr : r ^ 2 = 2 * s * (1 + s)) (hb : b ^ 2 ≤ 2 * m)
    (hP : 2 * (s + m) ^ 2 ≤ P)
    (hG : G / |τ| = (1 + a ^ 2) * r ^ 2 * P / (P + (b - a * r) ^ 2)) :
    2 * s ^ 2 < G / |τ| := by
  obtain ⟨hPL, hdet⟩ := quarticGap_moment_tests hs hm hr hb hP
  rw [hG]
  exact quarticGap_lt_projection a (mul_nonneg zero_lt_two.le (sq_nonneg _)) hPL hdet

end InverseScattering
