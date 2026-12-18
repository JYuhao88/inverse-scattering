module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # An interior trace estimate on a quarter period

The two completions of the square use disjoint sides of an interior point.
Neither quotient is evaluated at a pole. The pointwise and weighted bounds
apply to absolutely continuous real slices with square-integrable derivative.
The passage from a scattering problem to such slices is a separate step.
-/

public section

open MeasureTheory Set Real

set_option autoImplicit false

namespace InverseScattering.QuarterCell

variable {f : ℝ → ℝ} {t : ℝ}

private theorem energy_integrable {a b : ℝ} (hf : AbsolutelyContinuousOnInterval f a b)
    (hD : IntervalIntegrable (fun x => deriv f x ^ 2) volume a b) :
    IntervalIntegrable (fun x => deriv f x ^ 2 - f x ^ 2) volume a b :=
  hD.sub (hf.continuousOn.pow 2).intervalIntegrable

/-- On a pole-free interval the extra terms form the derivative of `g f²`. -/
private theorem complete_square {a b : ℝ} {g : ℝ → ℝ}
    (hf : AbsolutelyContinuousOnInterval f a b)
    (hD : IntervalIntegrable (fun x => deriv f x ^ 2) volume a b)
    (hg : ContDiffOn ℝ 1 g (uIcc a b))
    (hode : ∀ x ∈ uIcc a b, HasDerivAt g (1 + g x ^ 2) x) :
    (∫ x in a..b, (deriv f x + g x * f x) ^ 2) =
      (∫ x in a..b, deriv f x ^ 2 - f x ^ 2) + (g b * f b ^ 2 - g a * f a ^ 2) := by
  have hG := hg.absolutelyContinuousOnInterval.fun_mul (hf.fun_mul hf)
  have hE := energy_integrable hf hD
  rw [sq (f b), sq (f a), ← hG.integral_deriv_eq_sub,
    ← intervalIntegral.integral_add hE hG.intervalIntegrable_deriv]
  apply intervalIntegral.integral_congr_ae
  filter_upwards [hf.ae_differentiableAt] with x hx hx'
  have h := uIoc_subset_uIcc hx'
  have hd := (hx h).hasDerivAt
  rw [((hode x h).fun_mul (hd.fun_mul hd)).deriv]
  ring

private theorem cos_ne {x : ℝ} (hx : 0 ≤ x) (hx' : x < π / 2) : cos x ≠ 0 :=
  (cos_pos_of_mem_Ioo ⟨(neg_lt_zero.mpr pi_div_two_pos).trans_le hx, hx'⟩).ne'

private theorem sin_ne {x : ℝ} (hx : 0 < x) (hx' : x ≤ π / 2) : sin x ≠ 0 :=
  (sin_pos_of_mem_Ioo ⟨hx, hx'.trans_lt (half_lt_self pi_pos)⟩).ne'

/-- The exact remainder for an interior trace, with free endpoints. -/
theorem split_identity (hf : AbsolutelyContinuousOnInterval f 0 (π / 2))
    (hD : IntervalIntegrable (fun x => deriv f x ^ 2) volume 0 (π / 2))
    (ht : t ∈ Ioo 0 (π / 2)) :
    (∫ x in (0 : ℝ)..π / 2, deriv f x ^ 2 - f x ^ 2) + f t ^ 2 / (sin t * cos t) =
      (∫ x in (0 : ℝ)..t, (deriv f x + tan x * f x) ^ 2) +
      (∫ x in t..π / 2, (deriv f x - cot x * f x) ^ 2) := by
  have hmem := Icc_subset_uIcc (Ioo_subset_Icc_self ht)
  have hL := uIcc_subset_uIcc_left hmem
  have hR := uIcc_subset_uIcc_right hmem
  have hc (x : ℝ) (hx : x ∈ uIcc 0 t) : cos x ≠ 0 := by
    rw [uIcc_of_le ht.1.le] at hx
    exact cos_ne hx.1 (hx.2.trans_lt ht.2)
  have hs (x : ℝ) (hx : x ∈ uIcc t (π / 2)) : sin x ≠ 0 := by
    rw [uIcc_of_le ht.2.le] at hx
    exact sin_ne (ht.1.trans_le hx.1) hx.2
  have left := complete_square (hf.mono hL) (hD.mono_set hL) (g := fun x => sin x / cos x)
    (contDiff_sin.contDiffOn.div contDiff_cos.contDiffOn hc) (by
      intro x hx
      have cx := hc x hx
      convert (hasDerivAt_sin x).fun_div (hasDerivAt_cos x) cx using 1
      field_simp
      ring)
  have right := complete_square (hf.mono hR) (hD.mono_set hR) (g := fun x => -(cos x / sin x))
    (contDiff_cos.contDiffOn.div contDiff_sin.contDiffOn hs).neg (by
      intro x hx
      have sx := hs x hx
      convert ((hasDerivAt_cos x).fun_div (hasDerivAt_sin x) sx).neg using 1
      field_simp
      ring)
  have hE := energy_integrable hf hD
  have htr : sin t / cos t + cos t / sin t = 1 / (sin t * cos t) := by
    have ct := cos_ne ht.1.le ht.2
    have st := sin_ne ht.1 ht.2.le
    field_simp
    linarith only [sin_sq_add_cos_sq t]
  simp only [sin_zero, cos_pi_div_two, zero_div, neg_zero, zero_mul, sub_zero,
    neg_mul, ← sub_eq_add_neg] at left right
  simp only [tan_eq_sin_div_cos, cot_eq_cos_div_sin]
  rw [left, right, ← intervalIntegral.integral_add_adjacent_intervals
    (hE.mono_set hL) (hE.mono_set hR)]
  rw [div_eq_mul_one_div (f t ^ 2), ← htr]
  ring

/-- A zero at the sample forces nonnegative energy. For a nonzero trace the
loss is bounded by its square divided by the product of the two reference values. -/
theorem trace_bound (hf : AbsolutelyContinuousOnInterval f 0 (π / 2))
    (hD : IntervalIntegrable (fun x => deriv f x ^ 2) volume 0 (π / 2))
    (ht : t ∈ Ioo 0 (π / 2)) :
    -(f t ^ 2) / (sin t * cos t) ≤ ∫ x in (0 : ℝ)..π / 2, deriv f x ^ 2 - f x ^ 2 := by
  rw [neg_div, neg_le_iff_add_nonneg, split_identity hf hD ht]
  exact add_nonneg (intervalIntegral.integral_nonneg ht.1.le fun _ _ => sq_nonneg _)
    (intervalIntegral.integral_nonneg ht.2.le fun _ _ => sq_nonneg _)

/-- A direct version for continuously differentiable functions. -/
theorem trace_bound_of_contDiff (hf : ContDiff ℝ 1 f) (ht : t ∈ Ioo 0 (π / 2)) :
    -(f t ^ 2) / (sin t * cos t) ≤ ∫ x in (0 : ℝ)..π / 2, deriv f x ^ 2 - f x ^ 2 :=
  trace_bound hf.contDiffOn.absolutelyContinuousOnInterval
    (((hf.continuous_deriv le_rfl).pow 2).intervalIntegrable _ _) ht

/-- A sufficient condition for a nonnegative quadratic form. Only the two
weighted integrands need be integrable. The potential itself may be singular
at the endpoints. -/
theorem energy_nonneg_of_weight {V : ℝ → ℝ}
    (hf : AbsolutelyContinuousOnInterval f 0 (π / 2))
    (hD : IntervalIntegrable (fun x => deriv f x ^ 2) volume 0 (π / 2))
    (hV : ∀ x ∈ Ioo 0 (π / 2), 0 ≤ V x)
    (hw : IntervalIntegrable (fun x => V x * (sin x * cos x)) volume 0 (π / 2))
    (hp : IntervalIntegrable (fun x => V x * f x ^ 2) volume 0 (π / 2))
    (hm : 1 ≤ ∫ x in (0 : ℝ)..π / 2, V x * (sin x * cos x)) :
    0 ≤ ∫ x in (0 : ℝ)..π / 2, deriv f x ^ 2 - f x ^ 2 + V x * f x ^ 2 := by
  let E := ∫ x in (0 : ℝ)..π / 2, deriv f x ^ 2 - f x ^ 2
  rw [intervalIntegral.integral_add (energy_integrable hf hD) hp]
  change 0 ≤ E + _
  rcases le_total 0 E with he | he
  · refine add_nonneg he ?_
    calc
      0 = ∫ _ in (0 : ℝ)..π / 2, (0 : ℝ) := by simp
      _ ≤ _ := intervalIntegral.integral_mono_on_of_le_Ioo pi_div_two_pos.le
        intervalIntegrable_const hp (fun x hx => mul_nonneg (hV x hx) (sq_nonneg _))
  rw [← neg_le_iff_add_nonneg']
  calc
    -E ≤ -E * (∫ x in (0 : ℝ)..π / 2, V x * (sin x * cos x)) :=
      le_mul_of_one_le_right (neg_nonneg.mpr he) hm
    _ ≤ _ := by
      rw [← intervalIntegral.integral_const_mul]
      apply intervalIntegral.integral_mono_on_of_le_Ioo pi_div_two_pos.le (hw.const_mul _) hp
      intro x hx
      have hd := mul_pos (sin_pos_of_mem_Ioo ⟨hx.1, hx.2.trans (half_lt_self pi_pos)⟩)
        (cos_pos_of_mem_Ioo ⟨(neg_lt_zero.mpr pi_div_two_pos).trans hx.1, hx.2⟩)
      have hb : -(f x ^ 2) ≤ E * (sin x * cos x) := (div_le_iff₀ hd).mp (trace_bound hf hD hx)
      linarith only [mul_le_mul_of_nonneg_left hb (hV x hx)]

end InverseScattering.QuarterCell
