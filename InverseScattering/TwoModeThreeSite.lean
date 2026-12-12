module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Ring

/-! # A strict three-site intensity difference in two complex modes

The equal outer intensities and the symmetric offsets are hypotheses on
three rows of an evaluation map. This does not assume they can be realized
by a particular scattering geometry.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Symmetric shifts eliminate the mixed term, including for complex offsets. -/
theorem twoMode_threeSite_identity
    {pPlus pMinus p₀ : ℂ} {R r : ℝ} (hPlus : ‖pPlus‖ ^ 2 = R) (hMinus : ‖pMinus‖ ^ 2 = R)
    (h₀ : ‖p₀‖ ^ 2 = r) (s ε a b : ℂ) :
    ‖pPlus * (a + (s + ε) * b)‖ ^ 2 + ‖pMinus * (a + (s - ε) * b)‖ ^ 2 -
      2 * ‖p₀ * (a + s * b)‖ ^ 2 =
    2 * (R - r) * ‖a + s * b‖ ^ 2 + 2 * R * ‖ε * b‖ ^ 2 := by
  rw [norm_mul pPlus, norm_mul pMinus, norm_mul p₀, mul_pow, mul_pow, mul_pow, hPlus, hMinus, h₀,
    show a + (s + ε) * b = (a + s * b) + ε * b by ring,
    show a + (s - ε) * b = (a + s * b) - ε * b by ring,
    ← mul_add, parallelogram_law_with_norm ℂ (a + s * b) (ε * b)]
  ring

/-- Strict positivity for every nonzero coefficient pair. The central row
may even vanish, since r is automatically nonnegative. -/
theorem twoMode_threeSite_pos
    {pPlus pMinus p₀ : ℂ} {R r : ℝ} (hPlus : ‖pPlus‖ ^ 2 = R) (hMinus : ‖pMinus‖ ^ 2 = R)
    (h₀ : ‖p₀‖ ^ 2 = r) (hGap : r < R) (s : ℂ)
    {ε a b : ℂ} (hε : ε ≠ 0) (hab : a ≠ 0 ∨ b ≠ 0) :
    0 < ‖pPlus * (a + (s + ε) * b)‖ ^ 2 + ‖pMinus * (a + (s - ε) * b)‖ ^ 2 -
      2 * ‖p₀ * (a + s * b)‖ ^ 2 := by
  rw [twoMode_threeSite_identity hPlus hMinus h₀]
  have hR : 0 < R := lt_of_le_of_lt (h₀ ▸ sq_nonneg ‖p₀‖) hGap
  have hP := mul_pos zero_lt_two (sub_pos.mpr hGap)
  have hQ := mul_pos zero_lt_two hR
  by_cases hb : b = 0
  · have ha := hab.resolve_right (not_not.mpr hb)
    rw [hb, mul_zero, add_zero]
    exact add_pos_of_pos_of_nonneg
      (mul_pos hP (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr ha)))
      (mul_nonneg hQ.le (sq_nonneg _))
  · exact add_pos_of_nonneg_of_pos (mul_nonneg hP.le (sq_nonneg _))
      (mul_pos hQ (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr (mul_ne_zero hε hb))))

/-- For any two evaluation rows, a nonzero vector in the first row's
kernel prevents strict positivity of their intensity difference. -/
theorem twoMode_twoSite_not_strict (A B C D : ℂ) :
    ¬ ∀ a b : ℂ, (a ≠ 0 ∨ b ≠ 0) →
      0 < ‖A * a + B * b‖ ^ 2 - ‖C * a + D * b‖ ^ 2 := by
  intro h
  obtain ⟨a, b, hab, hKer⟩ :
      ∃ a b : ℂ, (a ≠ 0 ∨ b ≠ 0) ∧ A * a + B * b = 0 := by
    by_cases hA : A = 0
    · exact ⟨1, 0, Or.inl one_ne_zero, by simp [hA]⟩
    · exact ⟨B, -A, Or.inr (neg_ne_zero.mpr hA), by ring⟩
  have hPos := h a b hab
  rw [hKer, norm_zero, zero_pow (by decide : 2 ≠ 0), zero_sub] at hPos
  exact (neg_nonpos.mpr (sq_nonneg _)).not_gt hPos

end InverseScattering
