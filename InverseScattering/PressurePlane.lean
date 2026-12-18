module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two real columns in a critical plane

The single layer, momentum identities, orthonormal frame and spectral
norm estimates are analytic inputs. The calculations below use inverse
stretch factors r and s with r ≥ s > 0 and r*s = 1.
-/

public section
set_option autoImplicit false

namespace InverseScattering.PressurePlane

/-- Determinant one separates the isotropic and anisotropic stretches. -/
theorem stretches (r s h : ℝ) (hrs : r*s = 1) (hh : r-s = h) :
    (r+s)^2 = 4+h^2 := by
  rw [← hh]
  linarith only [hrs]

/-- Project the second moment on a unit eigenvector for the extremal
eigenvalue. The bilinear pressure bounds the difference of stretches. -/
theorem upper (r s x y b h g t : ℝ)
    (hrs : r*s = 1) (hord : s ≤ r) (hs : 0 ≤ s)
    (hp : r-s ≤ h) (hgap : x-y ≤ g) (hg : 0 ≤ g)
    (ht : 0 ≤ x+y) (htot : x+y = t)
    (hmom : b ≤ r*x+s*y) :
    2*b ≤ (2+h)*t+h*g := by
  have hs1 : s ≤ 1 := by
    by_contra! hw
    nlinarith only [hw, hrs, mul_le_mul_of_nonneg_right hord hs]
  have hsum : r+s ≤ 2+h := by linarith only [hs1, hp]
  have h1 := mul_le_mul_of_nonneg_right hsum ht
  have h2 := mul_le_mul_of_nonneg_left hgap (sub_nonneg.mpr hord)
  have h3 := mul_le_mul_of_nonneg_right hp hg
  rw [← htot]
  linarith only [h1, h2, h3, hmom]

/-- If both projected angular fluxes have lower bounds, the square of
the longitudinal reading controls their product. -/
theorem lower (r s x y b : ℝ) (hrs : r*s = 1)
    (heq : b = r*x+s*y) : 4*x*y ≤ b^2 := by
  have h := congrArg (fun z : ℝ => z*x*y) hrs
  change r*s*x*y = 1*x*y at h
  rw [heq]
  linarith only [h, sq_nonneg (r*x-s*y)]

end InverseScattering.PressurePlane
