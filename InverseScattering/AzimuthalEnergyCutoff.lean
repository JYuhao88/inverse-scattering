module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-! # The integrated azimuthal energy cutoff -/

public section

open Filter MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- With cylindrical radius bounded by `R`, the centrifugal contribution
to the energy of the azimuthal weight `m` is at least the constant-radius
contribution. The measure may be Lebesgue measure restricted to a shell. -/
theorem centrifugal_integral_ge {X : Type*} [MeasurableSpace X] (μ : Measure X)
    {ρ mass : X → ℝ} {m R : ℝ}
    (hρ : ∀ᵐ x ∂μ, 0 < ρ x ∧ ρ x ≤ R)
    (hnonneg : ∀ᵐ x ∂μ, 0 ≤ mass x) (hMass : Integrable mass μ)
    (hTerm : Integrable (fun x => (m / ρ x) ^ 2 * mass x) μ) :
    (m / R) ^ 2 * (∫ x, mass x ∂μ) ≤ ∫ x, (m / ρ x) ^ 2 * mass x ∂μ := by
  rw [← integral_const_mul]
  apply integral_mono_ae (hMass.const_mul _) hTerm
  filter_upwards [hρ, hnonneg] with x hx hm
  apply mul_le_mul_of_nonneg_right _ hm
  rw [sq_le_sq, abs_div, abs_div, abs_of_pos hx.1, abs_of_pos (hx.1.trans_le hx.2)]
  exact div_le_div_of_nonneg_left (abs_nonneg _) hx.1 hx.2

/-- A nonzero azimuthal weight has strictly larger centrifugal energy
than its constant-radius bound if positive amplitude mass lies
strictly inside the enclosing cylinder almost everywhere. -/
theorem centrifugal_integral_gt {X : Type*} [MeasurableSpace X] (μ : Measure X)
    {ρ mass : X → ℝ} {m R : ℝ} (hm : m ≠ 0)
    (hρ : ∀ᵐ x ∂μ, 0 < ρ x ∧ ρ x < R)
    (hnonneg : ∀ᵐ x ∂μ, 0 ≤ mass x) (hMass : Integrable mass μ)
    (hTerm : Integrable (fun x => (m / ρ x) ^ 2 * mass x) μ)
    (hPositive : 0 < ∫ x, mass x ∂μ) :
    (m / R) ^ 2 * (∫ x, mass x ∂μ) < ∫ x, (m / ρ x) ^ 2 * mass x ∂μ := by
  let L : X → ℝ := fun x => (m / R) ^ 2 * mass x
  let H : X → ℝ := fun x => (m / ρ x) ^ 2 * mass x
  have hpoint : ∀ᵐ x ∂μ, (m / R) ^ 2 < (m / ρ x) ^ 2 := by
    filter_upwards [hρ] with x hx
    rw [sq_lt_sq, abs_div, abs_div, abs_of_pos hx.1, abs_of_pos (hx.1.trans hx.2)]
    exact div_lt_div_of_pos_left (abs_pos.mpr hm) hx.1 hx.2
  have hle : L ≤ᵐ[μ] H := by
    filter_upwards [hpoint, hnonneg] with x hx hn
    exact mul_le_mul_of_nonneg_right hx.le hn
  rw [← integral_const_mul]
  change (∫ x, L x ∂μ) < ∫ x, H x ∂μ
  apply lt_of_le_of_ne (integral_mono_ae (hMass.const_mul _) hTerm hle)
  intro he
  have heq : L =ᵐ[μ] H :=
    (integral_eq_iff_of_ae_le (hMass.const_mul _) hTerm hle).mp he
  have hzero : mass =ᵐ[μ] 0 := by
    filter_upwards [hpoint, hnonneg, heq] with x hx hn heq
    by_contra hne
    have hpos : 0 < mass x := lt_of_le_of_ne hn (Ne.symm hne)
    exact (mul_lt_mul_of_pos_right hx hpos).ne heq
  have hIntegral : (∫ x, mass x ∂μ) = 0 := by
    simpa only [Pi.zero_apply, integral_zero] using integral_congr_ae hzero
  exact hPositive.ne' hIntegral

/-- A nonzero Dirichlet mode of energy at most `k²` times its mass can
have only azimuthal weights obeying `|m| < k R`, provided the energy
controls the integrated centrifugal term. -/
theorem abs_azimuthal_weight_lt_of_energy {X : Type*} [MeasurableSpace X] (μ : Measure X)
    {ρ mass : X → ℝ} {m R k energy : ℝ} (hR : 0 < R) (hk : 0 < k)
    (hρ : ∀ᵐ x ∂μ, 0 < ρ x ∧ ρ x < R)
    (hnonneg : ∀ᵐ x ∂μ, 0 ≤ mass x) (hMass : Integrable mass μ)
    (hTerm : Integrable (fun x => (m / ρ x) ^ 2 * mass x) μ)
    (hPositive : 0 < ∫ x, mass x ∂μ)
    (hLower : (∫ x, (m / ρ x) ^ 2 * mass x ∂μ) ≤ energy)
    (hUpper : energy ≤ k ^ 2 * (∫ x, mass x ∂μ)) :
    |m| < k * R := by
  by_cases hm : m = 0
  · rw [hm, abs_zero]
    exact mul_pos hk hR
  have hsq : (m / R) ^ 2 < k ^ 2 :=
    lt_of_mul_lt_mul_right
      ((centrifugal_integral_gt μ hm hρ hnonneg hMass hTerm hPositive).trans_le
        (hLower.trans hUpper)) hPositive.le
  have habs : |m / R| < |k| := sq_lt_sq.mp hsq
  rw [abs_div, abs_of_pos hR, abs_of_pos hk] at habs
  exact (div_lt_iff₀ hR).mp habs

end InverseScattering
