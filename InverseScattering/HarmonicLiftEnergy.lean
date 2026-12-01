module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Exact radial mass and energy of the harmonic cutoff -/

public noncomputable section

open Filter MeasureTheory Set
open scoped Interval Topology

set_option autoImplicit false

namespace InverseScattering

/-- The harmonic cutoff for inner radius one and outer radius s. -/
@[expose] def harmonicLift (s r : ℝ) : ℝ :=
  if r ≤ 1 then 1 else if r ≤ s then (s / r - 1) / (s - 1) else 0

/-- The harmonic formula also holds at both annular endpoints. -/
theorem harmonicLift_eq_of_mem_Icc {s r : ℝ} (hs : 1 < s) (hr : r ∈ Icc 1 s) :
    harmonicLift s r = (s / r - 1) / (s - 1) := by
  rcases hr.1.eq_or_lt with h | h
  · subst r
    rw [harmonicLift, ite_eq_left le_rfl, div_one, div_self (sub_ne_zero.mpr hs.ne')]
  · simp [harmonicLift, not_le.mpr h, hr.2]

/-- The actual derivative on the open harmonic annulus. -/
theorem hasDerivAt_harmonicLift {s r : ℝ} (hr₁ : 1 < r) (hrs : r < s) :
    HasDerivAt (harmonicLift s) (-s / ((s - 1) * r ^ 2)) r := by
  have hr₀ : r ≠ 0 := (zero_lt_one.trans hr₁).ne'
  have hDeriv : HasDerivAt (fun x : ℝ => (s / x - 1) / (s - 1))
      (-s / ((s - 1) * r ^ 2)) r := by
    have h := (((hasDerivAt_inv hr₀).const_mul s).sub_const 1).div_const (s - 1)
    convert h using 1 <;> simp only [div_eq_mul_inv, neg_mul, mul_neg, mul_assoc, mul_comm]
    rw [mul_inv_rev]
    ring
  apply hDeriv.congr_of_eventuallyEq
  filter_upwards [Ioo_mem_nhds hr₁ hrs] with x hx
  exact harmonicLift_eq_of_mem_Icc (hr₁.trans hrs) ⟨hx.1.le, hx.2.le⟩

/-- The volume mass with three-dimensional radial weight, prior to the
surface area factor. -/
theorem integral_sq_harmonicLift_mul_sq {s : ℝ} (hs : 1 < s) :
    (∫ r in (0 : ℝ)..s, r ^ 2 * harmonicLift s r ^ 2) = s / 3 := by
  have hs₀ : s - 1 ≠ 0 := (sub_pos.mpr hs).ne'
  let F (r : ℝ) := r ^ 2 * harmonicLift s r ^ 2
  let G (r : ℝ) := (r - s) ^ 2 / (s - 1) ^ 2
  have hF₀ : EqOn F (fun r : ℝ => r ^ 2) (uIcc 0 1) := by
    rw [uIcc_of_le zero_le_one]
    intro r hr
    simp [F, harmonicLift, hr.2]
  have hF₁ : EqOn F G (uIcc 1 s) := by
    rw [uIcc_of_le hs.le]
    intro r hr
    have hr₀ : r ≠ 0 := (zero_lt_one.trans_le hr.1).ne'
    simp only [F, G, harmonicLift_eq_of_mem_Icc hs hr]
    field_simp
    ring
  have hI₀ : IntervalIntegrable F volume 0 1 :=
    (((continuous_id.pow 2 : Continuous (fun r : ℝ => r ^ 2)).continuousOn).congr hF₀).intervalIntegrable
  have hG : Continuous G := (continuous_id.sub continuous_const).pow 2 |>.div_const _
  have hI₁ : IntervalIntegrable F volume 1 s :=
    (hG.continuousOn.congr hF₁).intervalIntegrable
  have hInner : (∫ r in (0 : ℝ)..1, F r) = 1 / 3 := by
    rw [intervalIntegral.integral_congr hF₀, integral_pow]
    norm_num
  have hOuter : (∫ r in (1 : ℝ)..s, F r) = (s - 1) / 3 := by
    rw [intervalIntegral.integral_congr hF₁]
    have hD (r : ℝ) : HasDerivAt (fun x : ℝ => (x - s) ^ 3 / (3 * (s - 1) ^ 2))
        (G r) r := by
      have hd := ((((hasDerivAt_id' r).sub_const s).fun_pow 3).div_const
        (3 * (s - 1) ^ 2))
      apply hd.congr_deriv
      dsimp [G]
      field_simp
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => hD r)
      (hG.intervalIntegrable _ _)]
    field_simp
    ring
  change (∫ r in (0 : ℝ)..s, F r) = _
  rw [← intervalIntegral.integral_add_adjacent_intervals hI₀ hI₁, hInner, hOuter]
  ring

/-- Exact harmonic-annulus derivative energy, prior to the surface area
factor. The derivative is the one proved for the cutoff on the open shell. -/
theorem integral_sq_harmonicLift_deriv_mul_sq {s : ℝ} (hs : 1 < s) :
    (∫ r in (1 : ℝ)..s, r ^ 2 * (-s / ((s - 1) * r ^ 2)) ^ 2) = s / (s - 1) := by
  have hs₀ : s - 1 ≠ 0 := (sub_pos.mpr hs).ne'
  let C := (s / (s - 1)) ^ 2
  have hEq : EqOn (fun r : ℝ => r ^ 2 * (-s / ((s - 1) * r ^ 2)) ^ 2)
      (fun r : ℝ => C / r ^ 2) (uIcc 1 s) := by
    rw [uIcc_of_le hs.le]
    intro r hr
    have hr₀ : r ≠ 0 := (zero_lt_one.trans_le hr.1).ne'
    dsimp [C]
    field_simp
  rw [intervalIntegral.integral_congr hEq]
  have hD (r : ℝ) (hr : r ∈ uIcc 1 s) :
      HasDerivAt (fun x : ℝ => -C / x) (C / r ^ 2) r := by
    have hr₁ : 1 ≤ r := (uIcc_of_le hs.le ▸ hr).1
    have hr₀ : r ≠ 0 := (zero_lt_one.trans_le hr₁).ne'
    have h := (hasDerivAt_inv hr₀).const_mul (-C)
    simpa only [div_eq_mul_inv, neg_mul, mul_neg, neg_neg] using h
  have hC : ContinuousOn (fun r : ℝ => C / r ^ 2) (uIcc 1 s) := by
    rw [uIcc_of_le hs.le]
    exact continuousOn_const.div (continuousOn_id.pow 2)
      (fun r hr => pow_ne_zero _ (zero_lt_one.trans_le hr.1).ne')
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hD hC.intervalIntegrable]
  dsimp [C]
  field_simp
  ring

end InverseScattering
