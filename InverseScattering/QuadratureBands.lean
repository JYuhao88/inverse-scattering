module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Independent real band cutoffs

The optical identity with its tail error, and the two real Riesz
representatives, are inputs. We bound the error in the full field,
including both omitted tails, in the real Hilbert norm.
-/

public section
open scoped RealInnerProductSpace
set_option autoImplicit false

namespace InverseScattering.QuadratureBands

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem jointDefect (A P Q : E) (e : ℝ)
    (h : ‖A‖ ^ 2 ≤ ⟪A, P⟫ + ⟪A, Q⟫ + e) (ho : ⟪P, Q⟫ = 0) :
    ‖A - (P + Q)‖ ^ 2 + ‖A‖ ^ 2 ≤ ‖P‖ ^ 2 + ‖Q‖ ^ 2 + 2 * e := by
  rw [norm_sub_sq_real, norm_add_sq_real, inner_add_right, ho]
  linarith

theorem secondBand (A P Q : E) (e b c : ℝ)
    (h : ‖A‖ ^ 2 ≤ ⟪A, P⟫ + ⟪A, Q⟫ + e) (ho : ⟪P, Q⟫ = 0)
    (hp : ‖P‖ ^ 2 ≤ b) (hq : ‖Q‖ ^ 2 ≤ c) :
    ‖A‖ ^ 2 - b - 2 * e ≤ c := by
  linarith only [jointDefect A P Q e h ho, hp, hq, sq_nonneg ‖A - (P + Q)‖]

/-- A single retained quadrature suffices when the other has small budget. -/
theorem singleDefect (A P Q : E) (e : ℝ)
    (h : ‖A‖ ^ 2 ≤ ⟪A, P⟫ + ⟪A, Q⟫ + e) (ho : ⟪P, Q⟫ = 0) :
    ‖A - P‖ ^ 2 ≤ 2 * (‖P‖ ^ 2 - ‖A‖ ^ 2 + 2 * e) + 4 * ‖Q‖ ^ 2 := by
  have ht : ‖A - P‖ ≤ ‖A - (P + Q)‖ + ‖Q‖ := by
    simpa only [← sub_sub, sub_add_cancel] using norm_add_le (A - (P + Q)) Q
  have h2 := pow_le_pow_left₀ (norm_nonneg (A - P)) ht 2
  nlinarith only [h2, jointDefect A P Q e h ho, sq_nonneg (‖A - (P + Q)‖ - ‖Q‖)]

/-- A disjoint sign pair, normalized separately, has an energy defect
bounded below after canceling its ground projection. -/
theorem signDefect (p q x y : ℝ) (hp : 0 < p) (hq : 0 < q)
    (hx : x ≤ 0) (hy : y ≤ 0) (h : 0 ≤ q^2 * x + p^2 * y) :
    x = 0 ∧ y = 0 := by
  have h1 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg q) hx
  have h2 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg p) hy
  constructor
  · exact (mul_eq_zero.mp (show q^2 * x = 0 by linarith)).resolve_left (pow_ne_zero _ hq.ne')
  · exact (mul_eq_zero.mp (show p^2 * y = 0 by linarith)).resolve_left (pow_ne_zero _ hp.ne')

end InverseScattering.QuadratureBands
