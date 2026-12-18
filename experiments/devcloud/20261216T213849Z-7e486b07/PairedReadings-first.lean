module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Finite inequalities in paired far-field readings

The common real basis, its positive flux and the trace bounds are
hypotheses supplied by the scattering arguments.
-/
public section
set_option autoImplicit false

namespace InverseScattering.PairedReadings

/-- Squared determinant in a conjugation-fixed orthonormal basis. -/
theorem determinantGap (a b c g : ℝ) :
    (a*c - b^2 - g^2)^2 + (g*(a+c))^2 =
    g^4 + (a*c - b^2)^2 + (g*a)^2 + (g*c)^2 + 2*(g*b)^2 := by
  ring

/-- The lower bound survives an arbitrary nonnegative change of area. -/
theorem determinantBound (a b c g w : ℝ) (hw : 0 ≤ w) :
    w*g^4 ≤ w*((a*c - b^2 - g^2)^2 + (g*(a+c))^2) := by
  rw [determinantGap]
  apply mul_le_mul_of_nonneg_left _ hw
  linarith [sq_nonneg (a*c-b^2), sq_nonneg (g*a), sq_nonneg (g*c),
    sq_nonneg (g*b)]

/-- With both backward readings zero, a positive two-row determinant
forces the absolute value of the diagonal coefficient below one. -/
theorem backward (a m t : ℝ) (hm : 0 ≤ m) (ht : 0 ≤ t)
    (htm : t ≤ m) (gap : 0 < t^2 - (a*m)^2) : a < 1 := by
  by_contra! ha
  have h : t ≤ a*m := htm.trans (by nlinarith)
  nlinarith

/-- A phase close to zero contradicts the uniform real trace estimate.
Here r is any strict lower bound candidate satisfying the scalar test. -/
theorem phaseBound (a b c d e r : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 ≤ d) (he : 0 ≤ e)
    (hr : 0 ≤ r) (test : (d+e)*r^2 + 2*d*r < c-e)
    (bound : c*b^2 ≤ e*(a^2+b^2) + d*(a^2+2*a*b)) : r*b ≤ a := by
  by_contra! h
  have hb' : 0 < b := by
    by_contra! hn
    have hz : b = 0 := le_antisymm hn hb
    rw [hz, mul_zero] at h
    exact (not_lt_of_ge ha) h
  have h₁ : a^2 ≤ (r*b)^2 := by nlinarith
  have h₂ : a*b ≤ (r*b)*b := mul_le_mul_of_nonneg_right h.le hb
  have h₃ := mul_le_mul_of_nonneg_left h₁ (add_nonneg hd he)
  have h₄ := mul_le_mul_of_nonneg_left h₂ hd
  have h₅ := mul_lt_mul_of_pos_right test (pow_pos hb' 2)
  linarith

end InverseScattering.PairedReadings
