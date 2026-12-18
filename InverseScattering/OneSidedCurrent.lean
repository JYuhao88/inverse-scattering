module

public import InverseScattering.PhasePartition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! # One-sided concentration and the current of two real solutions

The gradient calculation is pointwise in each coordinate. The distributional
conservation law, Sobolev convergence and the trace theorem are external.
-/

public section

set_option autoImplicit false
namespace InverseScattering.OneSidedCurrent

/-- A single summand in the regularized angular test, including the zero set. -/
theorem angularMajorant (f v x y e : ℝ) (hf : 0 ≤ f) (he : 0 < e) :
    |(f*y-v*x)*((f+e)*y-v*x)/((f+e)^2+v^2)| ≤ x^2+y^2 := by
  have hd : 0 < (f+e)^2+v^2 :=
    add_pos_of_pos_of_nonneg (sq_pos_of_pos (add_pos_of_nonneg_of_pos hf he)) (sq_nonneg _)
  have h₁ : (f*y-v*x)^2 ≤ ((f+e)^2+v^2)*(x^2+y^2) := by
    have h : f^2 ≤ (f+e)^2 := by nlinarith [mul_nonneg hf he.le]
    nlinarith only [sq_nonneg (f*x+v*y),
      mul_le_mul_of_nonneg_right h (add_nonneg (sq_nonneg x) (sq_nonneg y))]
  have h₂ : ((f+e)*y-v*x)^2 ≤ ((f+e)^2+v^2)*(x^2+y^2) := by
    nlinarith only [sq_nonneg ((f+e)*x+v*y)]
  rw [abs_div, abs_of_pos hd, div_le_iff₀ hd, abs_le]
  constructor
  · nlinarith only [h₁, h₂, sq_nonneg ((f*y-v*x)+((f+e)*y-v*x))]
  · nlinarith only [h₁, h₂, sq_nonneg ((f*y-v*x)-((f+e)*y-v*x))]

/-- The simultaneous signs of all real shears force a nonnegative ray. -/
theorem ray (h v : ℝ) (hs : ∀ t : ℝ, 0 ≤ h + t*v) :
    0 ≤ h ∧ v = 0 := by
  refine ⟨by simpa using hs 0, ?_⟩
  by_contra hv
  have hbad := hs (-(h+1)/v)
  rw [div_mul_cancel₀ _ hv] at hbad
  linarith

/-- For finite shears this gives a necessary bound on the transverse trace. -/
theorem finiteShear (h v t r : ℝ) (ht : 0 < t)
    (hp : -r ≤ h+t*v) (hm : -r ≤ h-t*v) :
    |v| ≤ (h+r)/t := by
  rw [abs_le, ← neg_div, div_le_iff₀ ht, le_div_iff₀ ht]
  constructor <;> linarith

end InverseScattering.OneSidedCurrent
