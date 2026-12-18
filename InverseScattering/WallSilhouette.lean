module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! # Estimates for projected wall diameters and low angular modes

The analytic steps use the projection of a compact nodal wall and
the Dirichlet counting function of an enclosing cylinder. -/

public section
set_option autoImplicit false
namespace InverseScattering.WallSilhouette

theorem twoReadings (a b : ℝ) :
    2 + 5/11 + 7/25 * (a+b) - (2/3 - 9/25) * (a^2+b^2) < 8/3 := by
  nlinarith [sq_nonneg (a - 21/46), sq_nonneg (b - 21/46)]

theorem firstModes (a b s : ℝ) (h : a^2 + b^2 = 1) :
    a^2 + 3 * (s*a-b)^2 ≤ 3 + 6*s^2 := by
  nlinarith [congrArg (fun t : ℝ => (3 + 6*s^2)*t) h,
    sq_nonneg (2*a + 3*s*b), sq_nonneg (s*b), sq_nonneg (s*a)]

theorem frobenius (v : ℝ) :
    v*(3+6*v) + (1-15*v)*v*(4+v+12*v^2) + 3*v^2*(1+v) ≤ 49/200 := by
  nlinarith [sq_nonneg (100*v-7), sq_nonneg (v^2)]

theorem directional (A B T q : ℝ) (hq : 0 < q)
    (energy : A^2+B^2 ≤ q*A+T) (reading : 1 ≤ A/2+B) :
    2*q - q^2 ≤ 2*q*B + T := by
  nlinarith [sq_nonneg (A-q), sq_nonneg B,
    mul_le_mul_of_nonneg_left reading (le_of_lt hq)]

end InverseScattering.WallSilhouette
