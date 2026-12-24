module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring

/-! Polynomial part of the boundary pressure test. Derivatives in t have
already been expanded. No analytic continuation or PDE claim is used. -/
public section
set_option autoImplicit false
namespace InverseScattering.WallCurrentPencil

theorem quadratic (a b c d e f t : ℂ) :
    (a+b*t+c*t^2)*(e+2*f*t) - (d+e*t+f*t^2)*(b+2*c*t) =
    (a*e-b*d)+2*(a*f-c*d)*t+(b*f-c*e)*t^2 := by
  ring

theorem cubic (t u v : ℂ) :
    (t^2+v)*(3*t^2+u) - (t^3+u*t)*(2*t) =
    t^4 + (3*v-u)*t^2 + u*v := by
  ring

theorem twoCubics (t : ℂ) :
    (t^2+1)*(3*t^2+3) - (t^3+3*t)*(2*t) =
    (t^2-1)*(3*t^2-3) - (t^3-3*t)*(2*t) := by
  ring

end InverseScattering.WallCurrentPencil

