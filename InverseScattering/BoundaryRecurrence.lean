module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! Discrete implications of the boundary comparison and the circular moment identities.
The PDE estimates and the representation of the moments are separate arguments. -/

public section
set_option autoImplicit false

namespace InverseScattering.BoundaryRecurrence

/-- L is a shifted sequence of negative logarithms. B bounds the remaining
accumulated error. E is the threshold below which comparison applies. -/
theorem propagate (L E B : ℕ → ℝ) (a b : ℝ)
    (initial : L 0 ≤ a) (slope : L 1 - L 0 + B 0 ≤ b)
    (positive : ∀ j, 0 ≤ B j)
    (large : ∀ j : ℕ, a + ((j : ℝ) + 1) * b ≤ E j)
    (step : ∀ j, L (j+1) ≤ E j →
      L (j+2) - L (j+1) + B (j+1) ≤ L (j+1) - L j + B j) :
    ∀ j : ℕ, L j ≤ a + (j : ℝ) * b ∧ L (j+1) - L j + B j ≤ b := by
  intro j
  induction j with
  | zero => exact ⟨by simpa using initial, slope⟩
  | succ j ih =>
    have bound : L (j+1) ≤ a + ((j : ℝ) + 1) * b := by
      linarith only [ih.1, ih.2, positive j]
    exact ⟨by simpa only [Nat.cast_succ] using bound,
      le_trans (step j (le_trans bound (large j))) ih.2⟩

/-- A flat solution cannot enter this regime. -/
theorem incompatible (L E B : ℕ → ℝ) (a b : ℝ)
    (initial : L 0 ≤ a) (slope : L 1 - L 0 + B 0 ≤ b)
    (positive : ∀ j, 0 ≤ B j)
    (large : ∀ j : ℕ, a + ((j : ℝ) + 1) * b ≤ E j)
    (step : ∀ j, L (j+1) ≤ E j →
      L (j+2) - L (j+1) + B (j+1) ≤ L (j+1) - L j + B j)
    (flat : ∃ j : ℕ, a + (j : ℝ) * b < L j) : False := by
  obtain ⟨j, hj⟩ := flat
  exact (not_lt.mpr (propagate L E B a b initial slope positive large step j).1) hj

/-- The extra Laplacian relation removes the free zeroth moment.
The complex equations can be projected to either real component. -/
theorem initial_moment (r a a' b b' c : ℝ) (hr : 0 < r)
    (hc : c = r*b') (hb : r*b' = -2*a')
    (hx : r*c = -2*b + r*a') (hl : r*(3*a'-2*a) = -2*b-3*r*c) :
    a = 0 := by
  have h : r*a = 0 := by
    linear_combination r * hc + r * hb + hx / 2 - hl / 2
  exact (mul_eq_zero.mp h).resolve_left hr.ne'

/-- All following moments are forced by the first one. -/
theorem next_moment (r m a' b b' c : ℝ) (hr : 0 < r) (hm : 0 < m)
    (hz : r*b = 0) (hc : m*c = r*b') (hb : r*b' = -(m+1)*a')
    (hx : r*c = -2*m*b + r*a') : a' = 0 := by
  have zb := (mul_eq_zero.mp hz).resolve_left hr.ne'
  have h : (2*m+1)*r*a' = 0 := by
    linear_combination r * hc + r * hb - m * hx + 2 * m^2 * zb
  have hp : 0 < (2*m+1)*r := mul_pos (by linarith only [hm]) hr
  exact (mul_eq_zero.mp h).resolve_left hp.ne'

end InverseScattering.BoundaryRecurrence
