module

public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Trace distance from a local attenuation and a global lower trace bound -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {𝕜 E H Y : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup H] [NormedSpace 𝕜 H]
  [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]

/-- A local observation of the target bounds each trace residual after
accounting for the observation that can be contributed by the mode. -/
theorem collar_mode_observation_bound
    (L : H →L[𝕜] Y) (T : E →L[𝕜] H) (g : H)
    {η σ : ℝ} (hη : 0 ≤ η) (hσ : 0 < σ)
    (hLocal : ∀ v, ‖L (T v)‖ ≤ η * ‖v‖)
    (hTrace : ∀ v, σ * ‖v‖ ≤ ‖T v‖) (v : E) :
    ‖L g‖ ≤ (‖L‖ + η / σ) * ‖g - T v‖ + (η / σ) * ‖g‖ := by
  have hRatio : 0 ≤ η / σ := div_nonneg hη hσ.le
  have hVolume : ‖v‖ ≤ ‖T v‖ / σ :=
    (le_div_iff₀ hσ).2 (by simpa only [mul_comm ‖v‖ σ] using hTrace v)
  have hTL : ‖L (T v)‖ ≤ (η / σ) * ‖T v‖ := by
    calc
      _ ≤ η * ‖v‖ := hLocal v
      _ ≤ η * (‖T v‖ / σ) := mul_le_mul_of_nonneg_left hVolume hη
      _ = _ := by ring
  have hTV : ‖T v‖ ≤ ‖g‖ + ‖g - T v‖ := by
    simpa only [sub_sub_cancel] using norm_sub_le g (g - T v)
  calc
    ‖L g‖ = ‖L (g - T v) + L (T v)‖ := by
      rw [← map_add, sub_add_cancel]
    _ ≤ ‖L (g - T v)‖ + ‖L (T v)‖ := norm_add_le _ _
    _ ≤ ‖L‖ * ‖g - T v‖ + (η / σ) * ‖T v‖ :=
      add_le_add (L.le_opNorm _) hTL
    _ ≤ ‖L‖ * ‖g - T v‖ + (η / σ) * (‖g‖ + ‖g - T v‖) :=
      add_le_add le_rfl (mul_le_mul_of_nonneg_left hTV hRatio)
    _ = _ := by ring

/-- A positive part gives the explicit pointwise lower bound. This remains
valid with the zero denominator convention when the observation is zero. -/
theorem collar_mode_trace_gap_le_norm
    (L : H →L[𝕜] Y) (T : E →L[𝕜] H) (g : H)
    {η σ : ℝ} (hη : 0 ≤ η) (hσ : 0 < σ)
    (hLocal : ∀ v, ‖L (T v)‖ ≤ η * ‖v‖)
    (hTrace : ∀ v, σ * ‖v‖ ≤ ‖T v‖) (v : E) :
    max 0 (‖L g‖ - (η / σ) * ‖g‖) / (‖L‖ + η / σ) ≤ ‖g - T v‖ := by
  have hDen : 0 ≤ ‖L‖ + η / σ := add_nonneg (norm_nonneg _) (div_nonneg hη hσ.le)
  rcases hDen.eq_or_lt with hZero | hPos
  · rw [← hZero, div_zero]
    exact norm_nonneg _
  · apply (div_le_iff₀ hPos).2
    refine max_le (mul_nonneg (norm_nonneg _) hDen) ?_
    have h := collar_mode_observation_bound L T g hη hσ hLocal hTrace v
    rw [mul_comm ‖g - T v‖]
    linarith only [h]

/-- Local mode attenuation yields the same lower bound on the distance
to the entire attainable Neumann trace space. -/
theorem collar_mode_trace_gap_le_infDist
    (L : H →L[𝕜] Y) (T : E →L[𝕜] H) (g : H)
    {η σ : ℝ} (hη : 0 ≤ η) (hσ : 0 < σ)
    (hLocal : ∀ v, ‖L (T v)‖ ≤ η * ‖v‖)
    (hTrace : ∀ v, σ * ‖v‖ ≤ ‖T v‖) :
    max 0 (‖L g‖ - (η / σ) * ‖g‖) / (‖L‖ + η / σ) ≤ Metric.infDist g (Set.range T) := by
  refine (Metric.le_infDist (Set.range_nonempty T)).2 ?_
  rintro _ ⟨v, rfl⟩
  rw [dist_eq_norm]
  exact collar_mode_trace_gap_le_norm L T g hη hσ hLocal hTrace v

/-- A strictly detectable target has positive distance from all the
resonant traces, even when the range is not assumed closed. -/
theorem collar_mode_trace_gap_infDist_pos
    (L : H →L[𝕜] Y) (T : E →L[𝕜] H) (g : H)
    {η σ : ℝ} (hη : 0 ≤ η) (hσ : 0 < σ)
    (hLocal : ∀ v, ‖L (T v)‖ ≤ η * ‖v‖)
    (hTrace : ∀ v, σ * ‖v‖ ≤ ‖T v‖)
    (hDetect : (η / σ) * ‖g‖ < ‖L g‖) :
    0 < Metric.infDist g (Set.range T) := by
  have hObs : 0 < ‖L g‖ :=
    (mul_nonneg (div_nonneg hη hσ.le) (norm_nonneg _)).trans_lt hDetect
  have hL : 0 < ‖L‖ := by
    by_contra! hle
    exact (not_le_of_gt hObs) ((L.le_opNorm g).trans
      (mul_nonpos_of_nonpos_of_nonneg hle (norm_nonneg _)))
  have hDen : 0 < ‖L‖ + η / σ :=
    add_pos_of_pos_of_nonneg hL (div_nonneg hη hσ.le)
  have hNum : 0 < max 0 (‖L g‖ - (η / σ) * ‖g‖) :=
    (sub_pos.mpr hDetect).trans_le (le_max_right _ _)
  exact (div_pos hNum hDen).trans_le
    (collar_mode_trace_gap_le_infDist L T g hη hσ hLocal hTrace)

section VaryingSpaces

open Filter
open scoped Topology

variable {ι : Type*} {l : Filter ι}
  {X Z : ι → Type*}
  [∀ j, NormedAddCommGroup (X j)] [∀ j, NormedSpace 𝕜 (X j)]
  [∀ j, NormedAddCommGroup (Z j)] [∀ j, NormedSpace 𝕜 (Z j)]

/-- Operators on varying normed spaces become unbounded in the limit when
inputs vanish in norm but their outputs stay uniformly away from zero. -/
theorem opNorm_tendsto_atTop_of_input_norm_tendsto_zero
    (Q : ∀ j, X j →L[𝕜] Z j) (f : ∀ j, X j) {c : ℝ} (hc : 0 < c)
    (hInput : Tendsto (fun j => ‖f j‖) l (𝓝 0))
    (hOutput : ∀ᶠ j in l, c ≤ ‖Q j (f j)‖) :
    Tendsto (fun j => ‖Q j‖) l atTop := by
  refine tendsto_atTop.2 fun b => ?_
  let M := max b 0 + 1
  have hM : 0 < M := by dsimp [M]; positivity
  have hb : b ≤ M := by
    dsimp only [M]
    linarith only [le_max_left b 0]
  filter_upwards [hOutput, hInput.eventually (eventually_lt_nhds (div_pos hc hM))] with j hj hSmall
  by_contra! hNorm
  have hMul : M * ‖f j‖ < c := by
    simpa only [mul_comm] using (lt_div_iff₀ hM).mp hSmall
  exact (not_lt_of_ge hj) (((Q j).le_opNorm (f j)).trans_lt
    ((mul_le_mul_of_nonneg_right (hNorm.le.trans hb) (norm_nonneg _)).trans_lt hMul))

/-- The output lower bound may contain a vanishing error, as when it comes
from a positive trace distance and a convergent physical Cauchy datum. -/
theorem opNorm_tendsto_atTop_of_input_norm_tendsto_zero_of_error
    (Q : ∀ j, X j →L[𝕜] Z j) (f : ∀ j, X j) (e : ι → ℝ) {c : ℝ} (hc : 0 < c)
    (hInput : Tendsto (fun j => ‖f j‖) l (𝓝 0))
    (hError : Tendsto e l (𝓝 0))
    (hOutput : ∀ᶠ j in l, c - e j ≤ ‖Q j (f j)‖) :
    Tendsto (fun j => ‖Q j‖) l atTop := by
  refine opNorm_tendsto_atTop_of_input_norm_tendsto_zero Q f (half_pos hc) hInput ?_
  filter_upwards [hOutput, hError.eventually (eventually_lt_nhds (half_pos hc))] with j hj he
  exact (show c / 2 ≤ c - e j by linarith only [he]).trans hj

end VaryingSpaces

end InverseScattering
