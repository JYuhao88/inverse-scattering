module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Estimates for the spheroidal meridian phase and radial potential -/

public section

open scoped ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- The leading and inverse Laurent coefficients of the oblique meridian
phase have equal modulus. Their combination admits a reverse triangle bound. -/
theorem norm_meridian_coefficient_lower (q u σ : ℂ) (hσ : ‖σ‖ = 1) :
    ‖u‖ * (‖q‖ - ‖q‖⁻¹) ≤ ‖q * u + (σ / q) * conj u‖ := by
  calc
    _ = ‖q * u‖ - ‖-((σ / q) * conj u)‖ := by
      rw [norm_neg, norm_mul, norm_mul, norm_div, hσ, Complex.norm_conj, one_div]
      ring
    _ ≤ ‖q * u - -((σ / q) * conj u)‖ := norm_sub_norm_le _ _
    _ = _ := by rw [sub_neg_eq_add]

/-- The Laurent equation bounds the meridian parameter whenever it is outside
the unit circle. This is one half of the two-sided annulus estimate. -/
theorem norm_le_div_of_meridian_laurent {a b z t : ℂ} (ha : a ≠ 0)
    (ht : 1 ≤ ‖t‖) (h : a * t + b * t⁻¹ = z) :
    ‖t‖ ≤ (‖z‖ + ‖b‖) / ‖a‖ := by
  have hb : ‖b‖ * ‖t‖⁻¹ ≤ ‖b‖ := by
    have hinv : ‖t‖⁻¹ ≤ 1 := inv_le_one_of_one_le₀ ht
    exact mul_le_of_le_one_right (norm_nonneg _) hinv
  apply (le_div_iff₀ (norm_pos_iff.mpr ha)).2
  calc
    ‖t‖ * ‖a‖ = ‖a * t‖ := by rw [norm_mul, mul_comm]
    _ = ‖z - b * t⁻¹‖ := by rw [← h, add_sub_cancel_right]
    _ ≤ ‖z‖ + ‖b * t⁻¹‖ := norm_sub_le _ _
    _ ≤ ‖z‖ + ‖b‖ := by
      rw [norm_mul, norm_inv]
      exact add_le_add_right hb _

/-- Either \(t\) or its reciprocal is bounded by the same two coefficient
ratios, which gives compact annuli over compact phase and radial parameters. -/
theorem max_norm_meridian_laurent {a b z t : ℂ} (ha : a ≠ 0) (hb : b ≠ 0)
    (h : a * t + b * t⁻¹ = z) :
    max ‖t‖ ‖t⁻¹‖ ≤ max ((‖z‖ + ‖b‖) / ‖a‖) ((‖z‖ + ‖a‖) / ‖b‖) := by
  rcases eq_or_ne t 0 with rfl | ht
  · simpa using le_max_of_le_left (by positivity :
      0 ≤ (‖z‖ + ‖b‖) / ‖a‖)
  by_cases ht₁ : 1 ≤ ‖t‖
  · have hinv : ‖t⁻¹‖ ≤ ‖t‖ := by
      rw [norm_inv]
      exact (inv_le_one_of_one_le₀ ht₁).trans ht₁
    rw [max_eq_left hinv]
    exact le_max_of_le_left (norm_le_div_of_meridian_laurent ha ht₁ h)
  · have ht₂ : 1 ≤ ‖t⁻¹‖ := by
      rw [norm_inv]
      exact one_le_inv₀ (norm_pos_iff.mpr ht) |>.2 (le_of_not_ge ht₁)
    have hrev : b * t⁻¹ + a * (t⁻¹)⁻¹ = z := by simpa [add_comm] using h
    rw [max_eq_right ((le_of_not_ge ht₁).trans ht₂)]
    simpa only [inv_inv] using le_max_of_le_right (norm_le_div_of_meridian_laurent hb ht₂ hrev)

/-- The negative azimuthal term in the oblate radial potential still leaves a
lower bound linear in the spherical degree, uniformly for all orders. -/
theorem oblate_radial_potential_lower {eigenvalue γ ξ ℓ m : ℝ}
    (hm : |m| ≤ ℓ) (hEigenvalue : ℓ * (ℓ + 1) - γ ^ 2 ≤ eigenvalue) :
    ℓ - γ ^ 2 - γ ^ 2 * ξ ^ 2 ≤ eigenvalue - γ ^ 2 * ξ ^ 2 - m ^ 2 / (ξ ^ 2 + 1) := by
  have horder := abs_le.mp hm
  have hsq : m ^ 2 ≤ ℓ ^ 2 := sq_le_sq' horder.1 horder.2
  have hp : 1 ≤ ξ ^ 2 + 1 := by linarith [sq_nonneg ξ]
  have hquot := (div_le_self (sq_nonneg m) hp).trans hsq
  nlinarith only [hEigenvalue, hquot]

end InverseScattering
