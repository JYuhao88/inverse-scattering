module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic.Linarith

/-! # A normalized amplitude gap under averaging -/

public noncomputable section

open Filter MeasureTheory Set
open scoped ComplexConjugate Topology

set_option autoImplicit false

namespace InverseScattering

/-- Dephase by the incident wave and normalize by a positive gap. -/
@[expose] def collarGapNormalize (g : ℝ) (incident value : ℂ) : ℂ :=
  conj incident * value / (g : ℂ)

/-- A reflected modulus deficit and a remainder proportional to the gap
give a real lower bound for the normalized model. -/
theorem sub_le_re_collarGapNormalize
    {g c ε : ℝ} {incident reflected small : ℂ} (hg : 0 < g)
    (hi : ‖incident‖ = 1) (hr : ‖reflected‖ ≤ 1 - c * g)
    (he : ‖small‖ ≤ ε * g) :
    c - ε ≤ (collarGapNormalize g incident (incident + reflected + small)).re := by
  have hInc : conj incident * incident = 1 := by
    simp only [Complex.conj_mul', hi, one_pow, Complex.ofReal_one]
  have hR : -(1 - c * g) ≤ (conj incident * reflected).re := by
    have hNorm : ‖conj incident * reflected‖ = ‖reflected‖ := by
      rw [norm_mul, Complex.norm_conj, hi, one_mul]
    have hLow := (abs_le.mp (Complex.abs_re_le_norm (conj incident * reflected))).1
    rw [hNorm] at hLow
    exact (neg_le_neg hr).trans hLow
  have hE : -(ε * g) ≤ (conj incident * small).re := by
    have hNorm : ‖conj incident * small‖ = ‖small‖ := by
      rw [norm_mul, Complex.norm_conj, hi, one_mul]
    have hLow := (abs_le.mp (Complex.abs_re_le_norm (conj incident * small))).1
    rw [hNorm] at hLow
    exact (neg_le_neg he).trans hLow
  rw [collarGapNormalize, Complex.div_ofReal_re, mul_add, mul_add, hInc,
    Complex.add_re, Complex.add_re, Complex.one_re]
  exact (le_div_iff₀ hg).mpr (by linarith only [hR, hE])

/-- A probability average preserves the normalized real lower bound,
allowing a variable positive gap with no quantitative lower bound. -/
theorem sub_le_re_integral_collarGapNormalize
    {α : Type*} [MeasurableSpace α] {μ : Measure α} [IsProbabilityMeasure μ]
    {g : α → ℝ} {incident reflected small : α → ℂ} {c ε : ℝ}
    (hPoint : ∀ᵐ x ∂μ,
      0 < g x ∧ ‖incident x‖ = 1 ∧ ‖reflected x‖ ≤ 1 - c * g x ∧ ‖small x‖ ≤ ε * g x)
    (hInt : Integrable (fun x => collarGapNormalize (g x) (incident x)
      (incident x + reflected x + small x)) μ) :
    c - ε ≤ (∫ x, collarGapNormalize (g x) (incident x)
      (incident x + reflected x + small x) ∂μ).re := by
  let F := fun x => collarGapNormalize (g x) (incident x) (incident x + reflected x + small x)
  have hRe : Integrable (fun x => (F x).re) μ :=
    Complex.reCLM.integrable_comp hInt
  have hLow : ∀ᵐ x ∂μ, c - ε ≤ (F x).re :=
    hPoint.mono fun _ hx => sub_le_re_collarGapNormalize hx.1 hx.2.1 hx.2.2.1 hx.2.2.2
  have hAve := integral_mono_ae (integrable_const (c - ε)) hRe hLow
  rw [integral_const, probReal_univ, one_smul] at hAve
  have hComm : (∫ x, (F x).re ∂μ) = (∫ x, F x ∂μ).re :=
    integral_re hInt
  rwa [hComm] at hAve

/-- A model with a positive real average cannot be cancelled by an
integrable residual whose average has strictly smaller modulus. -/
theorem false_of_collarAveragedGap_zero
    {α : Type*} [MeasurableSpace α] {μ : Measure α}
    {P R : α → ℂ} {m : ℝ}
    (hP : Integrable P μ) (hR : Integrable R μ)
    (hPrincipal : m ≤ (∫ x, P x ∂μ).re)
    (hResidual : ‖∫ x, R x ∂μ‖ < m)
    (hZero : ∀ᵐ x ∂μ, P x + R x = 0) : False := by
  have hSum : (∫ x, P x ∂μ) + (∫ x, R x ∂μ) = 0 := by
    rw [← integral_add hP hR]
    simpa using integral_congr_ae hZero
  have hNeg := eq_neg_of_add_eq_zero_left hSum
  rw [hNeg, Complex.neg_re] at hPrincipal
  have hNorm := (abs_le.mp (Complex.abs_re_le_norm (∫ x, R x ∂μ))).1
  linarith only [hPrincipal, hResidual, hNorm]

/-- The probability-averaged test persists when the residual average
tends to zero and the positive principal margin holds eventually. -/
theorem eventually_no_collarAveragedGap_cancel
    {α ι : Type*} [MeasurableSpace α] {μ : Measure α} {l : Filter ι}
    {P R : ι → α → ℂ} {m : ℝ} (hm : 0 < m)
    (hPrincipal : ∀ᶠ n in l, Integrable (P n) μ ∧ Integrable (R n) μ ∧
      m ≤ (∫ x, P n x ∂μ).re)
    (hResidual : Tendsto (fun n => ∫ x, R n x ∂μ) l (𝓝 0)) :
    ∀ᶠ n in l, ¬ (∀ᵐ x ∂μ, P n x + R n x = 0) := by
  have hNorm : Tendsto (fun n => ‖∫ x, R n x ∂μ‖) l (𝓝 0) := by
    simpa only [norm_zero] using hResidual.norm
  filter_upwards [hPrincipal, hNorm.eventually_lt_const hm] with n hn hsmall hzero
  exact false_of_collarAveragedGap_zero hn.1 hn.2.1 hn.2.2 hsmall hzero

/-- Direct version for a varying normalized wall model. The gap functions
can approach zero with the parameter or across the measured patch. -/
theorem eventually_no_normalized_collarAveragedGap_cancel
    {α ι : Type*} [MeasurableSpace α] {μ : Measure α} [IsProbabilityMeasure μ]
    {l : Filter ι} {g : ι → α → ℝ} {incident reflected small R : ι → α → ℂ} {c ε : ℝ}
    (hMargin : ε < c)
    (hPoint : ∀ᶠ n in l, ∀ᵐ x ∂μ,
      0 < g n x ∧ ‖incident n x‖ = 1 ∧ ‖reflected n x‖ ≤ 1 - c * g n x ∧ ‖small n x‖ ≤ ε * g n x)
    (hInt : ∀ᶠ n in l,
      Integrable (fun x => collarGapNormalize (g n x) (incident n x)
        (incident n x + reflected n x + small n x)) μ ∧ Integrable (R n) μ)
    (hResidual : Tendsto (fun n => ∫ x, R n x ∂μ) l (𝓝 0)) :
    ∀ᶠ n in l, ¬ (∀ᵐ x ∂μ, collarGapNormalize (g n x) (incident n x)
      (incident n x + reflected n x + small n x) + R n x = 0) := by
  apply eventually_no_collarAveragedGap_cancel (sub_pos.mpr hMargin) _ hResidual
  filter_upwards [hPoint, hInt] with n hpn hin
  exact ⟨hin.1, hin.2, sub_le_re_integral_collarGapNormalize hpn hin.1⟩

/-- Removing a wall value before division by the gap is equivalent to
integrating its actual normal derivative along the normalized segment. -/
theorem collarAveragedGap_div_eq_integral_derivative
    {E DE : ℝ → ℂ} {g : ℝ} (hg : 0 < g) (hWall : E 0 = 0)
    (hCont : ContinuousOn E (Icc 0 g))
    (hDeriv : ∀ r ∈ Ioo 0 g, HasDerivAt E (DE r) r)
    (hInt : IntervalIntegrable DE volume 0 g) :
    E g / (g : ℂ) = ∫ t in (0 : ℝ)..1, DE (t * g) := by
  have hFTC := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hg.le hCont hDeriv hInt
  rw [hWall, sub_zero] at hFTC
  rw [intervalIntegral.integral_comp_mul_right DE hg.ne', zero_mul, one_mul, hFTC]
  simp only [Complex.real_smul, Complex.ofReal_inv, div_eq_mul_inv, mul_comm]

end InverseScattering
