module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Series interpolation and quantitative propagation along a chain of balls -/

public section

open Filter
open scoped BigOperators Topology

set_option autoImplicit false

namespace InverseScattering

/-- A squared Cauchy–Schwarz bound for three summable real sequences. -/
theorem harmonicBall_tsum_sq_le_mul_of_sq_le_mul {middle inner outer : ℕ → ℝ}
    (hm : Summable middle) (hi : Summable inner) (ho : Summable outer)
    (hinner : ∀ i, 0 ≤ inner i) (houter : ∀ i, 0 ≤ outer i)
    (hterm : ∀ i, middle i ^ 2 ≤ inner i * outer i) :
    (∑' i, middle i) ^ 2 ≤ (∑' i, inner i) * ∑' i, outer i := by
  apply le_of_tendsto_of_tendsto' (hm.hasSum.tendsto_sum_nat.pow 2)
    (hi.hasSum.tendsto_sum_nat.mul ho.hasSum.tendsto_sum_nat)
  intro n
  exact Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul (Finset.range n)
    (fun i _ ↦ hinner i) (fun i _ ↦ houter i) (fun i _ ↦ hterm i)

/-- Three-ball interpolation at the dyadic radii for a series of nonnegative weights.
Summability at the largest radius implies it at the two smaller radii. -/
theorem harmonicBall_three_radii {a : ℕ → ℝ} (ha : ∀ i, 0 ≤ a i) {s : ℝ} (hs : 0 ≤ s)
    (ho : Summable (fun i : ℕ ↦ a i * (4 * s) ^ (2 * i))) :
    (∑' i : ℕ, a i * (2 * s) ^ (2 * i)) ≤
      Real.sqrt ((∑' i : ℕ, a i * s ^ (2 * i)) * ∑' i : ℕ, a i * (4 * s) ^ (2 * i)) := by
  have hnonneg : ∀ ⦃r : ℝ⦄, 0 ≤ r → ∀ i : ℕ, 0 ≤ a i * r ^ (2 * i) :=
    fun _ hr i ↦ mul_nonneg (ha i) (pow_nonneg hr _)
  have hsummable : ∀ ⦃r : ℝ⦄, 0 ≤ r → r ≤ 4 * s →
      Summable (fun i : ℕ ↦ a i * r ^ (2 * i)) := by
    intro r hr hr'
    exact Summable.of_nonneg_of_le (hnonneg hr)
      (fun i ↦ mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hr hr' _) (ha i)) ho
  have htwo : 0 ≤ 2 * s := mul_nonneg (by norm_num) hs
  have hfour : 0 ≤ 4 * s := mul_nonneg (by norm_num) hs
  have hinner : s ≤ 4 * s := by linarith
  have hmiddle : 2 * s ≤ 4 * s := by linarith
  apply Real.le_sqrt_of_sq_le
  refine harmonicBall_tsum_sq_le_mul_of_sq_le_mul (hsummable htwo hmiddle)
    (hsummable hs hinner) ho (hnonneg hs) (hnonneg hfour) ?_
  intro i
  apply le_of_eq
  calc
    (a i * (2 * s) ^ (2 * i)) ^ 2 = (a i * a i) * ((2 * s) * (2 * s)) ^ (2 * i) := by
      rw [pow_two, mul_mul_mul_comm, ← mul_pow]
    _ = (a i * a i) * (s * (4 * s)) ^ (2 * i) := by
      rw [show (2 * s) * (2 * s) = s * (4 * s) by ring]
    _ = (a i * s ^ (2 * i)) * (a i * (4 * s) ^ (2 * i)) := by
      rw [mul_pow, ← mul_mul_mul_comm]

/-- Overlap with the middle ball converts the three-ball estimate to one propagation step. -/
theorem harmonicBall_step_lower_bound {previous small middle outer D : ℝ}
    (hD : 0 < D) (hprevious : 0 ≤ previous) (hsmall : 0 ≤ small) (houter : 0 ≤ outer)
    (hoverlap : previous ≤ middle) (hinterp : middle ≤ Real.sqrt (small * outer))
    (hcap : outer ≤ D) : previous ^ 2 / D ≤ small := by
  have hsq := pow_le_pow_left₀ hprevious (hoverlap.trans hinterp) 2
  rw [Real.sq_sqrt (mul_nonneg hsmall houter)] at hsq
  exact (div_le_iff₀ hD).2 (hsq.trans (mul_le_mul_of_nonneg_left hcap hsmall))

/-- A lower bound after finitely many propagation steps with a uniform upper
normalization \(D\). Only steps before the given endpoint are required. -/
theorem harmonicBall_chain_lower_bound (H : ℕ → ℝ) {D q : ℝ} (hD : 0 < D) (hq : 0 ≤ q)
    (hstart : D * q ≤ H 0) (n : ℕ) (hstep : ∀ j < n, H j ^ 2 / D ≤ H (j + 1)) :
    D * q ^ (2 ^ n) ≤ H n := by
  induction n with
  | zero => simpa using hstart
  | succ n ih =>
    have hprev := ih (fun j hj ↦ hstep j (hj.trans (Nat.lt_succ_self n)))
    calc
      D * q ^ (2 ^ (n + 1)) ≤ H n ^ 2 / D := by
        apply (le_div_iff₀ hD).2
        calc
          D * q ^ (2 ^ (n + 1)) * D = (D * q ^ (2 ^ n)) ^ 2 := by
            rw [pow_succ (2 : ℕ), pow_mul, mul_pow]
            ring
          _ ≤ H n ^ 2 :=
            pow_le_pow_left₀ (mul_nonneg hD.le (pow_nonneg hq _)) hprev _
      _ ≤ H (n + 1) := hstep n (Nat.lt_succ_self n)

end InverseScattering
