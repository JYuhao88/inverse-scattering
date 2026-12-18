module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Opposite signs at a common fold

The analytic inputs are the two coefficients in the strip integral and
the leading coefficient of the twice-composed graph. Only their algebra
and the sign obstruction for two angular modes are checked here.
-/

public section

set_option autoImplicit false

namespace InverseScattering.FoldReturn

/-- The symmetric integral and the shifted lower edge give opposite terms. -/
theorem combine {L n k : ℝ} (hL : 0 < L) (hn : 2 ≤ n) (hk : 2 ≤ k)
    (D b : ℝ) :
    2 * D * b * (1 / (n + L + k - 1) - 1 / (L + 1)) =
      -2 * D * b * (n + k - 2) / ((L + 1) * (n + L + k - 1)) := by
  have h₁ : 0 < L + 1 := by linarith
  have h₂ : 0 < n + L + k - 1 := by linarith
  field_simp
  ring

/-- A nonzero leading amplitude cancels after composition. -/
theorem twice {a S c : ℂ} (ha : a ≠ 0) (h : a * S = a * c + a * c) :
    S = 2 * c := by
  apply mul_left_cancel₀ ha
  rw [h]
  ring

/-- The two vanishing orders may be different. -/
theorem opposite {L M n k b D E S : ℝ}
    (hL : 0 < L) (hM : 0 < M) (hn : 2 ≤ n) (hk : 2 ≤ k)
    (hD : 0 < D) (hE : E < 0)
    (h₁ : S = 2 * D * b * (1 / (n + L + k - 1) - 1 / (L + 1)))
    (h₂ : S = 2 * E * b * (1 / (n + M + k - 1) - 1 / (M + 1))) :
    b = 0 := by
  rw [combine hL hn hk] at h₁
  rw [combine hM hn hk] at h₂
  have hp : 0 < n + k - 2 := by linarith
  have hl : 0 < n + L + k - 1 := by linarith
  have hm : 0 < n + M + k - 1 := by linarith
  let p := 2 * D * (n + k - 2) / ((L + 1) * (n + L + k - 1))
  let q := 2 * (-E) * (n + k - 2) / ((M + 1) * (n + M + k - 1))
  have hpos : 0 < p + q := by
    have hneg : 0 < -E := neg_pos.mpr hE
    unfold p q
    positivity
  have hzero : (p + q) * b = 0 := by
    unfold p q
    linear_combination h₁ - h₂
  exact (mul_eq_zero.mp hzero).resolve_left hpos.ne'

end InverseScattering.FoldReturn
