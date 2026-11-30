module

public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # Spectral weights and certified residuals for shell impedance solves -/

public noncomputable section

open Set Filter MeasureTheory Topology

set_option autoImplicit false

namespace InverseScattering

/-- The square of the normalized resolvent multiplier at a real spectral value. -/
@[expose] def impedanceSpectralWeight (τ s : ℝ) : ℝ := τ ^ 2 / (s ^ 2 + τ ^ 2)

theorem impedanceSpectralWeight_bounds {τ : ℝ} (hτ : 0 < τ) (s : ℝ) :
    0 ≤ impedanceSpectralWeight τ s ∧ impedanceSpectralWeight τ s ≤ 1 := by
  unfold impedanceSpectralWeight
  constructor
  · positivity
  · apply (div_le_one (by positivity)).2
    linarith [sq_nonneg s]

theorem impedanceSpectralWeight_mono {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) (s : ℝ) :
    impedanceSpectralWeight a s ≤ impedanceSpectralWeight b s := by
  have hb : 0 < b := lt_of_lt_of_le ha hab
  apply (div_le_div_iff₀ (by positivity : 0 < s^2 + a^2) (by positivity : 0 < s^2 + b^2)).2
  have hs := mul_nonneg (sq_nonneg s) (sub_nonneg.mpr (pow_le_pow_left₀ ha.le hab 2))
  linarith only [hs]

private theorem continuous_impedanceSpectralWeight {τ : ℝ} (hτ : 0 < τ) :
    Continuous (impedanceSpectralWeight τ) :=
  continuous_const.div ((continuous_id.pow 2).add continuous_const) (fun s => by
    change s ^ 2 + τ ^ 2 ≠ 0
    positivity)

private theorem integrable_impedanceSpectralWeight {μ : Measure ℝ} [IsFiniteMeasure μ]
    {τ : ℝ} (hτ : 0 < τ) : Integrable (impedanceSpectralWeight τ) μ := by
  refine Integrable.mono' (integrable_const (1 : ℝ))
    (continuous_impedanceSpectralWeight hτ).aestronglyMeasurable ?_
  exact .of_forall fun s => by
    rw [Real.norm_eq_abs, abs_of_nonneg (impedanceSpectralWeight_bounds hτ s).1]
    exact (impedanceSpectralWeight_bounds hτ s).2

/-- The recovered squared distance increases with positive impedance even for an
unbounded spectrum and arbitrary finite spectral measure. -/
theorem impedanceSpectralIntegral_mono (μ : Measure ℝ) [IsFiniteMeasure μ]
    {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    ∫ s, impedanceSpectralWeight a s ∂μ ≤ ∫ s, impedanceSpectralWeight b s ∂μ :=
  integral_mono (integrable_impedanceSpectralWeight ha)
    (integrable_impedanceSpectralWeight (ha.trans_le hab)) (impedanceSpectralWeight_mono ha hab)

/-- As impedance grows the whole spectral mass, the squared orthogonal trace
residual, is recovered without any finite-moment assumption. -/
theorem tendsto_impedanceSpectralIntegral (μ : Measure ℝ) [IsFiniteMeasure μ] :
    Tendsto (fun τ : ℝ => ∫ s, impedanceSpectralWeight τ s ∂μ) atTop
      (𝓝 (∫ _ : ℝ, (1 : ℝ) ∂μ)) := by
  apply tendsto_integral_filter_of_dominated_convergence (fun _ => 1)
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with τ hτ
    exact (continuous_impedanceSpectralWeight hτ).aestronglyMeasurable
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with τ hτ
    exact .of_forall fun s => by
      rw [Real.norm_eq_abs, abs_of_nonneg (impedanceSpectralWeight_bounds hτ s).1]
      exact (impedanceSpectralWeight_bounds hτ s).2
  · exact integrable_const _
  · refine .of_forall fun s => ?_
    have hzero : Tendsto (fun τ : ℝ => s / τ) atTop (𝓝 0) := by
      simpa [div_eq_mul_inv] using (tendsto_inv_atTop_zero (𝕜 := ℝ)).const_mul s
    have hw : Tendsto (fun τ : ℝ => 1 / (1 + (s / τ)^2)) atTop (𝓝 1) := by
      simpa [Pi.div_def, Pi.add_def, Function.comp_def] using (tendsto_const_nhds (x := (1:ℝ))).div
        ((tendsto_const_nhds (x := (1:ℝ))).add (hzero.pow 2)) (by norm_num)
    apply hw.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with τ hτ
    unfold impedanceSpectralWeight
    field_simp [ne_of_gt hτ]
    ring

/-- Finite spectral second moment gives a quantitative squared-distance error. -/
theorem impedanceSpectralIntegral_error (μ : Measure ℝ) [IsFiniteMeasure μ]
    {τ : ℝ} (hτ : 0 < τ) (hMoment : Integrable (fun s : ℝ => s^2) μ) :
    (∫ _ : ℝ, (1 : ℝ) ∂μ) - (∫ s, impedanceSpectralWeight τ s ∂μ)
      ≤ (∫ s : ℝ, s^2 ∂μ) / τ^2 := by
  rw [← integral_sub (integrable_const _) (integrable_impedanceSpectralWeight hτ), ← integral_div]
  apply integral_mono ((integrable_const _).sub (integrable_impedanceSpectralWeight hτ))
    (hMoment.div_const _)
  intro s
  change 1 - τ^2 / (s^2 + τ^2) ≤ s^2 / τ^2
  have heq : 1 - τ^2 / (s^2 + τ^2) = s^2 / (s^2 + τ^2) := by
    have hden : 0 < s^2 + τ^2 := by positivity
    field_simp [hden.ne']
    ring
  rw [heq]
  exact div_le_div_of_nonneg_left (sq_nonneg s) (by positivity) (by linarith [sq_nonneg s])

/-- A trial with measured Robin discrepancy ε gives an actual Hilbert-space
trace-distance lower bound, allowing an additional certified data error δ. -/
theorem impedanceTrial_le_traceDistance {X Y : Type*} [NormedAddCommGroup X]
    [NormedAddCommGroup Y] {T : Set X} (hT : T.Nonempty) {R : X → Y}
    {τ ε δ : ℝ} (hR : ∀ x y, τ * ‖R x - R y‖ ≤ ‖x - y‖)
    (hzero : ∀ t ∈ T, R t = 0) {w : Y} {g observed trial : X}
    (hw : R trial = w) (hε : ‖observed - trial‖ ≤ ε) (hδ : ‖g - observed‖ ≤ δ) :
    τ * ‖w‖ - ε - δ ≤ Metric.infDist g T := by
  apply (Metric.le_infDist hT).2
  intro t ht
  have h1 := hR trial t
  rw [hw, hzero t ht, sub_zero] at h1
  have h2 : ‖trial - t‖ ≤ ‖trial - observed‖ + ‖observed - g‖ + ‖g - t‖ := by
    simpa only [dist_eq_norm] using dist_triangle4 trial observed g t
  rw [norm_sub_rev trial observed, norm_sub_rev observed g] at h2
  rw [dist_eq_norm]
  linarith

/-- A pair of probes may leak into the actual resonant trace space. An upper
bound on this leakage and a lower bound for the physical probe measurements
still give a distance certificate for the entire physical coefficient plane. -/
theorem physicalProbe_lower_le_traceDistance {E C Y : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup C]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    {T : Set E} (hT : T.Nonempty) (P : E →L[ℝ] Y) (g : C → E)
    {A δ B s : ℝ} (hA : ‖P‖ ≤ A) (hδ : 0 ≤ δ) (hpos : 0 < A + δ)
    (hLeak : ∀ t ∈ T, ‖P t‖ ≤ δ * ‖t‖)
    (hData : ∀ v, ‖g v‖ ≤ B * ‖v‖) (hObserve : ∀ v, s * ‖v‖ ≤ ‖P (g v)‖)
    (v : C) : ((s - δ * B) / (A + δ)) * ‖v‖ ≤ Metric.infDist (g v) T := by
  apply (Metric.le_infDist hT).2
  intro t ht
  rw [dist_eq_norm, div_mul_eq_mul_div, div_le_iff₀ hpos]
  have hprobe : ‖P (g v)‖ ≤ ‖P (g v - t)‖ + ‖P t‖ := by
    simpa only [map_sub, sub_add_cancel] using norm_add_le (P (g v) - P t) (P t)
  have hdiff := (P.le_opNorm (g v - t)).trans (mul_le_mul_of_nonneg_right hA (norm_nonneg _))
  have htNorm : ‖t‖ ≤ ‖g v - t‖ + ‖g v‖ := by
    simpa only [sub_add_cancel, norm_sub_rev t (g v)] using norm_add_le (t - g v) (g v)
  have hδt := mul_le_mul_of_nonneg_left (htNorm.trans (add_le_add_right (hData v) _)) hδ
  nlinarith only [hObserve v, hprobe, hdiff, hLeak t ht, hδt]

end InverseScattering
