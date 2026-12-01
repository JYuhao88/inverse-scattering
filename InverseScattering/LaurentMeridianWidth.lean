module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Explicit estimates for the Laurent meridian test -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The smaller real endpoint stays above the unperturbed focal height. -/
theorem laurent_meridian_lower_height {s : ℝ} (hs : 1 ≤ s) :
    2 * Real.sqrt 2 ≤ 2 / s + s + (1 / 100) / s ^ 3 := by
  have hpos : 0 < s := lt_of_lt_of_le zero_lt_one hs
  have hsqrt : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hamgm : 2 * Real.sqrt 2 * s ≤ (2 + s ^ 2) := by
    nlinarith only [sq_nonneg (s - Real.sqrt 2), hsqrt]
  have h : 2 * Real.sqrt 2 ≤ (2 + s ^ 2) / s := (le_div_iff₀ hpos).2 hamgm
  calc
    2 * Real.sqrt 2 ≤ (2 + s ^ 2) / s := h
    _ = 2 / s + s := by field_simp
    _ ≤ _ := le_add_of_nonneg_right (by positivity)

/-- The larger real endpoint starts at the axial tip and stays above it. -/
theorem laurent_meridian_upper_height {s : ℝ} (hs : 1 ≤ s) :
    (301 / 100 : ℝ) ≤ 2 * s + 1 / s + (1 / 100) * s ^ 3 := by
  have hpos : 0 < s := lt_of_lt_of_le zero_lt_one hs
  have hquad : (3 : ℝ) * s ≤ 2 * s ^ 2 + 1 := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr hs) (show 0 ≤ 2 * s - 1 by linarith)]
  have h : (3 : ℝ) ≤ (2 * s ^ 2 + 1) / s := (le_div_iff₀ hpos).2 hquad
  have hs3 : 1 ≤ s ^ 3 := one_le_pow₀ hs
  calc
    (301 / 100 : ℝ) ≤ (2 * s ^ 2 + 1) / s + (1 / 100) * s ^ 3 := by
      linarith only [h, mul_le_mul_of_nonneg_left hs3 (by norm_num : (0 : ℝ) ≤ 1 / 100)]
    _ = _ := by field_simp

/-- A copy at scale \(0.90\) stays strictly below the focal height. -/
theorem laurent_meridian_ninety_percent_height :
    (9 / 10 : ℝ) * (301 / 100) < 2 * Real.sqrt 2 := by
  have h : (7 / 5 : ℝ) ≤ Real.sqrt 2 := (Real.le_sqrt (by norm_num) (by norm_num)).2 (by norm_num)
  linarith

/-- The complex Laurent endpoint equation used at the separator circle. -/
theorem laurent_meridian_separator_rectangle {w : ℂ} (hw : ‖w‖ = Real.sqrt 2) :
    |((2 : ℂ) / w + w + ((1 : ℂ) / 100) / w ^ 3).re| ≤ (57 / 20 : ℝ) ∧
    |((2 : ℂ) / w + w + ((1 : ℂ) / 100) / w ^ 3).im| ≤ (1 / 100 : ℝ) := by
  have hlower : (1 : ℝ) ≤ ‖w‖ := by
    rw [hw]
    exact (Real.le_sqrt (by norm_num) (by norm_num)).2 (by norm_num)
  have hw0 : w ≠ 0 := by
    intro h
    norm_num [h] at hlower
  have hconj : (2 : ℂ) / w = starRingEnd ℂ w := by
    apply (div_eq_iff hw0).2
    rw [mul_comm, Complex.mul_conj', hw]
    have hs : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    exact_mod_cast hs.symm
  let e : ℂ := ((1 : ℂ) / 100) / w ^ 3
  have hpow : (1 : ℝ) ≤ ‖w‖ ^ 3 := one_le_pow₀ hlower
  have hnorm : ‖e‖ ≤ (1 / 100 : ℝ) := by
    rw [show e = ((1 : ℂ) / 100) / w ^ 3 by rfl, norm_div, norm_pow, norm_div]
    norm_num
    apply (div_le_iff₀ (by positivity)).2
    simpa only [mul_one] using
      (mul_le_mul_of_nonneg_left hpow (by norm_num : (0 : ℝ) ≤ 1 / 100))
  have hsqrt : Real.sqrt 2 ≤ (283 / 200 : ℝ) := (Real.sqrt_le_iff).2 (by norm_num)
  rw [hconj]
  change |(starRingEnd ℂ w + w + e).re| ≤ _ ∧ |(starRingEnd ℂ w + w + e).im| ≤ _
  simp only [Complex.add_re, Complex.add_im, Complex.conj_re, Complex.conj_im, neg_add_cancel,
    zero_add]
  constructor
  · calc
      |w.re + w.re + e.re| ≤ |w.re + w.re| + |e.re| := abs_add_le _ _
      _ ≤ 2 * ‖w‖ + (1 / 100 : ℝ) := by
        have h := (abs_add_le w.re w.re).trans
          (add_le_add (Complex.abs_re_le_norm w) (Complex.abs_re_le_norm w))
        have he := (Complex.abs_re_le_norm e).trans hnorm
        linarith only [h, he]
      _ ≤ _ := by rw [hw]; linarith only [hsqrt]
  · exact (Complex.abs_im_le_norm e).trans hnorm

/-- Rescaling the separator rectangle by \(50/49\) leaves a \(1/50\)-disk
margin inside the comparison ellipse. Component bounds suffice for the disk. -/
theorem laurent_meridian_separator_ellipse {x y a b : ℝ}
    (hx : |x| ≤ 57 / 20) (hy : |y| ≤ 1 / 100)
    (ha : |a| ≤ 1 / 50) (hb : |b| ≤ 1 / 50) :
    ((50 / 49 * x + a) / 3) ^ 2 + (50 / 49 * y + b) ^ 2 < 1 := by
  have hx' : |(50 / 49 * x + a) / 3| ≤ (293 / 300 : ℝ) := by
    rw [abs_div, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 3)]
    have h := abs_add_le ((50 / 49 : ℝ) * x) a
    rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 50 / 49)] at h
    linarith only [h, hx, ha]
  have hy' : |50 / 49 * y + b| ≤ (31 / 1000 : ℝ) := by
    have h := abs_add_le ((50 / 49 : ℝ) * y) b
    rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 50 / 49)] at h
    linarith only [h, hy, hb]
  have hxSq := (sq_le_sq₀ (abs_nonneg _) (by norm_num : (0 : ℝ) ≤ 293 / 300)).2 hx'
  have hySq := (sq_le_sq₀ (abs_nonneg _) (by norm_num : (0 : ℝ) ≤ 31 / 1000)).2 hy'
  rw [sq_abs] at hxSq hySq
  nlinarith only [hxSq, hySq]

/-- Algebraic identities giving the cubic/linear endpoint orders and the
leading cubic height on the Laurent curve. -/
theorem laurent_meridian_endpoint_identities (A B C w : ℂ) (hw : w ≠ 0) :
    (A * w + B / w + C * w ^ 3) / w ^ 3 = C + A / w ^ 2 + B / w ^ 4 ∧
    (A / w + B * w + C / w ^ 3) / w = B + A / w ^ 2 + C / w ^ 4 ∧
    ((A * w + B / w + C * w ^ 3 + (A / w + B * w + C / w ^ 3)) / 2) / w ^ 3 =
      C / 2 + (A + B) / (2 * w ^ 2) + (A + B) / (2 * w ^ 4) + C / (2 * w ^ 6) := by
  exact ⟨by field_simp; ring, by field_simp; ring, by field_simp; ring⟩

end InverseScattering
