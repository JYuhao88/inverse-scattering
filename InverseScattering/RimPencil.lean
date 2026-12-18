module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two positive parameters in a real quadratic pencil

The input rows are evaluations on each other's leading amplitude.
The periodic equations and existence of both amplitudes are external.
-/
public section
set_option autoImplicit false

namespace InverseScattering.RimPencil

/-- The two rows use opposite signs for the skew term. -/
theorem mixed (a b t j m : ℝ) (ha : 0 < a) (hb : 0 < b)
    (rowA : t - a*j + a^2*m = 0) (rowB : t + b*j + b^2*m = 0) :
    t = -(a*b*m) := by
  have h : (a+b)*(t+a*b*m) = 0 := by
    calc
      _ = b*(t - a*j + a^2*m) + a*(t + b*j + b^2*m) := by ring
      _ = 0 := by rw [rowA, rowB]; ring
  have hp : 0 < a+b := add_pos ha hb
  have hz := (mul_eq_zero.mp h).resolve_left (ne_of_gt hp)
  linarith

/-- Compression of the negative form to a pair of solutions. -/
theorem compression (a b x y z p q r : ℝ)
    (h₁ : p = a^2*x) (h₂ : q = a*b*y) (h₃ : r = b^2*z) :
    p*r-q^2 = (a*b)^2*(x*z-y^2) := by
  rw [h₁, h₂, h₃]
  ring

/-- In a basis orthonormal for the weight, choose the second
vector in the tested hyperplane. -/
theorem ceiling (p q r u v : ℝ) (hr : 0 < r)
    (hp : p ≤ u) (hu : 0 ≤ u) (hv : r ≤ v) :
    p*r - q^2 ≤ u*v := by
  calc
    _ ≤ p*r := sub_le_self _ (sq_nonneg q)
    _ ≤ u*r := mul_le_mul_of_nonneg_right hp (le_of_lt hr)
    _ ≤ u*v := mul_le_mul_of_nonneg_left hv hu

/-- Product bound at the smallest admissible parameters. -/
theorem threshold (a b u v : ℝ) (ha : 4 ≤ a) (hb : 4 ≤ b)
    (h : (a*b)^2 ≤ u*v) : 256 ≤ u*v := by
  have hab : 16 ≤ a*b := by nlinarith
  nlinarith

end InverseScattering.RimPencil
