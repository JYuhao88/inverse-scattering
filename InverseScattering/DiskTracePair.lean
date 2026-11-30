module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Real phase independence of two disk trace coefficients -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- A disk trace coefficient after removing the common real factor. -/
@[expose] def diskModeTrace (J Y : ℝ) : ℂ := -Complex.I / ⟨J, Y⟩

theorem diskModeTrace_re (J Y : ℝ) : (diskModeTrace J Y).re = -Y / (J ^ 2 + Y ^ 2) := by
  simp [diskModeTrace, Complex.div_re, Complex.normSq_apply, pow_two]

theorem diskModeTrace_im (J Y : ℝ) : (diskModeTrace J Y).im = -J / (J ^ 2 + Y ^ 2) := by
  simp [diskModeTrace, Complex.div_im, Complex.normSq_apply, pow_two]

/-- Take the two angular samples as real rows acting on quadrature weights. -/
@[expose] def diskTraceRows (z w : ℂ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![z.re, z.im; w.re, w.im]

private theorem diskTraceRows_det (z w : ℂ) :
    (diskTraceRows z w).det = z.re * w.im - z.im * w.re := by
  rw [Matrix.det_fin_two]
  rfl

/-- The real trace determinant is the Bessel cross product divided by the
two squared Hankel moduli. -/
theorem diskTraceRows_det_eq_bessel_cross (J Y J₂ Y₂ : ℝ) :
    (diskTraceRows (diskModeTrace J Y) (diskModeTrace J₂ Y₂)).det =
      (J₂ * Y - J * Y₂) / ((J ^ 2 + Y ^ 2) * (J₂ ^ 2 + Y₂ ^ 2)) := by
  rw [diskTraceRows_det, diskModeTrace_re, diskModeTrace_re,
    diskModeTrace_im, diskModeTrace_im, div_mul_div_comm, div_mul_div_comm, ← sub_div]
  ring

/-- Use the adjacent-order Wronskian and both Bessel recurrences at one
positive argument to obtain the two-step cross product. -/
theorem bessel_two_step_cross_of_recurrence (n : ℕ)
    {x J Y J₁ Y₁ J₂ Y₂ : ℝ} (hx : 0 < x)
    (hJ : J₂ = 2 * ((n : ℝ) + 1) / x * J₁ - J)
    (hY : Y₂ = 2 * ((n : ℝ) + 1) / x * Y₁ - Y)
    (hWr : J₁ * Y - J * Y₁ = 2 / (Real.pi * x)) :
    J₂ * Y - J * Y₂ = 4 * ((n : ℝ) + 1) / (Real.pi * x ^ 2) := by
  calc
    J₂ * Y - J * Y₂ = (2 * ((n : ℝ) + 1) / x) * (J₁ * Y - J * Y₁) := by
      rw [hJ, hY]
      ring
    _ = 4 * ((n : ℝ) + 1) / (Real.pi * x ^ 2) := by
      rw [hWr]
      field_simp [hx.ne', Real.pi_ne_zero]
      ring

private theorem sq_sum_pos_of_cross_pos {a b c d : ℝ} (h : 0 < c * b - a * d) :
    0 < a ^ 2 + b ^ 2 := by
  by_cases ha : a = 0
  · have hb : b ≠ 0 := by
      intro hb
      simp [ha, hb] at h
    exact (sq_pos_of_ne_zero hb).trans_le (le_add_of_nonneg_left (sq_nonneg _))
  · exact (sq_pos_of_ne_zero ha).trans_le (le_add_of_nonneg_right (sq_nonneg _))

/-- The two-step Bessel identities give a strictly positive normalized
determinant for the actual real trace rows. -/
theorem diskTraceRows_det_pos_of_recurrence (n : ℕ)
    {x J Y J₁ Y₁ J₂ Y₂ : ℝ} (hx : 0 < x)
    (hJ : J₂ = 2 * ((n : ℝ) + 1) / x * J₁ - J)
    (hY : Y₂ = 2 * ((n : ℝ) + 1) / x * Y₁ - Y)
    (hWr : J₁ * Y - J * Y₁ = 2 / (Real.pi * x)) :
    0 < (diskTraceRows (diskModeTrace J Y) (diskModeTrace J₂ Y₂)).det := by
  have hcross : 0 < J₂ * Y - J * Y₂ := by
    rw [bessel_two_step_cross_of_recurrence n hx hJ hY hWr]
    positivity
  have hreverse : 0 < Y * J₂ - Y₂ * J := by simpa only [mul_comm] using hcross
  rw [diskTraceRows_det_eq_bessel_cross]
  exact div_pos hcross (mul_pos (sq_sum_pos_of_cross_pos hcross)
    (by simpa only [add_comm] using sq_sum_pos_of_cross_pos hreverse))

/-- A nonzero real trace determinant excludes a common real phase line. -/
theorem diskTrace_not_real_proportional_of_det_ne_zero {z w : ℂ}
    (hdet : (diskTraceRows z w).det ≠ 0) : ¬ ∃ c : ℝ, w = c • z := by
  rintro ⟨c, rfl⟩
  apply hdet
  rw [diskTraceRows_det, Complex.smul_re, Complex.smul_im, smul_eq_mul, smul_eq_mul]
  ring

/-- Every nonzero real quadrature vector is detected by at least one of
two complex probes with a nonzero real trace determinant. -/
theorem diskTrace_pair_detects_quadrature {z w : ℂ}
    (hdet : (diskTraceRows z w).det ≠ 0) {a b : ℝ} (hab : a ≠ 0 ∨ b ≠ 0) :
    a * z.re + b * z.im ≠ 0 ∨ a * w.re + b * w.im ≠ 0 := by
  by_contra! h
  have h₁ : (diskTraceRows z w).det * a = 0 := calc
    _ = w.im * (a * z.re + b * z.im) - z.im * (a * w.re + b * w.im) := by
      rw [diskTraceRows_det]
      ring
    _ = 0 := by rw [h.1, h.2, mul_zero, mul_zero, sub_self]
  have h₂ : (diskTraceRows z w).det * b = 0 := calc
    _ = z.re * (a * w.re + b * w.im) - w.re * (a * z.re + b * z.im) := by
      rw [diskTraceRows_det]
      ring
    _ = 0 := by rw [h.1, h.2, mul_zero, mul_zero, sub_self]
  exact hab.elim (fun ha => ha ((mul_eq_zero.mp h₁).resolve_left hdet))
    (fun hb => hb ((mul_eq_zero.mp h₂).resolve_left hdet))

/-- A quadrature is detected by at least one of the two disk modes
whenever the normalized Bessel recurrences and adjacent Wronskian hold. -/
theorem diskTrace_pair_detects_of_recurrence (n : ℕ)
    {x J Y J₁ Y₁ J₂ Y₂ a b : ℝ} (hx : 0 < x)
    (hJ : J₂ = 2 * ((n : ℝ) + 1) / x * J₁ - J)
    (hY : Y₂ = 2 * ((n : ℝ) + 1) / x * Y₁ - Y)
    (hWr : J₁ * Y - J * Y₁ = 2 / (Real.pi * x))
    (hab : a ≠ 0 ∨ b ≠ 0) :
    a * (diskModeTrace J Y).re + b * (diskModeTrace J Y).im ≠ 0 ∨
      a * (diskModeTrace J₂ Y₂).re + b * (diskModeTrace J₂ Y₂).im ≠ 0 :=
  diskTrace_pair_detects_quadrature
    (diskTraceRows_det_pos_of_recurrence n hx hJ hY hWr).ne' hab

/-- A quantitative version of two-probe detection from the two-by-two
adjugate. -/
theorem diskTrace_pair_adjugate_bound (z w : ℂ) (a b : ℝ) :
    |(diskTraceRows z w).det| * (|a| + |b|) ≤
      ((|w.im| + |z.im|) + (|z.re| + |w.re|)) *
        max |a * z.re + b * z.im| |a * w.re + b * w.im| := by
  let p := a * z.re + b * z.im
  let q := a * w.re + b * w.im
  let M := max |p| |q|
  have hp : |p| ≤ M := le_max_left _ _
  have hq : |q| ≤ M := le_max_right _ _
  have ha : |(diskTraceRows z w).det| * |a| ≤ (|w.im| + |z.im|) * M := by
    rw [← abs_mul, add_mul]
    calc
      |(diskTraceRows z w).det * a| = |w.im * p - z.im * q| := by
        congr 1
        rw [diskTraceRows_det]
        dsimp [p, q]
        ring
      _ ≤ |w.im * p| + |z.im * q| := abs_sub _ _
      _ ≤ _ := by
        rw [abs_mul, abs_mul]
        exact add_le_add (mul_le_mul_of_nonneg_left hp (abs_nonneg _))
          (mul_le_mul_of_nonneg_left hq (abs_nonneg _))
  have hb : |(diskTraceRows z w).det| * |b| ≤ (|z.re| + |w.re|) * M := by
    rw [← abs_mul, add_mul]
    calc
      |(diskTraceRows z w).det * b| = |z.re * q - w.re * p| := by
        congr 1
        rw [diskTraceRows_det]
        dsimp [p, q]
        ring
      _ ≤ |z.re * q| + |w.re * p| := abs_sub _ _
      _ ≤ _ := by
        rw [abs_mul, abs_mul]
        exact add_le_add (mul_le_mul_of_nonneg_left hq (abs_nonneg _))
          (mul_le_mul_of_nonneg_left hp (abs_nonneg _))
  rw [mul_add, add_mul]
  exact add_le_add ha hb

end InverseScattering
