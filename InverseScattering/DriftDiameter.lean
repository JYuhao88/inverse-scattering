module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Ring

/-! # Diameter coefficient of the quadratic drift
The two multiplier equations are the angular inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.DriftDiameter

theorem diameter (c s t p q : ℝ)
    (hp : (1-s)*p = t-c) (hq : (1+s)*q = -t-c) :
    (1-s^2)*(1-p*q+t*(q-p)) = 1-c^2-s^2-t^2+2*c*s*t := by
  calc
    _ = 1-s^2 - ((1-s)*p)*((1+s)*q) +
          t*((1-s)*((1+s)*q)-(1+s)*((1-s)*p)) := by ring
    _ = _ := by rw [hp, hq]; ring

theorem gram (a b c x y z u v w : ℝ)
    (he : a^2+b^2+c^2 = 1) (hd : x^2+y^2+z^2 = 1)
    (hn : u^2+v^2+w^2 = 1) :
    ((b*z-c*y)*u+(c*x-a*z)*v+(a*y-b*x)*w)^2 =
    1 - (a*x+b*y+c*z)^2 - (a*u+b*v+c*w)^2 - (x*u+y*v+z*w)^2 +
        2*(a*x+b*y+c*z)*(a*u+b*v+c*w)*(x*u+y*v+z*w) := by
  calc
    _ = (a^2+b^2+c^2)*(x^2+y^2+z^2)*(u^2+v^2+w^2) -
        (u^2+v^2+w^2)*(a*x+b*y+c*z)^2 - (x^2+y^2+z^2)*(a*u+b*v+c*w)^2 -
        (a^2+b^2+c^2)*(x*u+y*v+z*w)^2 +
        2*(a*x+b*y+c*z)*(a*u+b*v+c*w)*(x*u+y*v+z*w) := by ring
    _ = _ := by rw [he, hd, hn]; ring

theorem obstruction (c s t p q h : ℝ)
    (hp : (1-s)*p = t-c) (hq : (1+s)*q = -t-c)
    (hg : h^2 = 1-c^2-s^2-t^2+2*c*s*t) (hh : h ≠ 0) :
    1-p*q+t*(q-p) ≠ 0 := by
  intro hz
  have hD := diameter c s t p q hp hq
  rw [hz, mul_zero, ← hg] at hD
  exact hh (sq_eq_zero_iff.mp hD.symm)

end InverseScattering.DriftDiameter
