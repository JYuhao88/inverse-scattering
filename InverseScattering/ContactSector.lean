module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebra for the tangent cone at two contacts and the nonumbilic wall test.
The analytic continuation and boundary measure arguments are external inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.ContactSector
open Complex

/-- A movable point on the circle tests one negative square in the trace. -/
theorem shiftedTrace (a b η p q : ℝ)
    (hη : 0 < η) (hb : b * η < 1) (hpq : 0 < p^2 + q^2) :
    (a - η*p*p + b*(η*p)^2) + (-a - η*q*q + b*(η*q)^2) < 0 := by
  have h := mul_pos (mul_pos hη (sub_pos.mpr hb)) hpq
  linarith only [h]

/-- In principal axes the feasible real cone has opening strictly below π/2. -/
theorem narrowSector (a b x y : ℝ) (ha : 0 ≤ a) (ht : a + b < 0)
    (hc : 0 ≤ a*x^2 + b*y^2) (hne : 0 < x^2 + y^2) : y^2 < x^2 := by
  by_contra! h
  have hy : 0 < y^2 := by linarith only [hne,h]
  have ht' := mul_neg_of_neg_of_pos ht hy
  have hxy := mul_le_mul_of_nonneg_left h ha
  linarith only [ht',hxy,hc]

/-- In an orthonormal tangent frame the discriminant detects both null lines. -/
theorem nullProduct (l a b c : ℂ) :
    2*((l^2*a)^2 + 2*(l^2*b)^2 + (l^2*c)^2) - (l^2*a + l^2*c)^2
      = l^4 * (a-c+2*I*b) * (a-c-2*I*b) := by
  linear_combination 4*l^4*b^2*I_sq

/-- If both the ray and angular direction annihilate a covector, it is null. -/
theorem criticalNormal (a b c : ℂ) (hr : a + I*b = 0) (hc : c = 0) :
    a^2 + b^2 + c^2 = 0 := by
  linear_combination (a - I*b)*hr + b^2*I_sq + c*hc

end InverseScattering.ContactSector
