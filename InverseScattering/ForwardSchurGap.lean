module

public import Mathlib.Analysis.Analytic.Basic
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cayley comparison for forward values in the upper half-plane -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- Cayley transform with a positive imaginary center. -/
@[expose] def forwardCayley (α : ℝ) (w : ℂ) : ℂ :=
  (w - (α : ℂ) * Complex.I) / (w + (α : ℂ) * Complex.I)

private theorem le_norm_forwardCayley_denominator {α : ℝ} (hα : 0 < α)
    {w : ℂ} (hw : 0 ≤ w.im) : α ≤ ‖w + (α : ℂ) * Complex.I‖ := by
  have him : (w + (α : ℂ) * Complex.I).im = w.im + α := by
    simp [Complex.mul_im]
  have h := Complex.abs_im_le_norm (w + (α : ℂ) * Complex.I)
  rw [him, abs_of_nonneg (add_nonneg hw hα.le)] at h
  linarith

private theorem forwardCayley_denominator_ne_zero {α : ℝ} (hα : 0 < α)
    {w : ℂ} (hw : 0 ≤ w.im) : w + (α : ℂ) * Complex.I ≠ 0 := by
  intro h
  have hn := le_norm_forwardCayley_denominator hα hw
  rw [h, norm_zero] at hn
  exact (not_le_of_gt hα) hn

/-- An analytic upper-half-plane-valued function has an analytic Cayley transform. -/
theorem analyticOnNhd_forwardCayley {α : ℝ} (hα : 0 < α) {U : Set ℂ} {f : ℂ → ℂ}
    (hf : AnalyticOnNhd ℂ f U) (hfUpper : ∀ z ∈ U, 0 ≤ (f z).im) :
    AnalyticOnNhd ℂ (fun z => forwardCayley α (f z)) U := by
  intro z hz
  exact ((hf z hz).sub analyticAt_const).div ((hf z hz).add analyticAt_const)
    (forwardCayley_denominator_ne_zero hα (hfUpper z hz))

private theorem forwardCayley_norm_sq_identity (α : ℝ) (w : ℂ) :
    ‖w + (α : ℂ) * Complex.I‖ ^ 2 - ‖w - (α : ℂ) * Complex.I‖ ^ 2 = 4 * α * w.im := by
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im, Complex.I_re, Complex.I_im, mul_zero, mul_one, sub_zero, add_zero]
  ring

/-- The closed upper half-plane maps into the closed unit disk. -/
theorem norm_forwardCayley_le_one {α : ℝ} (hα : 0 < α)
    {w : ℂ} (hw : 0 ≤ w.im) : ‖forwardCayley α w‖ ≤ 1 := by
  have hsq : ‖w - (α : ℂ) * Complex.I‖ ^ 2 ≤ ‖w + (α : ℂ) * Complex.I‖ ^ 2 := by
    rw [← sub_nonneg, forwardCayley_norm_sq_identity]
    positivity
  rw [forwardCayley, norm_div, div_le_iff₀
    (hα.trans_le (le_norm_forwardCayley_denominator hα hw)), one_mul]
  exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp hsq

/-- The open upper half-plane maps into the open unit disk. -/
theorem norm_forwardCayley_lt_one {α : ℝ} (hα : 0 < α)
    {w : ℂ} (hw : 0 < w.im) : ‖forwardCayley α w‖ < 1 := by
  have hsq : ‖w - (α : ℂ) * Complex.I‖ ^ 2 < ‖w + (α : ℂ) * Complex.I‖ ^ 2 := by
    rw [← sub_pos, forwardCayley_norm_sq_identity]
    positivity
  rw [forwardCayley, norm_div, div_lt_iff₀
    (hα.trans_le (le_norm_forwardCayley_denominator hα hw.le)), one_mul]
  exact (sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).mp hsq

/-- The exact difference after dividing by two. -/
theorem forwardCayley_half_sub {α : ℝ} (hα : 0 < α)
    {w v : ℂ} (hw : 0 ≤ w.im) (hv : 0 ≤ v.im) :
    (forwardCayley α w - forwardCayley α v) / 2 =
      ((α : ℂ) * Complex.I * (w - v)) /
        ((w + (α : ℂ) * Complex.I) * (v + (α : ℂ) * Complex.I)) := by
  unfold forwardCayley
  field_simp [forwardCayley_denominator_ne_zero hα hw,
    forwardCayley_denominator_ne_zero hα hv]
  ring

/-- Dividing the Cayley difference by two gives Lipschitz constant \(1/\alpha\). -/
theorem norm_forwardCayley_half_sub_le {α : ℝ} (hα : 0 < α)
    {w v : ℂ} (hw : 0 ≤ w.im) (hv : 0 ≤ v.im) :
    ‖(forwardCayley α w - forwardCayley α v) / 2‖ ≤ ‖w - v‖ / α := by
  rw [forwardCayley_half_sub hα hw hv, norm_div, norm_mul, norm_mul, norm_mul,
    Complex.norm_of_nonneg hα.le, Complex.norm_I, mul_one]
  have hwα := le_norm_forwardCayley_denominator hα hw
  have hvα := le_norm_forwardCayley_denominator hα hv
  rw [div_le_div_iff₀ (mul_pos (hα.trans_le hwα) (hα.trans_le hvα)) hα]
  calc
    _ = ‖w - v‖ * (α * α) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (mul_le_mul hwα hvα hα.le (norm_nonneg _)) (norm_nonneg _)

private theorem forwardCayley_imaginary (α u : ℝ) :
    forwardCayley α ((u : ℂ) * Complex.I) = (((u - α) / (u + α) : ℝ) : ℂ) := by
  rw [forwardCayley, ← sub_mul, ← add_mul, mul_div_mul_right _ _ Complex.I_ne_zero]
  simp

/-- Exact Cayley half-distance of ordered nonnegative imaginary values. -/
theorem norm_forwardCayley_half_sub_imaginary {α u v : ℝ}
    (hα : 0 < α) (hv : 0 ≤ v) (hvu : v ≤ u) :
    ‖(forwardCayley α ((u : ℂ) * Complex.I) -
        forwardCayley α ((v : ℂ) * Complex.I)) / 2‖ =
      α * (u - v) / ((u + α) * (v + α)) := by
  have hu := hv.trans hvu
  have hdenu := add_pos_of_nonneg_of_pos hu hα
  have hdenv := add_pos_of_nonneg_of_pos hv hα
  rw [forwardCayley_imaginary α u, forwardCayley_imaginary α v]
  have hreal : (((u - α) / (u + α) - (v - α) / (v + α)) / 2 : ℝ) =
      α * (u - v) / ((u + α) * (v + α)) := by
    field_simp [hdenu.ne', hdenv.ne']
    ring
  have hcast :
      (((u - α) / (u + α) : ℝ) : ℂ) - (((v - α) / (v + α) : ℝ) : ℂ) =
        ((((u - α) / (u + α) - (v - α) / (v + α)) : ℝ) : ℂ) := by push_cast; rfl
  rw [hcast, ← Complex.ofReal_ofNat, ← Complex.ofReal_div, hreal]
  exact Complex.norm_of_nonneg (by positivity)

/-- The geometric-mean parameter attains the square-root gap. -/
theorem norm_forwardCayley_half_sub_geometric_mean {u v : ℝ}
    (hv : 0 < v) (hvu : v ≤ u) :
    ‖(forwardCayley (Real.sqrt (u * v)) ((u : ℂ) * Complex.I) -
        forwardCayley (Real.sqrt (u * v)) ((v : ℂ) * Complex.I)) / 2‖ =
      (Real.sqrt u - Real.sqrt v) / (Real.sqrt u + Real.sqrt v) := by
  have hu := hv.trans_le hvu
  have hsu := Real.sqrt_pos.2 hu
  have hsv := Real.sqrt_pos.2 hv
  rw [norm_forwardCayley_half_sub_imaginary (Real.sqrt_pos.2 (mul_pos hu hv)) hv.le hvu]
  rw [Real.sqrt_mul hu.le, ← Real.sq_sqrt hu.le, ← Real.sq_sqrt hv.le]
  rw [Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs, abs_of_pos hsu, abs_of_pos hsv]
  field_simp [hsu.ne', hsv.ne', (add_pos hsu hsv).ne']
  ring

/-- No positive Cayley parameter yields a larger imaginary-axis gap. -/
theorem norm_forwardCayley_half_sub_le_geometric_mean_gap {α u v : ℝ}
    (hα : 0 < α) (hv : 0 < v) (hvu : v ≤ u) :
    ‖(forwardCayley α ((u : ℂ) * Complex.I) -
        forwardCayley α ((v : ℂ) * Complex.I)) / 2‖ ≤
      (Real.sqrt u - Real.sqrt v) / (Real.sqrt u + Real.sqrt v) := by
  have hu := hv.trans_le hvu
  have hsu := Real.sqrt_pos.2 hu
  have hsv := Real.sqrt_pos.2 hv
  have hs := add_pos hsu hsv
  have hvu' := Real.sqrt_le_sqrt hvu
  have hineq : α * (Real.sqrt u + Real.sqrt v) ^ 2 ≤ (u + α) * (v + α) := by
    rw [← Real.sq_sqrt hu.le, ← Real.sq_sqrt hv.le]
    rw [Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs, abs_of_pos hsu, abs_of_pos hsv]
    nlinarith only [sq_nonneg (α - Real.sqrt u * Real.sqrt v)]
  rw [norm_forwardCayley_half_sub_imaginary hα hv.le hvu]
  rw [div_le_div_iff₀ (mul_pos (add_pos hu hα) (add_pos hv hα)) hs]
  have hfactor : u - v =
      (Real.sqrt u - Real.sqrt v) * (Real.sqrt u + Real.sqrt v) := by
    nlinarith only [Real.sq_sqrt hu.le, Real.sq_sqrt hv.le]
  rw [hfactor]
  calc
    _ = (Real.sqrt u - Real.sqrt v) * (α * (Real.sqrt u + Real.sqrt v) ^ 2) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hineq (sub_nonneg.mpr hvu')

/-- Strict imaginary-axis contrast produces a positive optimized disk gap. -/
theorem norm_forwardCayley_half_sub_geometric_mean_pos {u v : ℝ}
    (hv : 0 < v) (hvu : v < u) :
    0 < ‖(forwardCayley (Real.sqrt (u * v)) ((u : ℂ) * Complex.I) -
        forwardCayley (Real.sqrt (u * v)) ((v : ℂ) * Complex.I)) / 2‖ := by
  rw [norm_forwardCayley_half_sub_geometric_mean hv hvu.le]
  exact div_pos (sub_pos.mpr (Real.sqrt_lt_sqrt hv.le hvu))
    (add_pos (Real.sqrt_pos.2 (hv.trans hvu)) (Real.sqrt_pos.2 hv))

end InverseScattering
