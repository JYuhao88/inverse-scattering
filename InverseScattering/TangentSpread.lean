module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Variation of the tangential residual of the outgoing kernel
The scalar c is the directional cosine, and t is the dimensionless distance.
-/

public section
set_option autoImplicit false

namespace InverseScattering.TangentSpread

theorem radial (c : ℝ) :
    (1 - 2*c^2)^2 + 4*c^2*(1-c^2) = 1 := by
  ring

theorem quartic (c : ℝ) (hl : -1 ≤ c) (hu : c ≤ 1) :
    0 ≤ 2 - 8*c + 11*c^2 - c^4 := by
  have h₁ := mul_nonneg (sq_nonneg c)
    (mul_nonneg (show 0 ≤ 1-c by linarith) (show 0 ≤ 1+c by linarith))
  nlinarith only [h₁, sq_nonneg (1-2*c), sq_nonneg c]

theorem spread (t c : ℝ) (ht : 1 ≤ t) (hl : -1 ≤ c) (hu : c ≤ 1) :
    (1-c^2) * (t^2*(1-c^2)+1) ≤ 4*(t^2*(1-c)^2+c^2) := by
  have h₁ := mul_nonneg (show 0 ≤ t^2-1 by nlinarith)
    (mul_nonneg (sq_nonneg (1-c))
      (mul_nonneg (show 0 ≤ 1-c by linarith) (show 0 ≤ 3+c by linarith)))
  nlinarith only [quartic c hl hu, h₁]

end InverseScattering.TangentSpread
