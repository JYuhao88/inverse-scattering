module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A finite spectral window for two real phase columns -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- Every real row has a unit real phase that annihilates it, including the zero row. -/
theorem exists_unit_phase_orthogonal_to_row (a b : ℝ) :
    ∃ x y : ℝ, x ^ 2 + y ^ 2 = 1 ∧ a * x + b * y = 0 := by
  by_cases h : a ^ 2 + b ^ 2 = 0
  · have ha : a = 0 := by nlinarith [sq_nonneg b]
    exact ⟨1, 0, by simp [ha]⟩
  let r := Real.sqrt (a ^ 2 + b ^ 2)
  have hr : r ≠ 0 := (Real.sqrt_pos.2 (lt_of_le_of_ne (by positivity) (Ne.symm h))).ne'
  have hr₂ : r ^ 2 = a ^ 2 + b ^ 2 := Real.sq_sqrt (by positivity)
  refine ⟨(-b) / r, a / r, ?_, ?_⟩
  · rw [div_pow, div_pow, ← add_div, neg_sq, hr₂, add_comm (b ^ 2), div_self h]
  · field_simp [hr]
    ring

/-- A single exceptional coordinate does not affect the weighted lower bound
for a vector that vanishes there. -/
theorem spectralWeight_sq_sum_ge_off_one {ι : Type*} [Fintype ι]
    (e : ι) (v w : ι → ℝ) {g : ℝ} (hg : 0 ≤ g)
    (hv : v e = 0) (hgap : ∀ i, i ≠ e → g ≤ |w i|) :
    g ^ 2 * (∑ i, (v i) ^ 2) ≤ ∑ i, (w i) ^ 2 * (v i) ^ 2 := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  by_cases hi : i = e
  · simp [hi, hv]
  have hs : g ^ 2 ≤ |w i| ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr (hgap i hi)) (add_nonneg (abs_nonneg (w i)) hg)]
  rw [sq_abs] at hs
  exact mul_le_mul_of_nonneg_right hs (sq_nonneg (v i))

/-- A uniform two-phase lower frame bound cannot fit into a one-coordinate
spectral window with a residual smaller than the off-window gap. -/
theorem twoPhaseSpectralWindow_gap_le {ι : Type*} [Fintype ι]
    (a b eig : ι → ℝ) (e : ι) {E L η g : ℝ} (hg : 0 ≤ g)
    (hframe : ∀ x y : ℝ, L * (x ^ 2 + y ^ 2) ≤ ∑ i, (a i * x + b i * y) ^ 2)
    (hres : ∀ x y : ℝ,
      (∑ i, (eig i - E) ^ 2 * (a i * x + b i * y) ^ 2) ≤ η ^ 2 * (x ^ 2 + y ^ 2))
    (hgap : ∀ i, i ≠ e → g ≤ |eig i - E|) :
    g ^ 2 * L ≤ η ^ 2 := by
  obtain ⟨x, y, hunit, hzero⟩ := exists_unit_phase_orthogonal_to_row (a e) (b e)
  have hframe' := hframe x y
  have hres' := hres x y
  rw [hunit, mul_one] at hframe' hres'
  have hw := spectralWeight_sq_sum_ge_off_one e (fun i ↦ a i * x + b i * y)
    (fun i ↦ eig i - E) hg hzero hgap
  exact (mul_le_mul_of_nonneg_left hframe' (sq_nonneg g)).trans (hw.trans hres')

end InverseScattering
