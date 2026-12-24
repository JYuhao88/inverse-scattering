module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! Moment calculations for two displaced frequency spheres.
The weak traces and Fourier identities are analytic hypotheses. -/

public section
set_option autoImplicit false

namespace InverseScattering.ShiftedSphereMoments

/-- Eliminate the longitudinal drift in each transverse row. -/
theorem transverse (H cross mixed along basic q : ℝ) (hn : H ≠ 0)
    (first : cross = 0) (second : 2*cross = H*mixed)
    (third : basic = 0) (shift : q = basic - 2*along*mixed) :
    q = 0 := by
  have hm : mixed = 0 := by
    apply mul_left_cancel₀ hn
    linear_combination 2*first - second
  rw [shift, third, hm]
  ring

/-- E[(t²+c)L]=0 from the dilation and energy identities. -/
theorem evenMoment (A B D M S H e c : ℝ)
    (dilation : 2*(D + e*B) = H*S)
    (mass : M = H*S)
    (expand : M = D - c*A + 2*e*B) : D + c*A = 0 := by
  linear_combination dilation + expand - mass

/-- E[t³]+c E[t]=0 uses the test t times the common primitive. -/
theorem oddMoment (J K T S V e c H : ℝ) (hn : H ≠ 0)
    (translation : 2*J = H*K)
    (firstMoment : J = H*(V + e*S))
    (expand : K = V - c*T + 2*e*S) : V + c*T = 0 := by
  apply mul_left_cancel₀ hn
  linear_combination translation - 2*firstMoment + H*expand

/-- At least one longitudinal trial has nonpositive shifted energy. -/
theorem trial (A D T V e c : ℝ) (hc : 0 < c)
    (even : D + c*A = 0) (odd : V + c*T = 0) :
    A - 2*e*T ≤ 0 ∨ D - 2*e*V ≤ 0 := by
  have total : (D - 2*e*V) + c*(A - 2*e*T) = 0 := by
    linear_combination even - 2*e*odd
  by_cases h : A - 2*e*T ≤ 0
  · exact Or.inl h
  · exact Or.inr (by linarith only [total, mul_pos hc (lt_of_not_ge h)])

end InverseScattering.ShiftedSphereMoments
