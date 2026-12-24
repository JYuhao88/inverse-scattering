module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-! Finite Fourier row calculations only. The hypotheses about the
propagating modes and the remainder estimates are external. -/

public section
set_option autoImplicit false
namespace InverseScattering.ThirdHarmonic

/-- Matching both second harmonics forces a nonzero imaginary third row.
Here f,h and g,l are the two pairs of real Fourier coordinates. -/
theorem thirdRow (u v p T f h g l : ℝ)
    (hu : u ^ 2 + v ^ 2 = 1) (hv : v ≠ 0) (hp : 0 < p) (ht : -1 < T)
    (a : g = u * f - v * (h + p)) (b : g = u * f + v * (h - p))
    (c : l + p = u * (h + p) + v * f) (d : l - p = u * (h - p) - v * f) :
    v * (g - T * f) < 0 := by
  have h₁ : v * f = (1 - u) * p := by linear_combination (d - c) / 2
  have h₂ : g = u * f - v * p := by linear_combination (a + b) / 2
  have h₃ : v * (g - T * f) = -(1 - u) * (1 + T) * p := by
    linear_combination v * h₂ + (u - T) * h₁ - p * hu
  have h₄ : 0 < 1 - u := by nlinarith [sq_pos_of_ne_zero hv]
  rw [h₃, neg_mul, neg_mul]
  exact neg_neg_of_pos (mul_pos (mul_pos h₄ (by linarith)) hp)

/-- At double resonance, equality of the two wall corrections requires
a specific product of the vertical wave numbers. -/
theorem doubleRow (B P Q Z : ℝ) (h₁ : P ^ 2 = B - 1) (h₂ : Q ^ 2 = B - 4)
    (a : -Z + B / 6 - P ^ 2 / 2 + P * Q = 0)
    (b : -Z + P ^ 2 / 6 - Q ^ 2 / 2 = 0) :
    P * Q = 4 / 3 := by
  linear_combination a - b + 2 * h₁ / 3 - h₂ / 2

end InverseScattering.ThirdHarmonic
