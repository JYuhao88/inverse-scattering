import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace InverseScattering.ScreenMultiplicity

/-- The last scalar inequality in the 8/5 estimate, with z = u - 1.
The geometric support function bounds are external. -/
theorem hullPolynomial (z : ℝ) (hz : 0 ≤ z) (hb : z ≤ 3/5) :
    3 * (8/5-(1+z))^2 * ((1+z)^2 - 1) <
      2 * (1-(1+z)*(8/5-(1+z)))^3 := by
  have quad : 0 < (128:ℝ)/1000 - 1776/1000*z + 7*z^2 := by
    nlinarith only [sq_nonneg (7*z-888/1000)]
  have cubic : 0 ≤ (464:ℝ)/1000*z^2 - 352/1000*z^3 := by
    nlinarith only [mul_le_mul_of_nonneg_right hb (sq_nonneg z), sq_nonneg z]
  have five : 0 ≤ z^5 := pow_nonneg hz 5
  linarith only [quad, cubic, five, sq_nonneg (z^2), sq_nonneg (z^3)]

#print axioms hullPolynomial
end InverseScattering.ScreenMultiplicity
