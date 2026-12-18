module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two real Gram forms on a common plane

After rotating the physical phases the first Gram form is diagonal.
The two flux identities and positivity of the Gram forms are inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering.RigidFlux

def mixed (x y z a b c : ℝ) : ℝ := x*c + z*a - 2*y*b

/-- The mixed determinant descends to a quadratic form on the exterior square. -/
theorem congruence (x y z a b c p q r s : ℝ) :
    mixed (p^2*x + 2*p*q*y + q^2*z) (p*r*x + (p*s+q*r)*y + q*s*z)
      (r^2*x + 2*r*s*y + s^2*z)
      (p^2*a + 2*p*q*b + q^2*c) (p*r*a + (p*s+q*r)*b + q*s*c)
      (r^2*a + 2*r*s*b + s^2*c) =
    (p*s-q*r)^2 * mixed x y z a b c := by
  unfold mixed
  ring

/-- The product of the two fluxes bounds the mixed determinant.
The extra term handles a second Gram form of rank one. -/
theorem gap (x z a c m t u : ℝ) (ht : t = x+z) (hu : u = a+c)
    (hx : m ≤ x) (hz : m ≤ z) (ha : 0 ≤ a) (hc : 0 ≤ c) :
    mixed x 0 z a 0 c + m*u ≤ t*u := by
  rw [ht, hu]
  unfold mixed
  nlinarith only [mul_nonneg (sub_nonneg.mpr hx) ha, mul_nonneg (sub_nonneg.mpr hz) hc]

/-- Exact discriminant identity for the sharper product inequality. -/
theorem discriminant (x z a b c t u : ℝ) (ht : t = x+z) (hu : u = a+c) :
    (t*u - mixed x 0 z a b c)^2 - 4*(x*z)*(a*c-b^2) =
      (x*a-z*c)^2 + 4*x*z*b^2 := by
  rw [ht, hu]
  unfold mixed
  ring

end InverseScattering.RigidFlux
