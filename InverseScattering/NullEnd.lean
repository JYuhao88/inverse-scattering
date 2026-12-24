module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Coefficients in the null-coordinate changes and two-phase pressure test.
The energy, holomorphic continuation and boundary regularity are not assumed here. -/

public section
set_option autoImplicit false
namespace InverseScattering.NullEnd

theorem changeDistance (s t h a b v : ℂ) :
    (s - h^2*t - a)*(t-b) + (h*t - v)^2 =
      (s - a + h^2*b - 2*h*v)*t - (s-a)*b + v^2 := by ring

theorem tube (s x y p q : ℝ) :
    (s - ((p^2-q^2)*x - 2*p*q*y))*x - (p*y+q*x)^2 =
        s*x - p^2*(x^2+y^2) := by ring

theorem shiftedPhase (S W c b d : ℂ) (hc : c ≠ 0) :
    (W - S/(2*c))^2 - (S^2/(4*c^2)-b*S^2-d) =
       W^2 - S*W/c + b*S^2 + d := by
  field_simp
  ring

theorem mismatch (q z a b l : ℂ) (hb : b ≠ 0)
    (ha : a = l*b) (hl : q ≠ l*z) :
    q*b - z*a ≠ 0 := by
  rw [ha, show q*b - z*(l*b) = (q-l*z)*b by ring]
  exact mul_ne_zero (sub_ne_zero.mpr hl) hb

theorem dyadicContradiction (x r l c : ℝ) (hr : 3*c < r^2) (hx : 0 < x)
    (hl : 3*l < 2*x) (he : (x-l)*r^2 ≤ c*x) : False := by
  have h := mul_lt_mul_of_pos_right hr hx
  have j := mul_le_mul_of_nonneg_right (le_of_lt hl) (sq_nonneg r)
  linarith only [he,h,j]

end InverseScattering.NullEnd
