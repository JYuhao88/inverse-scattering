module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring

/-! Algebra in the two-period reduction for one toroidal obstacle.
Rows are the values, a radial derivative and an axial derivative.
The analytic continuation and the rank argument are paper proofs. -/

public section
set_option autoImplicit false
namespace InverseScattering.RingPeriods

def volume (a b c d e f g h i : ℂ) : ℂ :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

theorem transport (a b c d e f g h i p q r s : ℂ) :
    volume a (p*b+q*c) (r*b+s*c) d (p*e+q*f) (r*e+s*f) g (p*h+q*i) (r*h+s*i)
      = (p*s-q*r) * volume a b c d e f g h i := by
  unfold volume
  ring

theorem tangent (m n a d g h i : ℂ) :
    volume a (n*a) (m*a) d (n*d) (m*d) g h i = 0 := by
  unfold volume
  ring

/-- Multiply the derivative row by the radius so that the logarithmic
derivative contributes its residue without introducing a division. -/
theorem regularize (a b c d e f g h i L x : ℂ) :
    volume a b (c-L*b) (x*d) (x*e) (x*f-L*x*e-b) g h (i-L*h) =
      volume a b c (x*d) (x*e) (x*f-b) g h i := by
  unfold volume
  ring

/-- On the affine chart T=F(g,1,-h-log x), evaluate the radial row
using x times the derivative. The variables X and Z are F derivatives. -/
theorem affine_chart (F X Z g gx gz h hx hz x L : ℂ) :
    volume (F*g) F (-F*(h+L))
      (x*(X*g+F*gx)) (x*X) (-x*X*(h+L)-F*(x*hx+1))
      (Z*g+F*gz) Z (-Z*(h+L)-F*hz) =
      F^3*(x*gx*hz-gz*(x*hx+1)) := by
  unfold volume
  ring

end InverseScattering.RingPeriods
