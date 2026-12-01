module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Two real quadratures in a core of negative index one -/

public section

namespace InverseScattering

/-- The projection onto a single negative core eigenfunction can be cancelled
by a nonzero real combination of the measured quadratures. -/
theorem exists_nonzero_quadrature_cancel (p q : ℝ) :
    ∃ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) ∧ p * x + q * y = 0 := by
  by_cases hp : p = 0
  · exact ⟨1, 0, Or.inl one_ne_zero, by simp [hp]⟩
  · exact ⟨q, -p, Or.inr (neg_ne_zero.mpr hp), by ring⟩

/-- Two row bounds computed with absolute off-diagonal entry give a
quadratic bound on arbitrary real combinations of the two quadratures. -/
theorem coreQuadrature_le_rowBound {a b c bound : ℝ}
    (ha : a + |b| ≤ bound) (hc : c + |b| ≤ bound) (x y : ℝ) :
    a * x ^ 2 + 2 * b * x * y + c * y ^ 2 ≤ bound * (x ^ 2 + y ^ 2) := by
  have hcross : 2 * b * x * y ≤ |b| * (x ^ 2 + y ^ 2) := by
    have h₁ := le_abs_self (2 * b * x * y)
    rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)] at h₁
    have h₂ : 2 * |x| * |y| ≤ x ^ 2 + y ^ 2 := by
      nlinarith only [sq_nonneg (|x| - |y|), sq_abs x, sq_abs y]
    nlinarith only [h₁, mul_le_mul_of_nonneg_left h₂ (abs_nonneg b)]
  nlinarith only [hcross, mul_le_mul_of_nonneg_right ha (sq_nonneg x),
    mul_le_mul_of_nonneg_right hc (sq_nonneg y)]

/-- The four signed scalar bounds certified over the incidence sphere
control the physical matrix under the negative-semidefinite tail bound. -/
theorem coreQuadrature_le_of_four_bounds {a b c bound : ℝ}
    (hpp : a + b ≤ bound) (hpm : a - b ≤ bound)
    (hmp : c + b ≤ bound) (hmm : c - b ≤ bound) (x y : ℝ) :
    a * x ^ 2 + 2 * b * x * y + c * y ^ 2 ≤ bound * (x ^ 2 + y ^ 2) := by
  apply coreQuadrature_le_rowBound
  · rcases le_total 0 b with hb | hb
    · simpa only [abs_of_nonneg hb] using hpp
    · simpa only [abs_of_nonpos hb, sub_eq_add_neg] using hpm
  · rcases le_total 0 b with hb | hb
    · simpa only [abs_of_nonneg hb] using hmp
    · simpa only [abs_of_nonpos hb, sub_eq_add_neg] using hmm

/-- A conservative rational version of the Arb matrix upper bound. The
diagonal bounds and bound on the mixed entry are caller-supplied. -/
theorem coreQuadrature_le_neg353 {a b c : ℝ}
    (ha : a ≤ -379) (hb : |b| ≤ 19 / 2) (hc : c ≤ -(725 / 2)) (x y : ℝ) :
    a * x ^ 2 + 2 * b * x * y + c * y ^ 2 ≤ -353 * (x ^ 2 + y ^ 2) := by
  apply coreQuadrature_le_rowBound <;> linarith

/-- If the physical form is bounded above by the certified partial matrix,
it cannot be nonnegative on the kernel of one scalar ground-state moment. -/
theorem noCoreQuadratureRealization {a b c p q : ℝ} {Q : ℝ → ℝ → ℝ}
    (ha : a ≤ -379) (hb : |b| ≤ 19 / 2) (hc : c ≤ -(725 / 2))
    (hupper : ∀ x y, Q x y ≤ a * x ^ 2 + 2 * b * x * y + c * y ^ 2) :
    ¬ (∀ x y, p * x + q * y = 0 → 0 ≤ Q x y) := by
  intro hreal
  obtain ⟨x, y, hne, hzero⟩ := exists_nonzero_quadrature_cancel p q
  have hn := hreal x y hzero
  have hu := (hupper x y).trans (coreQuadrature_le_neg353 ha hb hc x y)
  rcases hne with hx | hy
  · nlinarith only [hn, hu, sq_pos_of_ne_zero hx, sq_nonneg y]
  · nlinarith only [hn, hu, sq_pos_of_ne_zero hy, sq_nonneg x]

end InverseScattering
