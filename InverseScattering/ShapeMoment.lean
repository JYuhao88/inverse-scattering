module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith

/-! # Sign of the paired Green moment for a first-order shell expansion -/

public section

open MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- The weighted boundary moment is strictly positive if the continuous
nonnegative velocity and the continuous normal trace are simultaneously
nonzero at one point. Surface measures give positive mass to open patches. -/
theorem weighted_normalTrace_integral_pos
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X]
    (μ : Measure X) [Measure.IsOpenPosMeasure μ] {h : X → ℝ} {g : X → ℂ}
    (hh : Continuous h) (hg : Continuous g)
    (hInt : Integrable (fun x => h x * ‖g x‖ ^ 2) μ)
    (hSign : ∀ x, 0 ≤ h x) {x₀ : X} (hMove : 0 < h x₀) (hTrace : g x₀ ≠ 0) :
    0 < ∫ x, h x * ‖g x‖ ^ 2 ∂μ := by
  refine integral_pos_of_integrable_nonneg_nonzero (x := x₀) (hh.mul (hg.norm.pow 2)) hInt
    (fun x => mul_nonneg (hSign x) (sq_nonneg _)) ?_
  exact (mul_pos hMove (pow_pos (norm_pos_iff.mpr hTrace) _)).ne'

/-- In an expansion the outer normal velocity is nonnegative and the inner
one is nonpositive. The sign in front of the inner integral is the shell's
opposite orientation. The paired Green moment cannot be zero at fixed or
increasing frequency if a moving point has nonzero physical normal trace. -/
theorem paired_shapeMoment_pos_of_expansion
    {I O : Type*} [TopologicalSpace I] [TopologicalSpace O]
    [MeasurableSpace I] [MeasurableSpace O]
    (μi : Measure I) [Measure.IsOpenPosMeasure μi]
    (μo : Measure O) [Measure.IsOpenPosMeasure μo]
    {hi : I → ℝ} {ho : O → ℝ} {gi : I → ℂ} {go : O → ℂ} {lambdaDot mass : ℝ}
    (hhi : Continuous hi) (hho : Continuous ho) (hgi : Continuous gi) (hgo : Continuous go)
    (hInti : Integrable (fun x => hi x * ‖gi x‖ ^ 2) μi)
    (hInto : Integrable (fun x => ho x * ‖go x‖ ^ 2) μo)
    (hSigni : ∀ x, hi x ≤ 0) (hSigno : ∀ x, 0 ≤ ho x)
    (hLambda : 0 ≤ lambdaDot) (hmass : 0 ≤ mass)
    (hMove : (∃ x, hi x < 0 ∧ gi x ≠ 0) ∨ (∃ x, 0 < ho x ∧ go x ≠ 0)) :
    0 < lambdaDot * mass + (∫ x, ho x * ‖go x‖ ^ 2 ∂μo) -
      (∫ x, hi x * ‖gi x‖ ^ 2 ∂μi) := by
  have hFreq := mul_nonneg hLambda hmass
  rcases hMove with ⟨x, hx, hgx⟩ | ⟨x, hx, hgx⟩
  · have hOuter := integral_nonneg (μ := μo) (f := fun x => ho x * ‖go x‖ ^ 2)
      (fun x => mul_nonneg (hSigno x) (sq_nonneg _))
    have hNegInt : Integrable (fun x => (-hi x) * ‖gi x‖ ^ 2) μi := by
      convert hInti.neg using 1
      ext y
      simp only [Pi.neg_apply, neg_mul]
    have hInner := weighted_normalTrace_integral_pos μi (h := fun y => -hi y) hhi.neg hgi
      hNegInt (fun y => neg_nonneg.mpr (hSigni y)) (neg_pos.mpr hx) hgx
    simp only [neg_mul, integral_neg] at hInner
    linarith only [hFreq, hOuter, hInner]
  · have hInner := integral_nonpos (μ := μi) (f := fun x => hi x * ‖gi x‖ ^ 2)
      (fun x => mul_nonpos_of_nonpos_of_nonneg (hSigni x) (sq_nonneg _))
    have hOuter := weighted_normalTrace_integral_pos μo hho hgo hInto hSigno hx hgx
    linarith only [hFreq, hOuter, hInner]

end InverseScattering
