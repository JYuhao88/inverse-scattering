module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Measure.Support
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Second-moment bounds for a supported real nodal-chamber probe -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open MeasureTheory Filter Set

private theorem chamber_integrable_of_ae_range
    {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsFiniteMeasure μ]
    {Z : X → ℝ} {M h : ℝ} (hZ : AEMeasurable Z μ)
    (hRange : ∀ᵐ x ∂μ, -M ≤ Z x ∧ Z x ≤ h) :
    Integrable Z μ ∧ Integrable (fun x => Z x ^ 2) μ := by
  have hz : ∀ᵐ x ∂μ, |Z x| ≤ max M h := by
    filter_upwards [hRange] with x hx
    exact abs_le.2 ⟨(neg_le_neg (le_max_left M h)).trans hx.1, hx.2.trans (le_max_right M h)⟩
  constructor
  · refine (integrable_const (max M h)).mono' hZ.aestronglyMeasurable ?_
    simpa only [Real.norm_eq_abs] using hz
  · refine (integrable_const ((max M h) ^ 2)).mono'
      (hZ.aestronglyMeasurable.pow 2) ?_
    filter_upwards [hz] with x hx
    have hmax := (abs_nonneg _).trans hx
    have hsq := (sq_le_sq₀ (abs_nonneg (Z x)) hmax).2 hx
    simpa only [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg (Z x)), sq_abs] using hsq

/-- A mean-zero random variable between `-M` and `h` has second moment at
most `h*M`. Equality means that it takes only the two endpoints almost surely. -/
theorem chamber_integral_sq_le_mul_and_eq_iff
    {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsProbabilityMeasure μ]
    {Z : X → ℝ} {M h : ℝ} (hZ : AEMeasurable Z μ)
    (hRange : ∀ᵐ x ∂μ, -M ≤ Z x ∧ Z x ≤ h)
    (hMean : (∫ x, Z x ∂μ) = 0) :
    (∫ x, (Z x) ^ 2 ∂μ) ≤ h * M ∧
      ((∫ x, (Z x) ^ 2 ∂μ) = h * M ↔ ∀ᵐ x ∂μ, Z x = -M ∨ Z x = h) := by
  obtain ⟨hInt, hIntSq⟩ := chamber_integrable_of_ae_range hZ hRange
  let F := fun x : X => (h - M) * Z x + h * M
  have hIntF : Integrable F μ := (hInt.const_mul _).add (integrable_const _)
  have hDom : ∀ᵐ x ∂μ, Z x ^ 2 ≤ F x := by
    filter_upwards [hRange] with x hx
    have hm : 0 ≤ (Z x + M) * (h - Z x) :=
      mul_nonneg (by linarith only [hx.1]) (sub_nonneg.mpr hx.2)
    unfold F
    nlinarith only [hm]
  have hF : (∫ x, F x ∂μ) = h * M := by
    unfold F
    rw [integral_add (hInt.const_mul _) (integrable_const _), integral_const_mul, hMean, mul_zero,
      zero_add]
    simp
  refine ⟨hF ▸ integral_mono_ae hIntSq hIntF hDom, ?_⟩
  rw [← hF, integral_eq_iff_of_ae_le hIntSq hIntF hDom]
  constructor
  · intro hAE
    filter_upwards [hAE] with x hx
    have hf : (Z x + M) * (h - Z x) = 0 := by
      unfold F at hx
      nlinarith only [hx]
    rcases mul_eq_zero.mp hf with hh | hh
    · left
      linarith only [hh]
    · right
      linarith only [hh]
  · intro hAE
    filter_upwards [hAE] with x hx
    rcases hx with hx | hx <;> unfold F <;> rw [hx] <;> ring

/-- Zero second moment for a continuous probe forces it to vanish at every
point in the measure support. The converse uses conull support. -/
theorem chamber_integral_sq_eq_zero_iff_eqOn_support
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X] {μ : Measure X}
    {Z : X → ℝ} (hZ : Continuous Z) (hInt : Integrable (fun x => Z x ^ 2) μ)
    (hSupp : μ.support ∈ ae μ) :
    (∫ x, Z x ^ 2 ∂μ) = 0 ↔ Set.EqOn Z 0 μ.support := by
  rw [integral_eq_zero_iff_of_nonneg (fun x => sq_nonneg (Z x)) hInt]
  constructor
  · intro hAE
    have hs : {x | Z x = 0} ∈ ae μ := by
      filter_upwards [hAE] with x hx
      change Z x ^ 2 = 0 at hx
      by_contra hne
      exact (sq_pos_of_ne_zero hne).ne' hx
    exact Measure.support_subset_of_isClosed (isClosed_eq hZ continuous_const) hs
  · intro hEq
    filter_upwards [hSupp] with x hx
    change Z x ^ 2 = 0
    have hz : Z x = 0 := hEq hx
    simp [hz]

end InverseScattering
