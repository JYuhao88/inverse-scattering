module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! Scalar steps in the rotating sector argument and the volume packing. -/
public section
set_option autoImplicit false
namespace InverseScattering.MovingDivisor

theorem double_phase (a b x y : ℝ) :
    (a*x-b*y)^2 + (a*y+b*x)^2 = (a^2+b^2)*(x^2+y^2) := by ring

theorem squared_reciprocal (x y : ℝ) :
    (y^2-x^2)*(-x^2+y^2) + (2*x*y)*(2*x*y) = (x^2+y^2)^2 := by ring

theorem numerator_bound (x y : ℝ) (h : 4*x^2 ≤ x^2+y^2) :
    (x^2+y^2)/2 ≤ y^2-x^2 := by linarith

theorem numerator_strict (x y : ℝ) (h : 4*x^2 ≤ x^2+y^2)
    (hz : 0 < x^2+y^2) : 0 < y^2-x^2 := by
  linarith [numerator_bound x y h]

theorem sector_scale (r L M : ℝ) (hr : 0 < r) (h : r*L ≤ r*M/2) :
    L ≤ M/2 := by
  apply le_of_mul_le_mul_left _ hr
  linarith

theorem cutoff_area (R : ℝ) :
    R * R^3 = (R^2)^2 := by ring

theorem circle_direction (a b c r : ℝ) (h : a^2+b^2=1) (g : r^2+c^2=1) :
    (r*a)^2 + (r*b)^2 + c^2=1 := by
  linear_combination r^2*h + g

theorem mass_gap (m c : ℝ) (hm : 0<m) (h : m ≤ c*m) :
    1 ≤ c := by
  apply le_of_mul_le_mul_right _ hm
  linarith

theorem green_gap (M b η h : ℝ) (g : η < (M-b)*h) :
    M+η-(M-b)*h < M := by linarith

theorem volume_pack (a b c : ℝ) (ha : c ≤ a) (hb : 0 ≤ b) : c ≤ a+b := by
  linarith

end InverseScattering.MovingDivisor
