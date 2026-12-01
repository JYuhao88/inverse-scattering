module

public import InverseScattering.CylindricalTangentFilter

/-! # Finite axial spectral multipliers at a cylindrical contact -/

public section

open MeasureTheory
open scoped ComplexConjugate

namespace InverseScattering

variable {X : Type*} [MeasurableSpace X] {μ : Measure X}
  {F : X → ℂ} {ξ : X → ℝ} {k : ℝ} {p : ℂ}

/-- Integrating a finite axial multiplier is evaluation at the incident frequency,
up to the signed incident phase, if the indicated contact moments hold. -/
theorem cylindricalPolynomialFilter_integral_of_contact (s : Finset ℕ) (c : ℕ → ℂ)
    (hi : ∀ j ∈ s, Integrable (fun x => (ξ x : ℂ) ^ j * F x) μ)
    (hm : ∀ j ∈ s, (∫ x, (ξ x : ℂ) ^ j * F x ∂μ) = (k : ℂ) ^ j * (-p)) :
    (∫ x, (∑ j ∈ s, c j * (ξ x : ℂ) ^ j) * F x ∂μ)
      = (∑ j ∈ s, c j * (k : ℂ) ^ j) * (-p) := by
  simp only [Finset.sum_mul, mul_assoc]
  rw [integral_finsetSum s (fun j hj => (hi j hj).const_mul (c j))]
  exact Finset.sum_congr rfl fun j hj => by rw [integral_const_mul, hm j hj]

/-- Contact at all orders used in a normalized polynomial requires at least
unit weighted mass, with unrestricted total unweighted spectral mass. -/
theorem cylindricalPolynomialFilter_one_le_mass_of_contact (s : Finset ℕ) (c : ℕ → ℂ)
    (hp : ‖p‖ = 1) (hc : (∑ j ∈ s, c j * (k : ℂ) ^ j) = 1)
    (hi : ∀ j ∈ s, Integrable (fun x => (ξ x : ℂ) ^ j * F x) μ)
    (hm : ∀ j ∈ s, (∫ x, (ξ x : ℂ) ^ j * F x ∂μ) = (k : ℂ) ^ j * (-p)) :
    1 ≤ ∫ x, ‖∑ j ∈ s, c j * (ξ x : ℂ) ^ j‖ * ‖F x‖ ∂μ := by
  have h := norm_integral_le_integral_norm (μ := μ)
    (fun x => (∑ j ∈ s, c j * (ξ x : ℂ) ^ j) * F x)
  simpa only [cylindricalPolynomialFilter_integral_of_contact s c hi hm, hc, one_mul,
    norm_neg, hp, norm_mul] using h

/-- A strict upper bound on the measured mass forces a failed axial contact
moment among the finite orders actually used. -/
theorem cylindricalPolynomialFilter_exists_failed_moment (s : Finset ℕ) (c : ℕ → ℂ)
    (hp : ‖p‖ = 1) (hc : (∑ j ∈ s, c j * (k : ℂ) ^ j) = 1)
    (hi : ∀ j ∈ s, Integrable (fun x => (ξ x : ℂ) ^ j * F x) μ)
    (hsmall : (∫ x, ‖∑ j ∈ s, c j * (ξ x : ℂ) ^ j‖ * ‖F x‖ ∂μ) < 1) :
    ∃ j ∈ s, (∫ x, (ξ x : ℂ) ^ j * F x ∂μ) ≠ (k : ℂ) ^ j * (-p) := by
  by_contra! h
  exact hsmall.not_ge (cylindricalPolynomialFilter_one_le_mass_of_contact s c hp hc hi h)

end InverseScattering
