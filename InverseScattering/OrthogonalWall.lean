module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Local algebra of a spherical zero patch. The jet recursions, contact geometry
and continuation of the physical fields are inputs from the paper argument. -/

public section
set_option autoImplicit false
namespace InverseScattering.OrthogonalWall

/-- Remove the unknown coefficient of degree n+1 from the two trace relations.
K stands for k²R². The second equation has been cleared of denominators. -/
theorem fifthJet (c P a b K n : ℝ) (hc : c ≠ 0)
    (h₁ : c*a + P = 0)
    (h₂ : 2*c*b*(n+1)*(n+3) - K*(c*a*(n+3)+P*(n+1)) = 0) :
    b*(n+1)*(n+3) = K*a := by
  have he : (2*c)*(b*(n+1)*(n+3) - K*a) = 0 := by
    linear_combination h₂ + K*(n+1)*h₁
  exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left (mul_ne_zero (by norm_num) hc))

/-- A sphere orthogonal to the first sphere would have b=0 and 2u*a=R. -/
theorem noRoundNeighbor (c P a b K n u R : ℝ) (hc : c ≠ 0)
    (h₁ : c*a + P = 0)
    (h₂ : 2*c*b*(n+1)*(n+3) - K*(c*a*(n+3)+P*(n+1)) = 0)
    (hb : b = 0) (hr : 2*u*a = R) (hR : 0 < R) (hK : 0 < K) : False := by
  have h := fifthJet c P a b K n hc h₁ h₂
  rw [hb, zero_mul, zero_mul] at h
  have ha := (mul_eq_zero.mp h.symm).resolve_left (ne_of_gt hK)
  rw [ha, mul_zero] at hr
  exact ne_of_gt hR hr.symm

/-- Half-sphere limit with p,q proportional to ±x+ετ. -/
theorem hemisphereScale (R t u : ℝ) (hu : u^2 = 1 + t^2) :
    (R*u)^2 - R^2 = (R*t)^2 := by
  rw [mul_pow, hu]
  ring

end InverseScattering.OrthogonalWall
