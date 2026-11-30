module

public import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Summable advance and exhaustion of the critical Schwarz strip -/

public section

open Filter Topology
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- Bounds on successive advances telescope. Summing the nonnegative
majorant gives a common terminal location, without a convergence hypothesis
on the locations themselves. -/
theorem schwarzStrip_le_initial_add_tsum_of_step_bound
    {S step : ℕ → ℝ} (hsum : Summable step) (hNonneg : ∀ j, 0 ≤ step j)
    (hStep : ∀ j, S (j + 1) - S j ≤ step j) (n : ℕ) :
    S n ≤ S 0 + ∑' j, step j := by
  have hPartial : ∀ j, S j ≤ S 0 + ∑ i ∈ Finset.range j, step i := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
        rw [Finset.sum_range_succ]
        linarith [hStep j]
  exact (hPartial n).trans
    (add_le_add le_rfl (hsum.sum_le_tsum (Finset.range n) (fun j _ => hNonneg j)))

/-- The weighted dyadic step bound has the exact sum 4C. -/
theorem hasSum_schwarzStrip_steps (C : ℝ) :
    HasSum (fun j : ℕ => C * ((j : ℝ) + 1) * ((1 : ℝ) / 2) ^ j) (4 * C) := by
  have hHalf : ‖((1 : ℝ) / 2)‖ < 1 := by norm_num
  have hNat : HasSum (fun j : ℕ => (j : ℝ) * ((1 : ℝ) / 2) ^ j) 2 := by
    convert hasSum_pow_mul_geometric_of_norm_lt_one 1 hHalf using 1 <;>
      norm_num [Finset.sum_range_succ, Nat.stirlingSecond_succ_zero, Nat.stirlingSecond_self]
  convert (hNat.add hasSum_geometric_two).mul_left C using 1
  · funext j
    ring
  · ring

/-- The steps in the dyadic strip construction keep every location at most
the initial location plus four times the step constant. -/
theorem schwarzStrip_le_initial_add_four_mul
    {S : ℕ → ℝ} {C : ℝ} (hC : 0 ≤ C)
    (hStep : ∀ j : ℕ, S (j + 1) - S j ≤ C * ((j : ℝ) + 1) * ((1 : ℝ) / 2) ^ j)
    (n : ℕ) : S n ≤ S 0 + 4 * C := by
  have hs := hasSum_schwarzStrip_steps C
  simpa only [hs.tsum_eq] using
    schwarzStrip_le_initial_add_tsum_of_step_bound hs.summable (fun _ => by positivity) hStep n

/-- A single positive wall radius at a common upper bound contradicts any
family of tail invariants whose upper bounds converge to zero. -/
theorem schwarzStrip_exhaustion_impossible_of_tendsto_zero
    {S level : ℕ → ℝ} {Smax : ℝ} {rwall : ℝ → ℝ}
    (hBound : ∀ j, S j ≤ Smax) (hPos : 0 < rwall Smax)
    (hLimit : Tendsto level atTop (𝓝 0))
    (hInvariant : ∀ j : ℕ, ∀ s : ℝ, S j ≤ s → rwall s < level j) :
    False := by
  have hZero : rwall Smax ≤ 0 :=
    ge_of_tendsto' hLimit (fun j => (hInvariant j Smax (hBound j)).le)
  exact hPos.not_ge hZero

/-- Specialization to the dyadic radii of the strip construction. -/
theorem schwarzStrip_exhaustion_impossible_of_bounded
    {S : ℕ → ℝ} {R₀ Smax : ℝ} {rwall : ℝ → ℝ}
    (hBound : ∀ j, S j ≤ Smax) (hPos : 0 < rwall Smax)
    (hInvariant : ∀ j : ℕ, ∀ s : ℝ, S j ≤ s → rwall s < R₀ * ((1 : ℝ) / 2) ^ j) :
    False := by
  have hLimit : Tendsto (fun j : ℕ => R₀ * ((1 : ℝ) / 2) ^ j) atTop (𝓝 0) := by
    have hGeom := tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (1 : ℝ) / 2 < 1)
    simpa only [mul_zero] using hGeom.const_mul R₀
  exact schwarzStrip_exhaustion_impossible_of_tendsto_zero hBound hPos hLimit hInvariant

/-- Positive wall radii on the initial half-line preclude the full set of
dyadic strip invariants with summable advance bounds. -/
theorem schwarzStrip_exhaustion_impossible
    {S : ℕ → ℝ} {R₀ C : ℝ} {rwall : ℝ → ℝ} (hC : 0 ≤ C)
    (hStep : ∀ j : ℕ, S (j + 1) - S j ≤ C * ((j : ℝ) + 1) * ((1 : ℝ) / 2) ^ j)
    (hPos : ∀ s : ℝ, S 0 ≤ s → 0 < rwall s)
    (hInvariant : ∀ j : ℕ, ∀ s : ℝ, S j ≤ s → rwall s < R₀ * ((1 : ℝ) / 2) ^ j) :
    False :=
  schwarzStrip_exhaustion_impossible_of_bounded (schwarzStrip_le_initial_add_four_mul hC hStep)
    (hPos (S 0 + 4 * C) (le_add_of_nonneg_right (by positivity))) hInvariant

end InverseScattering
