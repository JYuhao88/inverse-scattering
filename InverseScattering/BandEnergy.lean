module

public import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! The nested cutoff estimate of round 1248. Only the bound T may
depend on the individual domain. No estimate for T is needed. -/

public section
open Filter Topology
set_option autoImplicit false

namespace InverseScattering.BandEnergy

/-- Propagate the excess above a geometric supersolution. -/
theorem propagate (E : ℕ → ℝ) {q d B C : ℝ}
    (hq : 0 ≤ q) (hd : 0 ≤ d) (hc : B ≤ (1 - q * d) * C)
    (step : ∀ n : ℕ, E n ≤ q * E (n + 1) + B * d ^ n) (n : ℕ) :
    E 0 - C ≤ q ^ n * (E n - C * d ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have bound := mul_le_mul_of_nonneg_right hc (pow_nonneg hd n)
    have one : E n - C * d ^ n ≤ q * (E (n + 1) - C * d ^ (n + 1)) := by
      rw [pow_succ]
      linarith only [step n, bound]
    exact ih.trans (by
      rw [pow_succ q, mul_assoc]
      exact mul_le_mul_of_nonneg_left one (pow_nonneg hq n))

/-- The conclusion is independent of the possibly very large total energy T. -/
theorem uniform (E : ℕ → ℝ) {q d B T : ℝ}
    (hq : 0 ≤ q) (hd : 1 ≤ d) (hb : 0 ≤ B) (hqd : q * d < 1)
    (total : ∀ n, E n ≤ T)
    (step : ∀ n : ℕ, E n ≤ q * E (n + 1) + B * d ^ n) :
    E 0 ≤ B / (1 - q * d) := by
  have hq1 : q < 1 := lt_of_le_of_lt (by simpa using
    (mul_le_mul_of_nonneg_left hd hq : q * 1 ≤ q * d)) hqd
  have hd0 : 0 ≤ d := le_trans zero_le_one hd
  have hpos : 0 < 1 - q * d := sub_pos.mpr hqd
  let C := B / (1 - q * d)
  have hc : B ≤ (1 - q * d) * C := by
    dsimp [C]
    rw [mul_div_cancel₀ _ hpos.ne']
  have hc0 : 0 ≤ C := div_nonneg hb hpos.le
  have ht : Tendsto (fun n : ℕ => T * q ^ n) atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_pow_atTop_nhds_zero_of_lt_one hq hq1).const_mul T
  change E 0 ≤ C
  apply sub_nonpos.mp
  apply le_of_tendsto_of_tendsto' tendsto_const_nhds ht
  intro n
  have h := propagate E hq hd0 hc step n
  refine h.trans ?_
  rw [mul_comm T]
  exact mul_le_mul_of_nonneg_left
    ((sub_le_self _ (mul_nonneg hc0 (pow_nonneg hd0 n))).trans (total n)) (pow_nonneg hq n)

end InverseScattering.BandEnergy
