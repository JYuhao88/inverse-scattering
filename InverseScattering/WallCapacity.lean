module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Capacity of a carrier of signed wall flux

These implications isolate the scalar parts of the potential comparison,
the variable step choice, and the energy cost of a deep carrier. The
potential estimates, comparison on a perforated ball, and trace theorem
are separate analytic inputs.
-/

public section
set_option autoImplicit false

namespace InverseScattering.WallCapacity

/-- The part of the equilibrium potential close to a wall point dominates
the free kernel after multiplication by six. -/
theorem nearPart (far near dist K : ℝ) (ht : near + far = 1)
    (hf : far ≤ 2 / 100) (hn : near ≤ 3 * dist * K) :
    1 ≤ 6 * dist * K := by
  linarith

/-- Scale the comparison at the free point by its distance to the source. -/
theorem freeMargin (px py w offset : ℝ)
    (hx : px ≤ 1 / 100) (hy : py ≤ 1 / 100)
    (hk : w ≤ px + py) (ho : offset ≤ 4 / 7) :
    1 / 4 ≤ 1 - offset - 6 * w := by
  linarith

/-- A step of size at least α r S/A absorbs the loss even for large J. -/
theorem adaptiveStep (r α S A B δ : ℝ)
    (hr : 0 ≤ r) (hb : 0 ≤ B)
    (hs : 2 * B ≤ α * S) (hd : α * r * S ≤ δ * A) :
    8 * (r * B) ^ 3 ≤ (δ * A) ^ 3 := by
  have h : 2 * (r * B) ≤ δ * A := by
    nlinarith only [mul_le_mul_of_nonneg_left hs hr, hd]
  have hp := pow_le_pow_left₀ (by
    exact mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (mul_nonneg hr hb)) h 3
  nlinarith only [hp]

/-- A lower bound on local capacity and an energy budget constrain the
weighted area of the exceptional caps. Constants are rescaled into E. -/
theorem deepLoss (mass r Q L depthSq E : ℝ)
    (hr : 0 < r) (hq : 0 < Q) (hl : 0 < L) (hm : 0 ≤ mass)
    (hd : 2 * r * Q ≤ L * depthSq)
    (he : mass * depthSq ≤ E * r * Q) :
    2 * mass ≤ E * L := by
  apply le_of_mul_le_mul_right _ (mul_pos hr hq)
  nlinarith only [mul_le_mul_of_nonneg_left hd hm, mul_le_mul_of_nonneg_left he hl.le]

end InverseScattering.WallCapacity
