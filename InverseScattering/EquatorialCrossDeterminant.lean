module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two-channel cross moments as a double integral -/

public section

open MeasureTheory

set_option autoImplicit false

namespace InverseScattering

private theorem integral_scalar_pair_difference {X : Type*} [MeasurableSpace X]
    (μ : Measure X) {f g h j : X → ℝ} (hf : Integrable f μ) (hg : Integrable g μ)
    (hh : Integrable h μ) (hj : Integrable j μ) (a b c d : ℝ) :
    (∫ t, (a * f t + b * g t) - (c * h t + d * j t) ∂μ) =
      (a * (∫ t, f t ∂μ) + b * (∫ t, g t ∂μ)) -
        (c * (∫ t, h t ∂μ) + d * (∫ t, j t ∂μ)) := by
  have hab : Integrable (fun t => a * f t + b * g t) μ :=
    (hf.const_mul a).add (hg.const_mul b)
  have hcd : Integrable (fun t => c * h t + d * j t) μ :=
    (hh.const_mul c).add (hj.const_mul d)
  rw [integral_sub hab hcd, integral_add (hf.const_mul a) (hg.const_mul b),
    integral_add (hh.const_mul c) (hj.const_mul d)]
  simp only [integral_const_mul]

/-- The exact two-channel Andréief identity for the determinant of the four
real cross moments. The measure can include the physical equatorial weight. -/
theorem two_mul_crossMoment_det_eq_integral_wedges {X : Type*} [MeasurableSpace X]
    (μ : Measure X) (F₁ F₂ H₁ H₂ : X → ℝ)
    (h₁₁ : Integrable (fun x => F₁ x * H₁ x) μ)
    (h₁₂ : Integrable (fun x => F₁ x * H₂ x) μ)
    (h₂₁ : Integrable (fun x => F₂ x * H₁ x) μ)
    (h₂₂ : Integrable (fun x => F₂ x * H₂ x) μ) :
    2 * ((∫ x, F₁ x * H₁ x ∂μ) * (∫ x, F₂ x * H₂ x ∂μ) -
      (∫ x, F₁ x * H₂ x ∂μ) * (∫ x, F₂ x * H₁ x ∂μ)) =
    ∫ s, (∫ t, (F₁ s * F₂ t - F₂ s * F₁ t) *
      (H₁ s * H₂ t - H₂ s * H₁ t) ∂μ) ∂μ := by
  let u := fun x => F₁ x * H₁ x
  let v := fun x => F₂ x * H₂ x
  let w := fun x => F₁ x * H₂ x
  let z := fun x => F₂ x * H₁ x
  have hpoint (s t : X) : (F₁ s * F₂ t - F₂ s * F₁ t) *
      (H₁ s * H₂ t - H₂ s * H₁ t) =
        (u s * v t + v s * u t) - (w s * z t + z s * w t) := by
    dsimp [u, v, w, z]
    ring
  have hinner (s : X) : (∫ t, (F₁ s * F₂ t - F₂ s * F₁ t) *
      (H₁ s * H₂ t - H₂ s * H₁ t) ∂μ) =
        ((∫ t, v t ∂μ) * u s + (∫ t, u t ∂μ) * v s) -
          ((∫ t, z t ∂μ) * w s + (∫ t, w t ∂μ) * z s) := by
    simp only [hpoint]
    rw [integral_scalar_pair_difference μ h₂₂ h₁₁ h₂₁ h₁₂]
    ring
  simp_rw [hinner]
  rw [integral_scalar_pair_difference μ h₁₁ h₂₂ h₁₂ h₂₁]
  change 2 * ((∫ x, u x ∂μ) * (∫ x, v x ∂μ) -
    (∫ x, w x ∂μ) * (∫ x, z x ∂μ)) = _
  ring

/-- The absolute determinant of the two-by-two cross-moment matrix is
at most half its squared Frobenius norm. -/
theorem two_mul_abs_twoByTwoDet_le_sq_norm (a b c d : ℝ) :
    2 * |a * d - b * c| ≤ a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 := by
  rw [mul_comm 2]
  by_cases h : 0 ≤ a * d - b * c
  · rw [abs_of_nonneg h]
    nlinarith only [sq_nonneg (a - d), sq_nonneg (b + c)]
  · rw [abs_of_neg (lt_of_not_ge h)]
    nlinarith only [sq_nonneg (a + d), sq_nonneg (b - c)]

end InverseScattering
