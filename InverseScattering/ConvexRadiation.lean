module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Polynomial identities for the outgoing curvature estimate. -/

public section
set_option autoImplicit false

namespace InverseScattering.ConvexRadiation

/-- Tangential inner products pp,pq,qq and normal cosines c,d. -/
theorem phase (pp pq qq c d : ℝ)
    (hp : pp + c^2 = 1) (hq : qq + d^2 = 1) :
    d*(pp-pq) + c*(pq-qq) = (d-c)*(1+c*d-pq) := by
  rw [show pp = 1-c^2 by linarith, show qq = 1-d^2 by linarith]
  ring

theorem distance (pp pq c d : ℝ) (hp : pp + c^2 = 1) :
    c*(1+c*d-pq) + (d*pp+c*pq) = 2*d-(d-c) := by
  rw [show pp = 1-c^2 by linarith]
  ring

/-- With principal direction 1 and stereographic variables a=x+iy and b=z+it,
compare real tangential divergence with the complex kernel after multiplication
by the common denominator |1-a*conj(b)|^4. -/
theorem curvature (x y z t : ℝ) :
    let A := x^2+y^2
    let B := z^2+t^2
    let m := x*z+y*t
    let n := y*z-x*t
    ((1-A)*(1-B)-4*x*z)*((1-m)^2+n^2) + 2*(x*(1-B)+z*(1-A))^2 =
      ((1+x^2-y^2)*(1+z^2-t^2)+4*x*y*z*t)*((1-m)^2-n^2)
      - (2*x*y*(1+z^2-t^2)-2*z*t*(1+x^2-y^2))*2*(1-m)*n := by
  dsimp only
  ring

theorem evenMoment (a b u v : ℝ) :
    a^2*(u+v)^2+b^2*(u-v)^2 =
      2*a*b*(u^2-v^2)+((a-b)*u+(a+b)*v)^2 := by
  ring

end InverseScattering.ConvexRadiation
