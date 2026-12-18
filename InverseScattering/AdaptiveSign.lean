module

public import InverseScattering.TwoHiddenModes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Disjoint failed steps and sign constraints
The volume charge for a failed annulus and the limiting boundary
inequalities are analytic inputs.
-/

public section

set_option autoImplicit false
namespace InverseScattering.AdaptiveSign

/-- Scale comparison with the tangent to the cube. -/
theorem tangent (x t : ℝ) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    3 * t^2 * x ≤ x^3 + 2 * t^3 := by
  nlinarith only [mul_nonneg (sq_nonneg (x-t)) (show 0 ≤ x+2*t by linarith)]

/-- If failed steps have total cube at most n times t cubed,
their total length is at most n times t. -/
theorem lengthBudget {ι : Type*} (s : Finset ι) (l : ι → ℝ) (t : ℝ)
    (ht : 0 < t) (hl : ∀ i ∈ s, 0 ≤ l i)
    (h : ∑ i ∈ s, (l i)^3 ≤ (s.card : ℝ) * t^3) :
    ∑ i ∈ s, l i ≤ (s.card : ℝ) * t := by
  have hsum := Finset.sum_le_sum (s := s) fun i hi =>
    tangent (l i) t (hl i hi) ht.le
  rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul] at hsum
  apply le_of_mul_le_mul_left _ (show 0 < 3 * t^2 from
    mul_pos (by norm_num) (pow_pos ht 2))
  linarith only [hsum, h]

/-- A single coefficient pair tests the determinant. -/
theorem sameLine (a b c d : ℝ)
    (h : ∀ x y : ℝ, 0 ≤ (a*x+b*y)*(c*x+d*y)) :
    a*d-b*c = 0 := by
  have hp := h (b+d) (-(a+c))
  nlinarith only [hp, sq_nonneg (a*d-b*c)]

/-- A nonzero row forces a common nonnegative scalar. -/
theorem commonWeight (a b c d : ℝ)
    (h : ∀ x y : ℝ, 0 ≤ (a*x+b*y)*(c*x+d*y)) (hn : a ≠ 0 ∨ b ≠ 0) :
    ∃ t : ℝ, 0 ≤ t ∧ c = t*a ∧ d = t*b := by
  have he := sameLine a b c d h
  rcases hn with ha | hb
  · refine ⟨c/a, ?_, (div_mul_cancel₀ c ha).symm, ?_⟩
    · have p : 0 ≤ a*c := by simpa using h 1 0
      apply le_of_mul_le_mul_left _ (sq_pos_of_ne_zero ha)
      rw [mul_zero, pow_two, mul_assoc, mul_div_cancel₀ _ ha]
      exact p
    · rw [div_mul_eq_mul_div, eq_div_iff ha]
      linarith
  · refine ⟨d/b, ?_, ?_, (div_mul_cancel₀ d hb).symm⟩
    · have p : 0 ≤ b*d := by simpa using h 0 1
      apply le_of_mul_le_mul_left _ (sq_pos_of_ne_zero hb)
      rw [mul_zero, pow_two, mul_assoc, mul_div_cancel₀ _ hb]
      exact p
    · rw [div_mul_eq_mul_div, eq_div_iff hb]
      linarith

end InverseScattering.AdaptiveSign
