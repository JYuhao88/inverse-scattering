module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic.Linarith

/-! # Recurrence of Taylor coefficients along a contracting orbit

The geometric input is recurrence of every continuous angular coefficient.
The Taylor remainder after division by the current radial power tends to
zero along each return sequence. The result requires no rate of return.
-/

public section

set_option autoImplicit false
open Filter Topology
namespace InverseScattering.OrbitJet

/-- The orbit of zeros starts at index one. The leading coefficient at each
order vanishes on every shifted orbit, including the original direction. -/
theorem vanish (C : ℕ → ℕ → ℝ) (r : ℕ → ℝ) (j : ℕ → ℕ)
    (recurs : ∀ k a, Tendsto (fun n => C k (j n + 1 + a)) atTop (𝓝 (C k a)))
    (zeros : ∀ k a, Tendsto (fun n =>
      (∑ l ∈ Finset.range k, C l (j n + 1 + a) * (r (j n + 1 + a)) ^ l) /
        (r (j n + 1 + a)) ^ k + C k (j n + 1 + a)) atTop (𝓝 0)) :
    ∀ k a, C k a = 0 := by
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro a
    apply tendsto_nhds_unique (recurs k a)
    have lower (n : ℕ) :
        (∑ l ∈ Finset.range k, C l (j n + 1 + a) * (r (j n + 1 + a)) ^ l) = 0 := by
      apply Finset.sum_eq_zero
      intro l hl
      rw [ih l (Finset.mem_range.mp hl), zero_mul]
    simpa only [lower, zero_div, zero_add] using zeros k a

/-- A telescoping bound with one distortion constant for all iterates.
The recurrence comes from adding the last image of the initial defect. -/
theorem leak (u : ℕ → ℝ) (d q B : ℝ) (hq : 0 ≤ q) (hq' : q < 1)
    (h0 : u 0 = 0) (hb : 0 ≤ B * d)
    (step : ∀ n, u (n+1) ≤ u n + q^n * (B * d)) (n : ℕ) :
    (1 - q) * u n ≤ B * d := by
  have sharp (m : ℕ) : (1 - q) * u m ≤ (1 - q^m) * (B * d) := by
    induction m with
    | zero => simp [h0]
    | succ m ih =>
      rw [pow_succ]
      linarith only [ih, mul_le_mul_of_nonneg_left (step m) (sub_nonneg.mpr hq'.le)]
  exact (sharp n).trans (by linarith only [mul_nonneg (pow_nonneg hq n) hb])

end InverseScattering.OrbitJet
