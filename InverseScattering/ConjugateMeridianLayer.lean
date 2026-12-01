module

public import InverseScattering.ComplexEscape
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A Green layer bound at two conjugate meridian points -/

public section

set_option autoImplicit false

open MeasureTheory

namespace InverseScattering

/-- A squared distance within \(CR\) of \(R^2\) controls the modulus and the
imaginary part of either square root. -/
theorem complexRootBounds_of_near_real_square {q w : ℂ} {R C : ℝ}
    (hR : 0 < R) (hmargin : 2 * C ≤ R) (hsq : w ^ 2 = q)
    (hclose : ‖q - (R : ℂ) ^ 2‖ ≤ C * R) :
    R / 2 ≤ ‖w‖ ∧ |w.im| ≤ C := by
  have hreal : |q.re - R ^ 2| ≤ C * R := by
    simpa only [Complex.sub_re, ← Complex.ofReal_pow, Complex.ofReal_re] using
      (Complex.abs_re_le_norm (q - (R : ℂ) ^ 2)).trans hclose
  have himag : |q.im| ≤ 2 * (R / 2) * C := by
    have h := (Complex.abs_im_le_norm (q - (R : ℂ) ^ 2)).trans hclose
    simp only [Complex.sub_im, ← Complex.ofReal_pow, Complex.ofReal_im, sub_zero] at h
    calc
      |q.im| ≤ C * R := h
      _ = _ := by ring
  have hreal' : (R / 2) ^ 2 ≤ q.re := by
    have hprod := mul_le_mul_of_nonneg_right hmargin hR.le
    nlinarith only [neg_le_abs (q.re - R ^ 2), hreal, hprod, sq_nonneg R]
  have hrhalf : 0 < R / 2 := half_pos hR
  by_cases hw : 0 ≤ w.re
  · obtain ⟨hL, hI⟩ := complexRootBounds_of_squaredDistance hrhalf hsq hw hreal' himag
    exact ⟨(hL.trans (le_abs_self _)).trans (Complex.abs_re_le_norm w), hI⟩
  · have hsq' : (-w) ^ 2 = q := by simpa only [neg_sq] using hsq
    have hw' : 0 ≤ (-w).re := by simpa only [Complex.neg_re] using neg_nonneg.mpr (le_of_not_ge hw)
    obtain ⟨hL, hI⟩ := complexRootBounds_of_squaredDistance hrhalf hsq' hw' hreal' himag
    have hnorm := (hL.trans (le_abs_self _)).trans (Complex.abs_re_le_norm (-w))
    exact ⟨by simpa only [norm_neg] using hnorm, by simpa only [Complex.neg_im, abs_neg] using hI⟩

/-- The uniform kernel estimate holds on both square-root sheets. -/
theorem norm_complexOutgoingKernel_le_of_near_real_square {q w : ℂ} {R C k : ℝ}
    (hk : 0 ≤ k) (hR : 0 < R) (hmargin : 2 * C ≤ R) (hsq : w ^ 2 = q)
    (hclose : ‖q - (R : ℂ) ^ 2‖ ≤ C * R) :
    ‖Complex.exp ((k : ℂ) * w * Complex.I) / w‖ ≤ 2 * Real.exp (k * C) / R := by
  obtain ⟨hnorm, him⟩ := complexRootBounds_of_near_real_square hR hmargin hsq hclose
  rw [norm_div, Complex.norm_exp_mul_I]
  have hExp : Real.exp (-((k : ℂ) * w).im) ≤ Real.exp (k * C) := by
    apply Real.exp_le_exp.mpr
    rw [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero, ← mul_neg]
    exact mul_le_mul_of_nonneg_left ((neg_le_abs _).trans him) hk
  calc
    _ ≤ Real.exp (k * C) / ‖w‖ := div_le_div_of_nonneg_right hExp (norm_nonneg w)
    _ ≤ Real.exp (k * C) / (R / 2) :=
      div_le_div_of_nonneg_left (Real.exp_pos _).le (half_pos hR) hnorm
    _ = _ := by ring

/-- The same bound yields an \(L^1\) estimate for the actual source integral.
A factor \(1/(4\pi)\) in the fundamental solution can be included in the density. -/
theorem norm_integral_complexOutgoingKernel_le_of_near_real_square
    {A : Type*} [MeasurableSpace A] (μ : Measure A) {g q w : A → ℂ}
    (hg : Integrable g μ) {R C k : ℝ} (hk : 0 ≤ k) (hR : 0 < R)
    (hmargin : 2 * C ≤ R)
    (htail : ∀ᵐ a ∂μ, w a ^ 2 = q a ∧ ‖q a - (R : ℂ) ^ 2‖ ≤ C * R) :
    ‖∫ a, g a * (Complex.exp ((k : ℂ) * w a * Complex.I) / w a) ∂μ‖ ≤
      (2 * Real.exp (k * C) / R) * ∫ a, ‖g a‖ ∂μ := by
  rw [← integral_const_mul]
  apply norm_integral_le_of_norm_le (hg.norm.const_mul _)
  filter_upwards [htail] with a ha
  rw [norm_mul, mul_comm ‖g a‖]
  exact mul_le_mul_of_nonneg_right
    (norm_complexOutgoingKernel_le_of_near_real_square hk hR hmargin ha.1 ha.2) (norm_nonneg _)

/-- The incident moduli at conjugate arguments have product one. -/
theorem norm_conjugate_incident_phases_mul (k : ℝ) (z : ℂ) :
    ‖Complex.exp ((k : ℂ) * z * Complex.I)‖ *
      ‖Complex.exp ((k : ℂ) * starRingEnd ℂ z * Complex.I)‖ = 1 := by
  rw [Complex.norm_exp_mul_I, Complex.norm_exp_mul_I, ← Real.exp_add]
  simp [Complex.mul_im, Complex.conj_im]

/-- Two layers below unit norm cannot both cancel incidence at conjugate
arguments, regardless of the sheets used in the two layer integrals. -/
theorem conjugate_incident_phases_ne_two_small_values {k : ℝ} {z a b : ℂ}
    (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) :
    ¬ (Complex.exp ((k : ℂ) * z * Complex.I) = a ∧
       Complex.exp ((k : ℂ) * starRingEnd ℂ z * Complex.I) = b) := by
  rintro ⟨hza, hzb⟩
  have hprod : ‖a‖ * ‖b‖ < 1 := calc
    _ ≤ ‖a‖ * 1 := mul_le_mul_of_nonneg_left hb.le (norm_nonneg _)
    _ < 1 := by simpa only [mul_one] using ha
  rw [← hza, ← hzb, norm_conjugate_incident_phases_mul] at hprod
  exact (lt_irrefl _ hprod)

/-- Quantitative contradiction for two actual layer integrals at conjugate
incident arguments. The two continued square roots may use independent sheets. -/
theorem conjugate_incident_phases_ne_two_near_real_layers
    {A : Type*} [MeasurableSpace A] (μ : Measure A)
    {g q₁ w₁ q₂ w₂ : A → ℂ} (hg : Integrable g μ) {R C k : ℝ}
    (hk : 0 ≤ k) (hR : 0 < R) (hmargin : 2 * C ≤ R)
    (htail₁ : ∀ᵐ a ∂μ, w₁ a ^ 2 = q₁ a ∧ ‖q₁ a - (R : ℂ) ^ 2‖ ≤ C * R)
    (htail₂ : ∀ᵐ a ∂μ, w₂ a ^ 2 = q₂ a ∧ ‖q₂ a - (R : ℂ) ^ 2‖ ≤ C * R)
    (hsmall : (2 * Real.exp (k * C) / R) * ∫ a, ‖g a‖ ∂μ < 1)
    (z : ℂ) :
    ¬ (Complex.exp ((k : ℂ) * z * Complex.I) =
          (∫ a, g a * (Complex.exp ((k : ℂ) * w₁ a * Complex.I) / w₁ a) ∂μ) ∧
       Complex.exp ((k : ℂ) * starRingEnd ℂ z * Complex.I) =
          (∫ a, g a * (Complex.exp ((k : ℂ) * w₂ a * Complex.I) / w₂ a) ∂μ)) :=
  conjugate_incident_phases_ne_two_small_values
    ((norm_integral_complexOutgoingKernel_le_of_near_real_square μ hg hk hR hmargin htail₁).trans_lt
      hsmall)
    ((norm_integral_complexOutgoingKernel_le_of_near_real_square μ hg hk hR hmargin htail₂).trans_lt
      hsmall)

end InverseScattering
