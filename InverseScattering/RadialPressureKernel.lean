module

public import Mathlib.MeasureTheory.Integral.IntegralEqImproper
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Smooth radial pressure kernel and its mass in dimension three -/

public noncomputable section

open Filter MeasureTheory Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

@[expose] def radialPressureRadius (ε r : ℝ) : ℝ :=
  Real.sqrt (r ^ 2 + ε ^ 2)

@[expose] def radialPressureSmoothLap (ε r : ℝ) : ℝ :=
  2 / radialPressureRadius ε r + ε ^ 2 / (radialPressureRadius ε r) ^ 3

@[expose] def radialPressureKernel (ε r : ℝ) : ℝ :=
  15 * ε ^ 4 / (radialPressureRadius ε r) ^ 7

private theorem radius_pos {ε : ℝ} (he : ε ≠ 0) (r : ℝ) :
    0 < radialPressureRadius ε r :=
  Real.sqrt_pos.mpr (add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero he))

private theorem radius_sq {ε r : ℝ} :
    (radialPressureRadius ε r) ^ 2 = r ^ 2 + ε ^ 2 :=
  Real.sq_sqrt (add_nonneg (sq_nonneg _) (sq_nonneg _))

theorem radialPressureKernel_nonneg (ε r : ℝ) : 0 ≤ radialPressureKernel ε r := by
  unfold radialPressureKernel radialPressureRadius
  positivity

theorem hasDerivAt_radialPressureRadius {ε : ℝ} (he : ε ≠ 0) (r : ℝ) :
    HasDerivAt (radialPressureRadius ε) (r / radialPressureRadius ε r) r := by
  have hh : HasDerivAt (fun t : ℝ => t ^ 2 + ε ^ 2) (2 * r) r := by
    simpa using (hasDerivAt_pow 2 r).add_const (ε ^ 2)
  apply (hh.sqrt (add_pos_of_nonneg_of_pos (sq_nonneg r) (sq_pos_of_ne_zero he)).ne').congr_deriv
  change 2 * r / (2 * radialPressureRadius ε r) = r / radialPressureRadius ε r
  field_simp [(radius_pos he r).ne']

private theorem hasDerivAt_smoothLap {ε : ℝ} (he : ε ≠ 0) (r : ℝ) :
    HasDerivAt (radialPressureSmoothLap ε)
      (-(r * (2 * r ^ 2 + 5 * ε ^ 2)) / (radialPressureRadius ε r) ^ 5) r := by
  let S := radialPressureRadius ε r
  have hS : S ≠ 0 := (radius_pos he r).ne'
  have hp := hasDerivAt_radialPressureRadius he r
  have h₁ := (hasDerivAt_const r (2 : ℝ)).div hp hS
  have h₂ := (hasDerivAt_const r (ε ^ 2)).div (hp.pow 3) (pow_ne_zero _ hS)
  apply (h₁.fun_add h₂).congr_deriv
  change (0 * S - 2 * (r / S)) / S ^ 2 +
    (0 * S ^ 3 - ε ^ 2 * (3 * S ^ 2 * (r / S))) / (S ^ 3) ^ 2 =
      -(r * (2 * r ^ 2 + 5 * ε ^ 2)) / S ^ 5
  have hrewrite : (0 * S - 2 * (r / S)) / S ^ 2 +
      (0 * S ^ 3 - ε ^ 2 * (3 * S ^ 2 * (r / S))) / (S ^ 3) ^ 2 =
      -(r * (2 * S ^ 2 + 3 * ε ^ 2)) / S ^ 5 := by
    field_simp [hS]
    ring
  rw [hrewrite, show S ^ 2 = r ^ 2 + ε ^ 2 from radius_sq]
  ring

private def radialPressureRatio (ε r : ℝ) : ℝ := r / radialPressureRadius ε r

private def radialPressureFlux (ε r : ℝ) : ℝ :=
  5 * radialPressureRatio ε r ^ 3 - 3 * radialPressureRatio ε r ^ 5

private theorem hasDerivAt_radialPressureRatio {ε : ℝ} (he : ε ≠ 0) (r : ℝ) :
    HasDerivAt (radialPressureRatio ε) (ε ^ 2 / (radialPressureRadius ε r) ^ 3) r := by
  let S := radialPressureRadius ε r
  have hS : S ≠ 0 := (radius_pos he r).ne'
  apply ((hasDerivAt_id' r).div (hasDerivAt_radialPressureRadius he r) hS).congr_deriv
  change (1 * S - r * (r / S)) / S ^ 2 = ε ^ 2 / S ^ 3
  field_simp [hS]
  nlinarith only [show S ^ 2 = r ^ 2 + ε ^ 2 from radius_sq]

private theorem hasDerivAt_radialPressureFlux {ε : ℝ} (he : ε ≠ 0) (r : ℝ) :
    HasDerivAt (radialPressureFlux ε) (r ^ 2 * radialPressureKernel ε r) r := by
  let S := radialPressureRadius ε r
  have hS : S ≠ 0 := (radius_pos he r).ne'
  have ht := hasDerivAt_radialPressureRatio he r
  apply (((ht.pow 3).const_mul 5).sub ((ht.pow 5).const_mul 3)).congr_deriv
  change 5 * (3 * (r / S) ^ 2 * (ε ^ 2 / S ^ 3)) -
    3 * (5 * (r / S) ^ 4 * (ε ^ 2 / S ^ 3)) = r ^ 2 * (15 * ε ^ 4 / S ^ 7)
  have hRewrite : 5 * (3 * (r / S) ^ 2 * (ε ^ 2 / S ^ 3)) -
      3 * (5 * (r / S) ^ 4 * (ε ^ 2 / S ^ 3)) =
      15 * r ^ 2 * ε ^ 2 * (S ^ 2 - r ^ 2) / S ^ 7 := by
    field_simp [hS]
    ring
  rw [hRewrite, show S ^ 2 = r ^ 2 + ε ^ 2 from radius_sq, add_sub_cancel_left]
  ring

/-- The smooth radial profile has the stated Laplacian in radial divergence form. -/
theorem radialPressure_divergence_lap {ε r : ℝ} (he : ε ≠ 0) (hr : r ≠ 0) :
    deriv (fun t => t ^ 2 * deriv (radialPressureRadius ε) t) r / r ^ 2 =
      radialPressureSmoothLap ε r := by
  simp_rw [(hasDerivAt_radialPressureRadius he _).deriv]
  have hd := ((hasDerivAt_pow 2 r).fun_mul (hasDerivAt_radialPressureRatio he r)).deriv
  norm_num [radialPressureRatio] at hd
  rw [hd]
  unfold radialPressureSmoothLap
  field_simp [(radius_pos he r).ne', hr]

/-- The second radial Laplacian is the negative smooth pressure kernel. -/
theorem radialPressure_divergence_bilap {ε r : ℝ} (he : ε ≠ 0) (hr : r ≠ 0) :
    -(deriv (fun t => t ^ 2 * deriv (radialPressureSmoothLap ε) t) r / r ^ 2) =
      radialPressureKernel ε r := by
  have hf : (fun t => t ^ 2 * deriv (radialPressureSmoothLap ε) t) =
      fun t => -(radialPressureFlux ε t) := by
    funext t
    let S := radialPressureRadius ε t
    rw [(hasDerivAt_smoothLap he t).deriv]
    change t ^ 2 * (-(t * (2 * t ^ 2 + 5 * ε ^ 2)) / S ^ 5) =
      -(5 * (t / S) ^ 3 - 3 * (t / S) ^ 5)
    have hrew : t ^ 2 * (-(t * (2 * t ^ 2 + 5 * ε ^ 2)) / S ^ 5) =
        -(5 * t ^ 3 * (t ^ 2 + ε ^ 2) - 3 * t ^ 5) / S ^ 5 := by ring
    rw [hrew, ← radius_sq]
    field_simp [(radius_pos he t).ne']
    ring
  rw [hf, (hasDerivAt_radialPressureFlux he r).fun_neg.deriv]
  field_simp [hr]

private theorem tendsto_radialPressureRatio (ε : ℝ) :
    Tendsto (radialPressureRatio ε) atTop (𝓝 1) := by
  have ht : Tendsto (fun r : ℝ => 1 + (ε * r⁻¹) ^ 2) atTop (𝓝 1) := by
    simpa using (((tendsto_inv_atTop_zero.const_mul ε).pow 2).const_add 1)
  have hlim := ht.sqrt.inv₀ (by norm_num : Real.sqrt (1 : ℝ) ≠ 0)
  have heq : (fun r : ℝ => 1 / Real.sqrt (1 + (ε * r⁻¹) ^ 2)) =ᶠ[atTop] radialPressureRatio ε := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
    have hsq : r ^ 2 + ε ^ 2 = r ^ 2 * (1 + (ε * r⁻¹) ^ 2) := by
      field_simp [hr.ne']
    unfold radialPressureRatio radialPressureRadius
    rw [hsq, Real.sqrt_mul (sq_nonneg r), Real.sqrt_sq hr.le]
    field_simp [hr.ne', (Real.sqrt_pos.mpr (by positivity : 0 < 1 + (ε * r⁻¹) ^ 2)).ne']
  have htend : Tendsto (fun r : ℝ => 1 / Real.sqrt (1 + (ε * r⁻¹) ^ 2)) atTop (𝓝 1) := by
    simpa only [one_div, Real.sqrt_one, inv_one] using hlim
  exact htend.congr' heq

/-- The radial integral with the spherical surface factor has mass (8pi). -/
theorem integral_radialPressureKernel {ε : ℝ} (he : ε ≠ 0) :
    (∫ r in Ioi (0 : ℝ), (4 * Real.pi) * (r ^ 2 * radialPressureKernel ε r)) = 8 * Real.pi := by
  have hp := tendsto_radialPressureRatio ε
  have hlim : Tendsto (radialPressureFlux ε) atTop (𝓝 2) := by
    unfold radialPressureFlux
    simpa only [one_pow, mul_one, show (5 - 3 : ℝ) = 2 by norm_num] using
      (((hp.pow 3).const_mul 5).sub ((hp.pow 5).const_mul 3))
  have hInt := integral_Ioi_of_hasDerivAt_of_nonneg'
    (a := (0 : ℝ)) (fun r _ => hasDerivAt_radialPressureFlux he r)
    (fun r _ => mul_nonneg (sq_nonneg r) (radialPressureKernel_nonneg ε r)) hlim
  have h0 : radialPressureFlux ε 0 = 0 := by simp [radialPressureFlux, radialPressureRatio]
  rw [h0, sub_zero] at hInt
  rw [integral_const_mul, hInt]
  ring

end InverseScattering
