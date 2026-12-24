module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Two-row separation of the first-pole model

Round 1491. We use the averaged source columns, and only the special
input on which the norm bound must hold. Neither the norm certificates
nor the limiting absorption and shape arguments are assumed formalized.
-/

public section
set_option autoImplicit false

namespace InverseScattering.PoleContraction

/-- In each row, the averaged contact identity replaces the measured
    term p by the corresponding row of M times y. -/
theorem rowImage {x z y t a b p q w : ℝ} (fit : p = a*y+b*t)
    (last : w = x - (a*x+b*z) + p - q) :
    (2*a-1)*((x-y)/2) + (2*b)*((z-t)/2) + q + w = (x+y)/2 := by
  rw [last, fit]
  ring

theorem separation {x z y t a b c d p r q s w v h I : ℝ}
    (fit₁ : p = a*y+b*t) (fit₂ : r = d*t+c*y)
    (last₁ : w = x - (a*x+b*z) + p - q)
    (last₂ : v = z - (d*z+c*x) + r - s)
    (optical : x*y + z*t = I) (modes : 1+h ≤ I)
    (contraction :
        ((2*a-1)*((x-y)/2) + (2*b)*((z-t)/2) + q + w)^2 +
        ((2*d-1)*((z-t)/2) + (2*c)*((x-y)/2) + s + v)^2 <
        ((x-y)/2)^2 + ((z-t)/2)^2 + h + 1) : False := by
  rw [rowImage fit₁ last₁, rowImage fit₂ last₂] at contraction
  linarith

/-- Rational part of the comparison for the l=1 shell root.
    p is pi, t is the tangent of the difference of arctangents. -/
theorem shellMargin {p t : ℝ} (lo : 3141/1000 ≤ p) (hi : p ≤ 3142/1000)
    (eq : t*(1+643/100*p) = 643/100-p) :
    643/100 - 2*p < (3/20 : ℝ) - (3/20 : ℝ)^3/3 ∧
    (3/20 : ℝ) < t := by
  constructor
  · linarith
  · have ht : 0 < (t-3/20)*(1+643/100*p) := by linarith
    have hp : 0 ≤ 1+643/100*p := by linarith
    exact sub_pos.mp (pos_of_mul_pos_left ht hp)

end InverseScattering.PoleContraction
