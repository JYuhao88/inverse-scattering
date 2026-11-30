module

public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The logarithmic barrier in the critical Schwarz cone -/

public noncomputable section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- The radial critical barrier with a zero at the radius R. -/
@[expose] def schwarzLogBarrier (R r : ℝ) : ℝ :=
  Real.sqrt r * Real.log (r / R)

/-- The ordinary first derivative for positive radius. -/
@[expose] def schwarzLogBarrierSlope (R r : ℝ) : ℝ :=
  (2 + Real.log (r / R)) / (2 * Real.sqrt r)

private theorem hasDerivAt_log_ratio {R r : ℝ} (hR : R ≠ 0) (hr : r ≠ 0) :
    HasDerivAt (fun t => Real.log (t / R)) r⁻¹ r := by
  have hd := (Real.hasDerivAt_log (div_ne_zero hr hR)).comp r
    ((hasDerivAt_id' r).div_const R)
  apply hd.congr_deriv
  field_simp [hr, hR]

theorem hasDerivAt_schwarzLogBarrier {R r : ℝ} (hR : R ≠ 0) (hr : 0 < r) :
    HasDerivAt (schwarzLogBarrier R) (schwarzLogBarrierSlope R r) r := by
  let u := Real.sqrt r
  let L := Real.log (r / R)
  have hu : u ≠ 0 := (Real.sqrt_pos.mpr hr).ne'
  have hsq : u ^ 2 = r := Real.sq_sqrt hr.le
  apply ((Real.hasDerivAt_sqrt hr.ne').fun_mul (hasDerivAt_log_ratio hR hr.ne')).congr_deriv
  change 1 / (2 * u) * L + u * r⁻¹ = (2 + L) / (2 * u)
  rw [← hsq]
  field_simp [hu]
  ring

private theorem hasDerivAt_schwarzLogBarrierSlope {R r : ℝ} (hR : R ≠ 0) (hr : 0 < r) :
    HasDerivAt (schwarzLogBarrierSlope R) (-schwarzLogBarrier R r / (4 * r ^ 2)) r := by
  let u := Real.sqrt r
  let L := Real.log (r / R)
  have hu : u ≠ 0 := (Real.sqrt_pos.mpr hr).ne'
  have hsq : u ^ 2 = r := Real.sq_sqrt hr.le
  have hd : HasDerivAt (fun t => 2 * Real.sqrt t) (1 / u) r := by
    apply ((Real.hasDerivAt_sqrt hr.ne').const_mul 2).congr_deriv
    change 2 * (1 / (2 * u)) = 1 / u
    field_simp [hu]
  apply (((hasDerivAt_log_ratio hR hr.ne').const_add 2).fun_div hd
    (mul_ne_zero two_ne_zero hu)).congr_deriv
  change (r⁻¹ * (2 * u) - (2 + L) * (1 / u)) / (2 * u) ^ 2 =
    -(u * L) / (4 * r ^ 2)
  rw [← hsq]
  field_simp [hu]
  ring

/-- The actual second derivative solves the radial critical equation. -/
theorem hasDerivAt_deriv_schwarzLogBarrier {R r : ℝ} (hR : R ≠ 0) (hr : 0 < r) :
    HasDerivAt (deriv (schwarzLogBarrier R)) (-schwarzLogBarrier R r / (4 * r ^ 2)) r := by
  apply (hasDerivAt_schwarzLogBarrierSlope hR hr).congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds hr] with t ht
  exact (hasDerivAt_schwarzLogBarrier hR ht).deriv

theorem deriv_deriv_schwarzLogBarrier {R r : ℝ} (hR : R ≠ 0) (hr : 0 < r) :
    deriv (deriv (schwarzLogBarrier R)) r = -schwarzLogBarrier R r / (4 * r ^ 2) :=
  (hasDerivAt_deriv_schwarzLogBarrier hR hr).deriv

/-- At the base radius, the logarithmic barrier vanishes. -/
theorem schwarzLogBarrier_self (R : ℝ) : schwarzLogBarrier R R = 0 := by
  simp [schwarzLogBarrier]

/-- Beyond its base radius the barrier slope is at least the reciprocal square
root. The inequality holds at the zero as well. -/
theorem schwarzLogBarrier_deriv_ge {R r : ℝ} (hR : 0 < R) (hr : R ≤ r) :
    1 / Real.sqrt r ≤ deriv (schwarzLogBarrier R) r := by
  have hPos : 0 < r := hR.trans_le hr
  rw [(hasDerivAt_schwarzLogBarrier hR.ne' hPos).deriv, schwarzLogBarrierSlope]
  have hLog := Real.log_nonneg ((le_div_iff₀ hR).mpr (by simpa only [one_mul] using hr))
  have hs := Real.sqrt_pos.mpr hPos
  rw [show 1 / Real.sqrt r = 2 / (2 * Real.sqrt r) by field_simp [hs.ne']]
  exact div_le_div_of_nonneg_right (le_add_of_nonneg_right hLog) (by positivity)

theorem schwarzLogBarrier_strictMonoOn {R : ℝ} (hR : 0 < R) :
    StrictMonoOn (schwarzLogBarrier R) (Ici R) := by
  apply strictMonoOn_of_deriv_pos (convex_Ici _)
  · intro x hx
    exact (hasDerivAt_schwarzLogBarrier hR.ne' (hR.trans_le hx)).continuousAt.continuousWithinAt
  · intro x hx
    have hx' := interior_subset hx
    exact (one_div_pos.mpr (Real.sqrt_pos.mpr (hR.trans_le hx'))).trans_le
      (schwarzLogBarrier_deriv_ge hR hx')

/-- A lower bound obtained directly from the elementary logarithm inequality. -/
theorem schwarzLogBarrier_ge_distance_div_sqrt {R r : ℝ} (hR : 0 < R) (hr : 0 < r) :
    (r - R) / Real.sqrt r ≤ schwarzLogBarrier R r := by
  let v := Real.sqrt r
  have hv : 0 < v := Real.sqrt_pos.mpr hr
  have hvSq : v ^ 2 = r := Real.sq_sqrt hr.le
  have hLog := Real.one_sub_inv_le_log_of_pos (div_pos hr hR)
  change (r - R) / v ≤ v * Real.log (r / R)
  calc
    _ = v * (1 - (r / R)⁻¹) := by
      rw [inv_div, ← hvSq]
      field_simp [hv.ne']
    _ ≤ _ := mul_le_mul_of_nonneg_left hLog hv.le

/-- The positive constant used one unit above the comparison face. -/
theorem schwarzLogBarrier_ge_one_div_sqrt_after_one {R r : ℝ} (hR : 0 < R)
    (hr : R + 1 ≤ r) : 1 / Real.sqrt (R + 1) ≤ schwarzLogBarrier R r := by
  have h₀ : R ≤ R + 1 := le_add_of_nonneg_right zero_le_one
  have h := schwarzLogBarrier_ge_distance_div_sqrt hR (hR.trans_le h₀)
  rw [add_sub_cancel_left] at h
  exact h.trans ((schwarzLogBarrier_strictMonoOn hR).monotoneOn h₀ (h₀.trans hr) hr)

end InverseScattering
