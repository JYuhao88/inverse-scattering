module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Real moment elimination for the two-sphere test. The weak PDE identities,
spectral interpretation and compactness arguments are separate hypotheses. -/

public section

set_option autoImplicit false

namespace InverseScattering.ProjectedChamber

/-- Recover the signed first moment without assuming equal radii. -/
theorem first (c g e u l v : ℝ)
    (r : 2*(c+g)*u = e*(l+2*v))
    (s : (c+e^2)*l = 2*g*(e*u-v)) :
    (c+e^2+g)*c*u = e*(c+e^2-g)*v := by
  linear_combination ((c+e^2)/2)*r + (e/2)*s

/-- This moment can have either sign. -/
theorem second (c g e u l v : ℝ)
    (r : 2*(c+g)*u = e*(l+2*v))
    (s : (c+e^2)*l = 2*g*(e*u-v)) :
    (c+e^2+g)*c*l = 2*g*(e^2-c-g)*v := by
  linear_combination (g*e)*r + (c+g)*s

/-- The numerator is a sum of nonnegative terms, with one strictly positive. -/
theorem numerator (c g e : ℝ) (hc : 0 < c) (hg : 0 < g) :
    0 < (c+e^2+g)*g - (3*g-(c+e^2))*e^2 := by
  rw [show (c+e^2+g)*g - (3*g-(c+e^2))*e^2 =
    (g-e^2)^2 + c*g + c*e^2 by ring]
  exact add_pos_of_pos_of_nonneg (add_pos_of_nonneg_of_pos
    (sq_nonneg _) (mul_pos hc hg)) (mul_nonneg hc.le (sq_nonneg _))

/-- The primitive itself has strictly negative shifted quadratic form. -/
theorem negative (c g e u l v : ℝ) (hc : 0 < c) (hg : 0 < g) (hv : 0 < v)
    (r : 2*(c+g)*u = e*(l+2*v))
    (s : (c+e^2)*l = 2*g*(e*u-v)) :
    l - 2*e*u < 0 := by
  have h : (c+e^2+g)*c*(l-2*e*u) =
      -2*((c+e^2+g)*g - (3*g-(c+e^2))*e^2)*v := by
    linear_combination second c g e u l v r s - 2*e*(first c g e u l v r s)
  have hp : 0 < (c+e^2+g)*c :=
    mul_pos (add_pos (add_pos_of_pos_of_nonneg hc (sq_nonneg _)) hg) hc
  by_contra! hn
  linarith only [h, mul_nonneg hp.le hn, mul_pos (numerator c g e hc hg) hv]

end InverseScattering.ProjectedChamber
