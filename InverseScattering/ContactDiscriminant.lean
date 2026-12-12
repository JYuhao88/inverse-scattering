module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # A quadratic test on the complex tangent plane of a common sheet

B and A are symmetric bilinear forms, possibly in a nonorthogonal basis.
B is the metric, A is the tangential Hessian. No positivity assumption. -/

public section
set_option autoImplicit false
namespace InverseScattering

/-- Discriminant of det(A - z B), without a denominator. -/
noncomputable def contactDiscriminant (s t u a b c : ℂ) :=
  (a*u+c*s-2*b*t)^2 - 4*(s*u-t^2)*(a*c-b^2)

/-- An isotropic direction in the tangent metric on which the Hessian also
vanishes forces a repeated generalized principal value. Includes x=0. -/
theorem contactDiscriminant_null {s t u a b c x y : ℂ}
    (hv : x ≠ 0 ∨ y ≠ 0) (hg : s*x^2+2*t*x*y+u*y^2=0)
    (hh : a*x^2+2*b*x*y+c*y^2=0) :
    contactDiscriminant s t u a b c = 0 := by
  unfold contactDiscriminant
  by_cases hx : x = 0
  · subst x
    have hy := hv.resolve_left (by simp)
    simp [hy] at hg hh
    rw [hg, hh]
    ring
  have hs : s = -(2*t*(y/x)+u*(y/x)^2) := by
    field_simp
    linear_combination hg
  have ha : a = -(2*b*(y/x)+c*(y/x)^2) := by
    field_simp
    linear_combination hh
  rw [hs, ha]
  ring

/-- Cross-multiplication for the endomorphism B⁻¹A in arbitrary coordinates.
The two diagonal entries of the numerator are au-bt and cs-bt. -/
theorem contactDiscriminant_metric (s t u a b c : ℂ) :
    contactDiscriminant s t u a b c =
      ((u*a-t*b) - (s*c-t*b))^2 + 4*(u*b-t*c)*(s*b-t*a) := by
  unfold contactDiscriminant
  ring

/-- If an edge test is proportional to its geometric counterpart, the
discriminant transfers with weight two; an arbitrary gradient scale is allowed. -/
theorem contactDiscriminant_scale (s t u a b c f : ℂ) :
    contactDiscriminant s t u (f*a) (f*b) (f*c) =
      f^2 * contactDiscriminant s t u a b c := by
  unfold contactDiscriminant
  ring

/-- Elimination of the normal from the two contact derivatives. Here B and L
denote the pairings of the complex gradient with the two tangent directions. -/
theorem contactDiscriminant_transport {i c κ σ B L H W : ℂ}
    (hi : i^2 = -1) (hc : c ≠ 0) (hn : L ≠ 0)
    (hb : (1+c*κ)*B+(H-i*c*σ)*L=0) (hw : i*c*B+W*L=0) :
    H + i*(κ+1/c)*W = i*c*σ := by
  field_simp
  apply mul_right_cancel₀ hn
  linear_combination c*hb + i*(1+c*κ)*hw - c*(1+c*κ)*B*hi

end InverseScattering
