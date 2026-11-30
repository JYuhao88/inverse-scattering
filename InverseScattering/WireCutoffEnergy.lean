module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Radial logarithmic cutoff energy for a codimension-two wire -/

public section

open Filter Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- A unit inner cutoff that decays logarithmically between the two radii. -/
@[expose] noncomputable def wireLogCutoff (a b r : ℝ) : ℝ :=
  if r ≤ a then 1 else if b ≤ r then 0 else Real.log (b / r) / Real.log (b / a)

/-- The actual derivative on the open annulus. -/
theorem hasDerivAt_wireLogCutoff {a b r : ℝ} (ha : 0 < a) (hr : r ∈ Ioo a b) :
    HasDerivAt (wireLogCutoff a b) (-r⁻¹ / Real.log (b / a)) r := by
  have hb : 0 < b := (ha.trans hr.1).trans hr.2
  have h := ((hasDerivAt_const r (Real.log b)).sub
    (Real.hasDerivAt_log (ha.trans hr.1).ne')).div_const (Real.log (b / a))
  rw [zero_sub] at h
  apply h.congr_of_eventuallyEq
  filter_upwards [isOpen_Ioo.mem_nhds hr] with t ht
  simp [wireLogCutoff, not_le.mpr ht.1, not_le.mpr ht.2,
    Real.log_div hb.ne' (ha.trans ht.1).ne']

/-- Integration of the radial energy with the normal-polar Jacobian `r`. -/
theorem integral_wireLogCutoff_energy {a b : ℝ} (ha : 0 < a) (hab : a < b) :
    (∫ r in a..b, r * (deriv (wireLogCutoff a b) r) ^ 2) = (Real.log (b / a))⁻¹ := by
  have hlog : 0 < Real.log (b / a) := Real.log_pos ((lt_div_iff₀ ha).mpr (by simpa using hab))
  calc
    (∫ r in a..b, r * (deriv (wireLogCutoff a b) r) ^ 2) =
        ∫ r in a..b, (Real.log (b / a) ^ 2)⁻¹ * r⁻¹ := by
      apply intervalIntegral.integral_congr_uIoo
      rw [uIoo_of_le hab.le]
      intro r hr
      dsimp only
      rw [(hasDerivAt_wireLogCutoff ha hr).deriv]
      field_simp [(ha.trans hr.1).ne', hlog.ne']
    _ = (Real.log (b / a) ^ 2)⁻¹ * Real.log (b / a) := by
      rw [intervalIntegral.integral_const_mul, integral_inv_of_pos ha (ha.trans hab)]
    _ = (Real.log (b / a))⁻¹ := by
      field_simp [hlog.ne']

/-- The outer support radius `sqrt (a * R)` gives an exact energy in terms of
the fixed scale `R` and the inner radius `a`. -/
theorem integral_wireLogCutoff_sqrt_energy {a R : ℝ} (ha : 0 < a) (haR : a < R) :
    (∫ r in a..Real.sqrt (a * R), r * (deriv (wireLogCutoff a (Real.sqrt (a * R))) r) ^ 2) =
      2 / Real.log (R / a) := by
  have hR := ha.trans haR
  have hp := mul_pos ha hR
  have hsmall : a < Real.sqrt (a * R) := by
    have hsq := Real.sq_sqrt hp.le
    have hproduct := mul_lt_mul_of_pos_left haR ha
    nlinarith [Real.sqrt_nonneg (a * R)]
  rw [integral_wireLogCutoff_energy ha hsmall]
  have hlog : Real.log (Real.sqrt (a * R) / a) = Real.log (R / a) / 2 := by
    rw [Real.log_div (Real.sqrt_pos.2 hp).ne' ha.ne', Real.log_sqrt hp.le,
      Real.log_mul ha.ne' hR.ne', Real.log_div hR.ne' ha.ne']
    ring
  rw [hlog, inv_div]

/-- The actual transition energy tends to zero while both radii shrink to the wire. -/
theorem tendsto_integral_wireLogCutoff_sqrt_energy {R : ℝ} (hR : 0 < R) :
    Tendsto (fun a : ℝ => ∫ r in a..Real.sqrt (a * R),
      r * (deriv (wireLogCutoff a (Real.sqrt (a * R))) r) ^ 2) (𝓝[>] 0) (𝓝 0) := by
  have hRatio : Tendsto (fun a : ℝ => R / a) (𝓝[>] 0) atTop := by
    simpa only [div_eq_mul_inv] using
      (tendsto_inv_nhdsGT_zero (𝕜 := ℝ)).const_mul_atTop hR
  have h := (Real.tendsto_log_atTop.comp hRatio).const_div_atTop 2
  apply h.congr'
  have hlt : ∀ᶠ a in 𝓝[>] (0 : ℝ), a < R :=
    (gt_mem_nhds hR).filter_mono nhdsWithin_le_nhds
  filter_upwards [eventually_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0), hlt]
    with a ha haR
  exact (integral_wireLogCutoff_sqrt_energy ha haR).symm

end InverseScattering
