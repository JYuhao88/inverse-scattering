module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A signed trace and growth through the wrong sign region

The radial integral estimate uses the initial trace at the outer sphere.
The last two lemmas combine the cost of the chamber and the cost of
transporting the positive part across a narrow region.
-/

public section
set_option autoImplicit false

namespace InverseScattering.SignChannel

theorem radialCost (p s g r E : ℝ) (hp : 0 ≤ p) (hs : 0 ≤ s)
    (h : p * s ≤ g + r) (hcs : r ^ 2 ≤ s * E) (he : 0 ≤ E) :
    p ^ 2 * s ≤ 2 * p * g + E := by
  rcases hs.eq_or_lt with h0 | h0
  · subst s
    have hr : r = 0 := by nlinarith
    have hg : 0 ≤ g := by linarith
    nlinarith [mul_nonneg hp hg]
  have ht := mul_le_mul_of_nonneg_left h hp
  have hy : 2 * p * r ≤ p ^ 2 * s + E := by
    apply le_of_mul_le_mul_left _ h0
    nlinarith only [sq_nonneg (p * s - r), hcs]
  nlinarith only [ht, hy]

theorem signedPair (P M r e : ℝ) (h : |P - M| ≤ e) :
    r * P - M ≤ -(1 - r) * P + e := by
  linarith only [(abs_le.mp h).2]

theorem scaleChoice (u δ H : ℝ) (hu : 0 < u) (hd : 0 < δ) (hs : δ ≤ 1)
    (h : δ ^ 5 ≤ H ^ 2 * (u * δ ^ 3 + u * δ ^ 4)) :
    δ ^ 2 ≤ 2 * u * H ^ 2 := by
  have h0 : 0 < δ ^ 3 := pow_pos hd 3
  have ht := mul_le_mul_of_nonneg_left hs
    (mul_nonneg (mul_nonneg (sq_nonneg H) hu.le) h0.le)
  apply le_of_mul_le_mul_left _ h0
  nlinarith only [h, ht]

/-- u is the width parameter, including a logarithmic loss.
Absorb all fixed factors into D and H before using the lemma. -/
theorem twoCosts (u δ D H : ℝ)
    (hch : 1 ≤ D ^ 2 * (u * δ ^ 3)) (hsg : δ ^ 2 ≤ u * H ^ 2) :
    1 ≤ D ^ 4 * u ^ 5 * H ^ 6 := by
  have h1 := pow_le_pow_left₀ (show (0 : ℝ) ≤ 1 by norm_num) hch 2
  have h2 := pow_le_pow_left₀ (sq_nonneg δ) hsg 3
  have h3 := mul_le_mul_of_nonneg_left h2
    (mul_nonneg (show 0 ≤ D ^ 4 by rw [show 4 = 2 * 2 from rfl, pow_mul]; exact sq_nonneg _) (sq_nonneg u))
  nlinarith only [h1, h3]
end InverseScattering.SignChannel
