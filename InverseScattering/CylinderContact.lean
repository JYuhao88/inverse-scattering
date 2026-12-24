module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Nonnegative curvatures and a finite enclosing cylinder

Round 1489. The PDE reductions, Bessel series estimates and interval
enclosures are separate arguments. This file proves the algebra used to
reject a contact and verifies the rational margins of the spectral test.
-/

public section
set_option autoImplicit false

namespace InverseScattering.CylinderContact

theorem noContact {a b c h : ℝ} (ha : 0 < a) (hc : 0 < c)
    (ht : 0 ≤ b ∨ b^2 < a*c) (hh : 0 ≤ h) :
    0 < a + 2*b*h + c*h^2 := by
  rcases ht with hb | hb
  · positivity
  · have hi : 0 < c * (a + 2*b*h + c*h^2) := by
      nlinarith [sq_nonneg (c*h+b)]
    exact pos_of_mul_pos_right hi hc.le

theorem contactElimination {x y z u v w e h : ℝ}
    (hx : 0 < x-e*u) (hz : 0 < z-e*w)
    (hcross : 0 ≤ y-e*v ∨ (y-e*v)^2 < (x-e*u)*(z-e*w))
    (hh : 0 ≤ h) (fit : x+2*h*y+h^2*z ≤ e*(u+2*h*v+h^2*w)) :
    False := by
  have hp := noContact hx hz hcross hh
  linarith

theorem radialConstants :
    let u : ℝ := (383/200 : ℝ)^2
    0 < 1-u/3+u^2/24-u^3/360 ∧
    0 < 1-u/2+u^2/12-u^3/144+u^4/2880-u^5/86400+u^6/3628800-u^7/203212800 := by
  norm_num

theorem cylinderThird {j₀ j₁ p : ℝ}
    (h₀ : 2 ≤ j₀) (h₁ : 383/100 ≤ j₁) (hp : 314/100 ≤ p) :
    1 < (j₀/4)^2 + 9*(p/(107/10))^2 ∧
    1 < (j₁/4)^2 + (p/(107/10))^2 := by
  have sp : (314/100 : ℝ)^2 ≤ p^2 := by nlinarith
  constructor
  · have h : (2 : ℝ)^2 ≤ j₀^2 := by nlinarith
    linarith
  · have h : (383/100 : ℝ)^2 ≤ j₁^2 := by nlinarith
    linarith

end InverseScattering.CylinderContact
