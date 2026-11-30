module

public import InverseScattering.ReflectedChordSupport
public import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A conserved support expression for a transverse specular match -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- For two moving support points with a common normal, their separation
has tangential derivative. If the separation is along the reflected ray,
multiplying its normal component by the illumination factor gives zero
derivative. -/
theorem hasDerivAt_specularSupport_separation {n w : ℝ → E} {n' w' d : E} {t s : ℝ}
    (hn : HasDerivAt n n' t) (hw : HasDerivAt w w' t)
    (hunit : ‖n t‖ = 1) (hnTan : ⟪n', n t⟫_ℝ = 0)
    (hwTan : ⟪n t, w'⟫_ℝ = 0)
    (hRay : w t = s • reflectedChordDirection d (n t)) :
    HasDerivAt (fun u => -⟪d, n u⟫_ℝ * ⟪n u, w u⟫_ℝ) 0 t := by
  have hnormal : ⟪n t, n t⟫_ℝ = 1 := by simp [hunit]
  have hnr : ⟪n t, reflectedChordDirection d (n t)⟫_ℝ = -⟪d, n t⟫_ℝ := by
    rw [reflectedChordDirection, inner_sub_right, real_inner_smul_right, hnormal,
      real_inner_comm (n t) d]
    ring
  have hn'r : ⟪n', reflectedChordDirection d (n t)⟫_ℝ = ⟪d, n'⟫_ℝ := by
    rw [reflectedChordDirection, inner_sub_right, real_inner_smul_right, hnTan,
      mul_zero, sub_zero, real_inner_comm]
  have hnw : ⟪n t, w t⟫_ℝ = s * (-⟪d, n t⟫_ℝ) := by
    rw [hRay, real_inner_smul_right, hnr]
  have hn'w : ⟪n', w t⟫_ℝ = s * ⟪d, n'⟫_ℝ := by
    rw [hRay, real_inner_smul_right, hn'r]
  have hc_pos : HasDerivAt (fun u => ⟪d, n u⟫_ℝ) ⟪d, n'⟫_ℝ t := by
    simpa only [inner_zero_left, add_zero] using (hasDerivAt_const t d).inner ℝ hn
  have hc : HasDerivAt (fun u => -⟪d, n u⟫_ℝ) (-⟪d, n'⟫_ℝ) t :=
    hc_pos.neg
  have hg : HasDerivAt (fun u => ⟪n u, w u⟫_ℝ) (s * ⟪d, n'⟫_ℝ) t := by
    simpa only [hwTan, zero_add, add_zero, hn'w] using hn.inner ℝ hw
  convert hc.mul hg using 1
  rw [hnw]
  ring

/-- On a spherical reference wall, the separation identity becomes the
derivative of the product of illumination and support gap. -/
theorem hasDerivAt_specularSupport_product {n y : ℝ → E} {n' y' d : E} {t a s : ℝ}
    (hn : HasDerivAt n n' t) (hy : HasDerivAt y y' t)
    (hunit : ∀ u, ‖n u‖ = 1) (hnTan : ⟪n', n t⟫_ℝ = 0)
    (hyTan : ⟪n t, y'⟫_ℝ = 0)
    (hRay : y t = a • n t - s • reflectedChordDirection d (n t)) :
    HasDerivAt (fun u => -⟪d, n u⟫_ℝ * (a - ⟪n u, y u⟫_ℝ)) 0 t := by
  have hw := (hn.const_smul a).fun_sub hy
  have hnTan' : ⟪n t, n'⟫_ℝ = 0 := (real_inner_comm _ _).trans hnTan
  have hwTan : ⟪n t, a • n' - y'⟫_ℝ = 0 := by
    rw [inner_sub_right, real_inner_smul_right, hnTan', hyTan, mul_zero, sub_zero]
  have hwRay : a • n t - y t = s • reflectedChordDirection d (n t) := by
    rw [hRay, sub_sub_cancel]
  have h := hasDerivAt_specularSupport_separation hn hw (hunit t) hnTan hwTan hwRay
  simpa only [Pi.smul_apply, inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq,
    hunit, one_pow, mul_one] using h

end InverseScattering
