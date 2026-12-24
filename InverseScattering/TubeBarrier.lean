module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Finite scalar checks for a tube connecting genuine sound-soft pieces.
The existence, signs of the Laplacians and boundary limits are separate. -/
public section
set_option autoImplicit false
namespace InverseScattering.TubeBarrier

/-- Normalize the projected lower bound to 1 and the upper bound to A.
w and p are the decreasing- and increasing-weight logarithmic barriers.
u measures squared axial displacement, t the radial quadratic correction. -/
theorem comparison (A w p t u : ℝ)
    (ha : 1 ≤ A) (hw : 0 < w) (hp : w / 2 ≤ p) (hl : p ≤ w)
    (ht : 0 ≤ t) (hb : 60 * A * t ≤ w) (hu : 48 * A * u ≤ 1) :
    A * w ≤ 2 * A * w - 3 * A * t ∧
    p / 2 - 6 * A * w + 30 * A * t ≤ -(2 * A * w) ∧
    w / 8 ≤ p / 2 - 6 * A * u * w + 30 * A * t := by
  have h₁ := mul_le_mul_of_nonneg_right ha hw.le
  have h₂ := mul_le_mul_of_nonneg_right hu hw.le
  have h₃ := mul_nonneg (by linarith : 0 ≤ A) ht
  constructor
  · linarith
  constructor
  · linarith
  · linarith

/-- The angular current density of the linear transverse field. -/
theorem phaseNumerator (a b c d x y : ℝ) (h : x^2 + y^2 = 1) :
    (a*x + b*y) * (-c*y + d*x) - (c*x + d*y) * (-a*y + b*x)
        = a*d - b*c := by
  calc
    _ = (a*d - b*c) * (x^2 + y^2) := by ring
    _ = _ := by rw [h, mul_one]

end InverseScattering.TubeBarrier
