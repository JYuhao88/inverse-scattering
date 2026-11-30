module

public import InverseScattering.UpstreamRay
import Mathlib.Tactic.Linarith

/-! # A normal-ray amplitude gap at a separated wall -/

public section

open Filter
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- At a positive propagation distance, one strictly positive spreading
coefficient suffices to make the reflected amplitude smaller than one. -/
theorem norm_curvatureRayAmplitude_lt_one_of_spreading {a b L : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hPositive : 0 < a ∨ 0 < b) (hL : 0 < L) :
    ‖curvatureRayAmplitude a b L‖ < 1 := by
  have hLeft : 1 ≤ 1 + a * L := le_add_of_nonneg_right (mul_nonneg ha hL.le)
  have hRight : 1 ≤ 1 + b * L := le_add_of_nonneg_right (mul_nonneg hb hL.le)
  have hProduct : 1 < (1 + a * L) * (1 + b * L) := by
    rcases hPositive with h | h
    · have hStrict : 1 < 1 + a * L := lt_add_of_pos_right 1 (mul_pos h hL)
      exact hStrict.trans_le (le_mul_of_one_le_right (zero_le_one.trans hLeft) hRight)
    · have hStrict : 1 < 1 + b * L := lt_add_of_pos_right 1 (mul_pos h hL)
      exact hStrict.trans_le (le_mul_of_one_le_left (zero_le_one.trans hRight) hLeft)
  have hSqrt : 1 < Real.sqrt ((1 + a * L) * (1 + b * L)) :=
    (Real.lt_sqrt zero_le_one).2 (by simpa only [one_pow] using hProduct)
  rw [curvatureRayAmplitude, Complex.norm_real, norm_neg, Real.norm_eq_abs,
    abs_of_nonneg (inv_nonneg.mpr (Real.sqrt_nonneg _))]
  exact inv_lt_one_of_one_lt₀ hSqrt

/-- The incident and reflected phases can vary independently. Their norm
bounds still give a lower bound on the remaining total trace. -/
theorem normalRay_trace_gap {incident reflected remainder : ℂ} {reflectionBound : ℝ}
    (hIncident : ‖incident‖ = 1) (hReflected : ‖reflected‖ ≤ reflectionBound) :
    1 - reflectionBound - ‖remainder‖ ≤ ‖incident + reflected + remainder‖ := by
  have hTriangle : ‖incident‖ ≤ ‖incident + reflected + remainder‖ +
      (‖reflected‖ + ‖remainder‖) := by
    calc
      ‖incident‖ = ‖(incident + reflected + remainder) - (reflected + remainder)‖ := by
        rw [add_assoc, add_sub_cancel_right]
      _ ≤ ‖incident + reflected + remainder‖ + ‖reflected + remainder‖ := norm_sub_le _ _
      _ ≤ _ := add_le_add_right (norm_add_le reflected remainder)
        ‖incident + reflected + remainder‖
  linarith only [hTriangle, hIncident, hReflected]

/-- A vanishing remainder leaves half the fixed geometrical-optics gap along
any frequency filter. The amplitudes are taken after the trace localization,
so applying this theorem needs the physical reflected expansion. -/
theorem eventually_normalRay_trace_gap {ι : Type*} {l : Filter ι}
    {a b L : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hPositive : 0 < a ∨ 0 < b) (hL : 0 < L)
    {trace incident reflected remainder : ι → ℂ}
    (hTrace : ∀ᶠ n in l, trace n = incident n + reflected n + remainder n)
    (hIncident : ∀ᶠ n in l, ‖incident n‖ = 1)
    (hReflected : ∀ᶠ n in l, ‖reflected n‖ ≤ ‖curvatureRayAmplitude a b L‖)
    (hRemainder : Tendsto remainder l (𝓝 0)) :
    ∀ᶠ n in l, (1 - ‖curvatureRayAmplitude a b L‖) / 2 ≤ ‖trace n‖ := by
  have hGap : 0 < (1 - ‖curvatureRayAmplitude a b L‖) / 2 :=
    half_pos (sub_pos.mpr (norm_curvatureRayAmplitude_lt_one_of_spreading ha hb hPositive hL))
  have hNorm : Tendsto (fun n => ‖remainder n‖) l (𝓝 0) := by
    simpa only [norm_zero] using hRemainder.norm
  filter_upwards [hTrace, hIncident, hReflected, (tendsto_order.mp hNorm).2 _ hGap]
    with n hTraceN hIncidentN hReflectedN hRemainderN
  rw [hTraceN]
  have hLower := normalRay_trace_gap (remainder := remainder n) hIncidentN hReflectedN
  linarith only [hLower, hRemainderN]

/-- In particular, the localized wall trace is eventually nonzero. -/
theorem eventually_normalRay_trace_ne_zero {ι : Type*} {l : Filter ι}
    {a b L : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hPositive : 0 < a ∨ 0 < b) (hL : 0 < L)
    {trace incident reflected remainder : ι → ℂ}
    (hTrace : ∀ᶠ n in l, trace n = incident n + reflected n + remainder n)
    (hIncident : ∀ᶠ n in l, ‖incident n‖ = 1)
    (hReflected : ∀ᶠ n in l, ‖reflected n‖ ≤ ‖curvatureRayAmplitude a b L‖)
    (hRemainder : Tendsto remainder l (𝓝 0)) :
    ∀ᶠ n in l, trace n ≠ 0 := by
  have hGap : 0 < (1 - ‖curvatureRayAmplitude a b L‖) / 2 :=
    half_pos (sub_pos.mpr (norm_curvatureRayAmplitude_lt_one_of_spreading ha hb hPositive hL))
  exact (eventually_normalRay_trace_gap ha hb hPositive hL hTrace hIncident hReflected hRemainder).mono
    (fun _ hLower => norm_pos_iff.mp (hGap.trans_le hLower))

end InverseScattering
