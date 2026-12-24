module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Finite calculations in a two-dimensional real eigenspace.
The eigenfunctions, boundary operators and convergence are external inputs. -/

public section
set_option autoImplicit false

namespace InverseScattering.TwoModeTransmission

/-- Columns are the independent entries of three rank-one matrices. -/
theorem threeControls (a b c d e f : ℝ)
    (h₁ : a*d-b*c ≠ 0) (h₂ : a*f-b*e ≠ 0) (h₃ : c*f-d*e ≠ 0) :
    a^2*(c*d*f^2-d^2*e*f) - c^2*(a*b*f^2-b^2*e*f)
      + e^2*(a*b*d^2-b^2*c*d) ≠ 0 := by
  convert mul_ne_zero (mul_ne_zero h₁ h₂) h₃ using 1
  ring

/-- The two implicit derivative terms cancel at a stationary lift. -/
theorem stationary (total direct l r dl dr : ℝ)
    (expanded : total = direct + l*dl + r*dr)
    (left : l = 0) (right : r = 0) : total = direct := by
  rw [expanded, left, right]
  ring

/-- A row of the compressed equation after scaling, including singular M. -/
theorem scaledRow (τ x y p a b : ℝ) (nonzero : τ ≠ 0)
    (row : τ*p + τ^2*a*x + τ^2*b*y = 0) :
    p + a*(τ*x) + b*(τ*y) = 0 := by
  apply mul_left_cancel₀ nonzero
  linear_combination row

/-- For the target vector (1,i), the squared residual after symmetrizing
the requested real matrix is half the squared flux discrepancy. -/
theorem symmetrize (a b c d : ℝ) :
    (a-a)^2 + (b-(b+c)/2)^2 + (c-(b+c)/2)^2 + (d-d)^2 =
      (b-c)^2/2 := by
  ring

end InverseScattering.TwoModeTransmission
