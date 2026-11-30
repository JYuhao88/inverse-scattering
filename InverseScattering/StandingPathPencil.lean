module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A two-channel Hermitian path-work test -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The Hermitian deficit for the two complex incident coefficients. -/
@[expose] def standingPathPencil (X Y : ℝ) (C a b : ℂ) : ℝ :=
  X * Complex.normSq a + 2 * (star a * C * b).re + Y * Complex.normSq b

/-- Completion of the square without dividing by the second diagonal coefficient. -/
theorem standingPathPencil_mul_diag (X Y : ℝ) (C a b : ℂ) :
    Y * standingPathPencil X Y C a b =
      (X * Y - Complex.normSq C) * Complex.normSq a +
        Complex.normSq ((Y : ℂ) * b + star C * a) := by
  simp only [standingPathPencil, Complex.normSq_apply, Complex.add_re, Complex.add_im,
    Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.star_def, Complex.conj_re, Complex.conj_im]
  ring

/-- At positive second diagonal, the Schur-complement bound is attained. -/
theorem standingPathPencil_at_minimizer
    (X Y : ℝ) (C a : ℂ) (hY : 0 < Y) :
    standingPathPencil X Y C a (-(star C * a) / (Y : ℂ)) =
      (X * Y - Complex.normSq C) * Complex.normSq a / Y := by
  have hy : (Y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hY)
  apply (eq_div_iff (ne_of_gt hY)).2
  rw [mul_comm _ Y, standingPathPencil_mul_diag]
  rw [mul_comm (Y : ℂ), div_mul_cancel₀ _ hy,
    neg_add_cancel, map_zero, add_zero]

/-- Positivity for all nonzero first-channel coefficients, with nonnegativity on the
second channel alone, is exactly the strict Schur test and its degenerate alternative. -/
theorem standingPathPencil_pos_iff (X Y : ℝ) (C : ℂ) :
    ((∀ a b : ℂ, a ≠ 0 → 0 < standingPathPencil X Y C a b) ∧
      (∀ b : ℂ, 0 ≤ standingPathPencil X Y C 0 b)) ↔
    0 ≤ Y ∧ ((0 < Y ∧ Complex.normSq C < X * Y) ∨
      (Y = 0 ∧ C = 0 ∧ 0 < X)) := by
  constructor
  · rintro ⟨hpos, hnonneg⟩
    have hY : 0 ≤ Y := by simpa [standingPathPencil] using hnonneg 1
    have hX : 0 < X := by simpa [standingPathPencil] using hpos 1 0 one_ne_zero
    refine ⟨hY, ?_⟩
    rcases hY.lt_or_eq with hy | hy
    · refine Or.inl ⟨hy, ?_⟩
      have h := hpos 1 (-(star C * 1) / (Y : ℂ)) one_ne_zero
      rw [standingPathPencil_at_minimizer _ _ _ _ hy, map_one, mul_one] at h
      exact sub_pos.mp ((div_pos_iff_of_pos_right hy).mp h)
    · have hy0 : Y = 0 := hy.symm
      refine Or.inr ⟨hy0, ?_, hX⟩
      by_contra hC
      have hc : 0 < Complex.normSq C := Complex.normSq_pos.mpr hC
      have ha : (Complex.normSq C : ℂ) ≠ 0 :=
        Complex.ofReal_ne_zero.mpr (ne_of_gt hc)
      have hv :
          standingPathPencil X 0 C (Complex.normSq C : ℂ) (-(X : ℂ) * star C) =
            -(X * Complex.normSq C ^ 2) := by
        simp only [standingPathPencil, Complex.normSq_apply, Complex.neg_re, Complex.neg_im,
          Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
          Complex.star_def, Complex.conj_re, Complex.conj_im]
        ring
      have h := hpos (Complex.normSq C : ℂ) (-(X : ℂ) * star C) ha
      rw [hy0, hv] at h
      have hh : 0 < X * Complex.normSq C ^ 2 := by positivity
      exact (not_lt_of_ge (neg_nonpos.mpr hh.le)) h
  · rintro ⟨hY, hcase⟩
    refine ⟨?_, ?_⟩
    · intro a b ha
      rcases hcase with ⟨hy, hdet⟩ | ⟨rfl, rfl, hX⟩
      · have hmain : 0 < (X * Y - Complex.normSq C) * Complex.normSq a :=
          mul_pos (sub_pos.mpr hdet) (Complex.normSq_pos.mpr ha)
        have hprod : 0 < Y * standingPathPencil X Y C a b := by
          rw [standingPathPencil_mul_diag]
          exact add_pos_of_pos_of_nonneg hmain (Complex.normSq_nonneg _)
        exact (mul_pos_iff_of_pos_left hy).mp hprod
      · simpa [standingPathPencil] using mul_pos hX (Complex.normSq_pos.mpr ha)
    · intro b
      simpa [standingPathPencil] using mul_nonneg hY (Complex.normSq_nonneg b)

end InverseScattering
