module

public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Ring

/-! # Conservation of the meridional Helmholtz current -/

public section

open scoped ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- The real alternating pairing giving one component of the complex current. -/
@[expose] def meridionalCurrentComponent (u v : ℂ) : ℝ :=
  u.re * v.im - u.im * v.re

theorem meridionalCurrentComponent_eq_im_conj_mul (u v : ℂ) :
    meridionalCurrentComponent u v = (conj u * v).im := by
  simp [meridionalCurrentComponent, Complex.mul_im, sub_eq_add_neg]

@[simp] theorem meridionalCurrentComponent_mk (v w dv dw : ℝ) :
    meridionalCurrentComponent ⟨v, w⟩ ⟨dv, dw⟩ = v * dw - w * dv :=
  rfl

@[simp] theorem meridionalCurrentComponent_self (u : ℂ) :
    meridionalCurrentComponent u u = 0 := by
  rw [meridionalCurrentComponent, mul_comm u.im, sub_self]

@[simp] theorem meridionalCurrentComponent_zero_right (u : ℂ) :
    meridionalCurrentComponent u 0 = 0 := by
  simp [meridionalCurrentComponent]

@[simp] theorem meridionalCurrentComponent_zero_left (u : ℂ) :
    meridionalCurrentComponent 0 u = 0 := by
  simp [meridionalCurrentComponent]

theorem meridionalCurrentComponent_add_right (u v w : ℂ) :
    meridionalCurrentComponent u (v + w) =
      meridionalCurrentComponent u v + meridionalCurrentComponent u w := by
  simp only [meridionalCurrentComponent, Complex.add_re, Complex.add_im]
  ring

theorem meridionalCurrentComponent_smul_right (c : ℝ) (u v : ℂ) :
    meridionalCurrentComponent u (c • v) = c * meridionalCurrentComponent u v := by
  simp only [meridionalCurrentComponent, Complex.smul_re, Complex.smul_im]
  ring

/-- On an even–odd reflection plane, the axial current is the real
pairing of the even field and the odd normal derivative. -/
theorem meridionalCurrentComponent_I_mul_right (u v : ℂ) :
    meridionalCurrentComponent u (Complex.I * v) = (conj u * v).re := by
  simp [meridionalCurrentComponent, Complex.mul_re, Complex.mul_im, sub_eq_add_neg]

/-- Differentiating a directional current only contributes the second
derivative of the field, since the pairing of the first derivative with
itself vanishes. -/
theorem hasDerivAt_meridionalCurrentComponent {f df ddf : ℝ → ℂ} {x : ℝ}
    (hf : HasDerivAt f (df x) x) (hdf : HasDerivAt df (ddf x) x) :
    HasDerivAt (fun t => meridionalCurrentComponent (f t) (df t))
      (meridionalCurrentComponent (f x) (ddf x)) x := by
  have hRe : HasDerivAt (fun t => (f t).re) (df x).re x :=
    Complex.reCLM.hasFDerivAt.comp_hasDerivAt x hf
  have hIm : HasDerivAt (fun t => (f t).im) (df x).im x :=
    Complex.imCLM.hasFDerivAt.comp_hasDerivAt x hf
  have hdRe : HasDerivAt (fun t => (df t).re) (ddf x).re x :=
    Complex.reCLM.hasFDerivAt.comp_hasDerivAt x hdf
  have hdIm : HasDerivAt (fun t => (df t).im) (ddf x).im x :=
    Complex.imCLM.hasFDerivAt.comp_hasDerivAt x hdf
  change HasDerivAt (fun t => (f t).re * (df t).im - (f t).im * (df t).re) _ x
  apply (HasDerivAt.fun_sub (hRe.fun_mul hdIm) (hIm.fun_mul hdRe)).congr_deriv
  simp only [meridionalCurrentComponent]
  ring

/-- On a patch where the real component is nonzero, the derivative of
the imaginary-to-real ratio is the current divided by the real square. -/
theorem hasDerivAt_meridional_phase_ratio {f : ℝ → ℂ} {df : ℂ} {x : ℝ}
    (hf : HasDerivAt f df x) (h : (f x).re ≠ 0) :
    HasDerivAt (fun t => (f t).im / (f t).re)
      (meridionalCurrentComponent (f x) df / (f x).re ^ 2) x := by
  have hRe : HasDerivAt (fun t => (f t).re) df.re x :=
    Complex.reCLM.hasFDerivAt.comp_hasDerivAt x hf
  have hIm : HasDerivAt (fun t => (f t).im) df.im x :=
    Complex.imCLM.hasFDerivAt.comp_hasDerivAt x hf
  simpa only [meridionalCurrentComponent, mul_comm df.im (f x).re] using hIm.fun_div hRe h

/-- At a point off the symmetry axis, the reduced Helmholtz equation
implies the divergence equation for the radius-weighted meridional current.
The hypotheses are the actual radial and axial partial derivatives and the
reduced equation after multiplication by the radius. -/
theorem meridionalCurrent_weighted_divergence_zero
    {u ur uz urr uzz : ℝ → ℝ → ℂ} {r z k : ℝ}
    (hr : HasDerivAt (fun t => u t z) (ur r z) r)
    (hrr : HasDerivAt (fun t => ur t z) (urr r z) r)
    (hz : HasDerivAt (u r) (uz r z) z)
    (hzz : HasDerivAt (uz r) (uzz r z) z)
    (hPDE : r • (urr r z + uzz r z + k ^ 2 • u r z) + ur r z = 0) :
    deriv (fun t => t * meridionalCurrentComponent (u t z) (ur t z)) r +
      deriv (fun t => r * meridionalCurrentComponent (u r t) (uz r t)) z = 0 := by
  have hR := ((hasDerivAt_id' r).fun_mul
    (hasDerivAt_meridionalCurrentComponent (ddf := fun t => urr t z) hr hrr)).deriv
  have hZ := ((hasDerivAt_meridionalCurrentComponent (ddf := uzz r) hz hzz).const_mul r).deriv
  have hEq := congrArg (meridionalCurrentComponent (u r z)) hPDE
  simp only [meridionalCurrentComponent_add_right, meridionalCurrentComponent_smul_right,
    meridionalCurrentComponent_self, meridionalCurrentComponent_zero_right, mul_zero, add_zero]
    at hEq
  rw [hR, hZ]
  linear_combination hEq

end InverseScattering
