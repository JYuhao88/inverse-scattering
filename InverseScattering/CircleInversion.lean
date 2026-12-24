module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebra in the plane spanned by the radius toward the projected pole
and the circle normal. The distribution of contacts is a paper theorem. -/

public section

set_option autoImplicit false

namespace InverseScattering.CircleInversion

/-- The squared modulus of the complex squared distance is the product
of the squared distances to the two extremal points of the circle. -/
theorem distanceProduct (a b r : ℝ) :
    (a ^ 2 + b ^ 2 - r ^ 2) ^ 2 + (2 * b * r) ^ 2 =
      ((a + r) ^ 2 + b ^ 2) * ((a - r) ^ 2 + b ^ 2) := by
  ring

/-- An exterior constraint for both endpoints gives the lower bound
on the logarithmic derivative along an inward normal. Denominators
have been cleared. Here u and v are the two normal components. -/
theorem normalBound (a b r u v R : ℝ)
    (hp : 0 ≤ (a + r) ^ 2 + b ^ 2 + 2 * R * ((a + r) * u + b * v))
    (hm : 0 ≤ (a - r) ^ 2 + b ^ 2 + 2 * R * ((a - r) * u + b * v)) :
    0 ≤ (a ^ 2 + b ^ 2 - r ^ 2) ^ 2 + (2 * b * r) ^ 2 +
      2 * R * (a * u * (a ^ 2 + b ^ 2 - r ^ 2) +
        b * v * (a ^ 2 + b ^ 2 + r ^ 2)) := by
  have h₁ := mul_nonneg hp (add_nonneg (sq_nonneg (a - r)) (sq_nonneg b))
  have h₂ := mul_nonneg hm (add_nonneg (sq_nonneg (a + r)) (sq_nonneg b))
  linarith only [h₁, h₂]

/-- Comparing near and far distances after displacement by s.
This form also allows a circle of radius zero. -/
theorem hitRatio {d D d' D' s r : ℝ}
    (hs : 0 ≤ s) (hr : 0 ≤ r) (hd : d ≤ r) (hD : 0 ≤ D)
    (hsd : s ≤ d') (hsD : s ≤ D') (hmove : D ≤ D' + s) :
    s * (d * D) ≤ 2 * r * (d' * D') := by
  have h₁ := mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right hd hD) hs
  have h₂ := mul_le_mul_of_nonneg_left
    (show D ≤ 2 * D' by linarith) (mul_nonneg hs hr)
  have h₃ := mul_le_mul_of_nonneg_right hsd
    (mul_nonneg hr (hs.trans hsD))
  linarith only [h₁, h₂, h₃]

end InverseScattering.CircleInversion
