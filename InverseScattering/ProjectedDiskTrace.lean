module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-! # A point on a vertical line is controlled by the energy to a zero -/

public section

open MeasureTheory Set
open scoped Interval ENNReal

set_option autoImplicit false

namespace InverseScattering

private theorem norm_intervalIntegral_sq_le_length_mul
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {g : ℝ → E} {a b : ℝ} (hab : a ≤ b)
    (hg : IntervalIntegrable g volume a b)
    (hg₂ : IntervalIntegrable (fun x => ‖g x‖ ^ 2) volume a b) :
    ‖∫ x in a..b, g x‖ ^ 2 ≤ (b - a) * ∫ x in a..b, ‖g x‖ ^ 2 := by
  let μ := (volume : Measure ℝ).restrict (Ioc a b)
  have hgI : Integrable g μ := (intervalIntegrable_iff_integrableOn_Ioc_of_le hab).mp hg
  have hg₂I : Integrable (fun x => ‖g x‖ ^ 2) μ :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le hab).mp hg₂
  have hgLp : MemLp g (ENNReal.ofReal 2) μ := by
    simpa using (memLp_two_iff_integrable_sq_norm hgI.aestronglyMeasurable).mpr hg₂I
  have hOne : MemLp (fun _ : ℝ => (1 : ℝ)) (ENNReal.ofReal 2) μ := memLp_const 1
  have hCS := integral_mul_norm_le_Lp_mul_Lq Real.HolderConjugate.two_two hOne hgLp.norm
  simp only [norm_one, one_mul, norm_norm, one_pow, Real.rpow_two, ← Real.sqrt_eq_rpow] at hCS
  have hLength : (∫ _ : ℝ, (1 : ℝ) ∂μ) = b - a := by
    simp [μ, Measure.real, Real.volume_Ioc, sub_nonneg.mpr hab]
  rw [hLength] at hCS
  have hE : 0 ≤ ∫ x, ‖g x‖ ^ 2 ∂μ := integral_nonneg (fun _ => sq_nonneg _)
  rw [intervalIntegral.integral_of_le hab, intervalIntegral.integral_of_le hab]
  have hBound : ‖∫ x, g x ∂μ‖ ≤ Real.sqrt (b - a) * Real.sqrt (∫ x, ‖g x‖ ^ 2 ∂μ) :=
    (norm_integral_le_integral_norm _).trans hCS
  calc
    _ ≤ (Real.sqrt (b - a) * Real.sqrt (∫ x, ‖g x‖ ^ 2 ∂μ)) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) hBound 2
    _ = _ := by rw [mul_pow, Real.sq_sqrt (sub_nonneg.mpr hab), Real.sq_sqrt hE]

/-- The zero sample can lie on either side of the central plane. The
fundamental theorem is supplied as an integral over the oriented segment
from the sample to the center, which allows weak derivatives of AC slices. -/
theorem projectedDisk_norm_sq_le_of_integral_from_zero
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f g : ℝ → E} {δ t : ℝ} (hδ : 0 ≤ δ) (ht : t ∈ Icc (-δ) δ)
    (hg : IntervalIntegrable g volume (-δ) δ)
    (hg₂ : IntervalIntegrable (fun x => ‖g x‖ ^ 2) volume (-δ) δ)
    (hPrimitive : f 0 = ∫ x in t..0, g x) :
    ‖f 0‖ ^ 2 ≤ δ * ∫ x in -δ..δ, ‖g x‖ ^ 2 := by
  have hSub {a b : ℝ} (ha : -δ ≤ a) (hab : a ≤ b) (hb : b ≤ δ)
      (hWidth : b - a ≤ δ) :
      ‖∫ x in a..b, g x‖ ^ 2 ≤ δ * ∫ x in -δ..δ, ‖g x‖ ^ 2 := by
    have hIncl : uIcc a b ⊆ uIcc (-δ) δ := by
      rw [uIcc_of_le hab, uIcc_of_le (by linarith)]
      exact Icc_subset_Icc ha hb
    have hE : 0 ≤ ∫ x in a..b, ‖g x‖ ^ 2 :=
      intervalIntegral.integral_nonneg hab (fun _ _ => sq_nonneg _)
    have hMono := intervalIntegral.integral_mono_interval ha hab hb
      (Filter.Eventually.of_forall fun x => sq_nonneg ‖g x‖) hg₂
    exact (norm_intervalIntegral_sq_le_length_mul hab
      (hg.mono_set hIncl) (hg₂.mono_set hIncl)).trans
      ((mul_le_mul_of_nonneg_right hWidth hE).trans (mul_le_mul_of_nonneg_left hMono hδ))
  rw [hPrimitive]
  rcases le_total t 0 with h | h
  · exact hSub ht.1 h hδ (by linarith [ht.1])
  · rw [intervalIntegral.integral_symm 0 t, norm_neg]
    exact hSub (neg_nonpos.mpr hδ) h ht.2 (by simpa using ht.2)

/-- Endpoint trace bound for a continuously differentiable vertical line. -/
theorem projectedDisk_norm_sq_le_of_hasDerivAt_of_zero
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : ℝ → E} {δ t : ℝ} (hδ : 0 ≤ δ) (ht : t ∈ Icc (-δ) δ) (hz : f t = 0)
    (hDeriv : ∀ x ∈ Icc (-δ) δ, HasDerivAt f (g x) x)
    (hCont : ContinuousOn g (Icc (-δ) δ)) :
    ‖f 0‖ ^ 2 ≤ δ * ∫ x in -δ..δ, ‖g x‖ ^ 2 := by
  have hFull : -δ ≤ δ := by linarith
  apply projectedDisk_norm_sq_le_of_integral_from_zero hδ ht
    (hCont.intervalIntegrable_of_Icc hFull) ((hCont.norm.pow 2).intervalIntegrable_of_Icc hFull)
  have hSub : uIcc t 0 ⊆ Icc (-δ) δ := by
    intro x hx
    exact ⟨(le_min ht.1 (neg_nonpos.mpr hδ)).trans hx.1, hx.2.trans (max_le ht.2 hδ)⟩
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => hDeriv x (hSub hx))
    ((hCont.mono hSub).intervalIntegrable), hz, sub_zero]

/-- Integrate the vertical-line estimate over any projected base. A zero
and the segment identity may be supplied separately on almost every
fiber. The proof uses no measurable choice of zero locations. -/
theorem integral_projectedDisk_norm_sq_le
    {X E : Type*} [MeasurableSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
    (μ : Measure X) {f g : X → ℝ → E} {δ : ℝ} (hδ : 0 ≤ δ)
    (hTrace : Integrable (fun y => ‖f y 0‖ ^ 2) μ)
    (hEnergy : Integrable (fun y => ∫ x in -δ..δ, ‖g y x‖ ^ 2) μ)
    (hSlices : ∀ᵐ y ∂μ, IntervalIntegrable (g y) volume (-δ) δ ∧
      IntervalIntegrable (fun x => ‖g y x‖ ^ 2) volume (-δ) δ ∧
      ∃ t ∈ Icc (-δ) δ, f y 0 = ∫ x in t..0, g y x) :
    (∫ y, ‖f y 0‖ ^ 2 ∂μ) ≤ δ * ∫ y, (∫ x in -δ..δ, ‖g y x‖ ^ 2) ∂μ := by
  rw [← integral_const_mul]
  apply integral_mono_ae hTrace (hEnergy.const_mul δ)
  filter_upwards [hSlices] with y hy
  obtain ⟨hg, hg₂, t, ht, hPrimitive⟩ := hy
  exact projectedDisk_norm_sq_le_of_integral_from_zero hδ ht hg hg₂ hPrimitive

end InverseScattering
