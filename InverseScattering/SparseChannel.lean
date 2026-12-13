module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Bounds for a wall in a sparse channel

The local energy recurrence, the plane wave predictor estimates, and the
Dirichlet inequalities in a downstream cylinder are analytic hypotheses.
The dyadic and unit-slab iterations here are independent of their length.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- Reverse the order of the local maxima, starting at the largest scale.
The sum over earlier terms is the cumulative interaction with larger slabs. -/
theorem channel_dyadic_growth (M : ℕ → ℝ) (a b : ℝ) (hb : 0 ≤ b)
    (h : ∀ n, M n ≤ a + b * ∑ j ∈ Finset.range n, M j) (n : ℕ) :
    M n ≤ a * (1+b)^n := by
  suffices H : a + b * ∑ j ∈ Finset.range n, M j ≤ a * (1+b)^n from
    (h n).trans H
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, pow_succ]
    have hn := mul_le_mul_of_nonneg_left ((h n).trans ih) hb
    linarith only [ih, hn]

/-- At a tangency, a small transverse phase is reabsorbed.
No division by the transverse component is needed for axial incidence. -/
theorem channel_transverse_absorption (b ε ρ c : ℝ)
    (hb : 0 ≤ b) (he : 0 ≤ ε) (hc : 0 ≤ c) (hc' : c ≤ 1)
    (hs : c * ρ ≤ 1/2)
    (h : b ≤ ε + c * (ε + min 1 (b * ρ))) :
    b ≤ 4 * ε := by
  have h₁ := mul_le_mul_of_nonneg_left (min_le_right (1 : ℝ) (b*ρ)) hc
  have h₂ := mul_le_mul_of_nonneg_right hs hb
  have h₃ := mul_le_mul_of_nonneg_right hc' he
  linarith only [h, h₁, h₂, h₃]

/-- Localized Poincaré inequality and the cutoff cost give an exponential
bound for the remaining mass at each integer depth. -/
theorem channel_room_decay (E : ℕ → ℝ) (p : ℝ) (hp : 0 < p)
    (h : ∀ n, (p-1) * E (n+1) ≤ E n - E (n+1)) (n : ℕ) :
    p^n * E n ≤ E 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have step : p * E (n+1) ≤ E n := by linarith only [h n]
    rw [pow_succ, mul_assoc]
    exact (mul_le_mul_of_nonneg_left step (pow_nonneg hp.le n)).trans ih

/-- A nonzero tip charge costs energy in the entrance slab, irrespective
of which of the two rooms carries the charge. -/
theorem channel_tip_cost (E F : ℕ → ℝ) (p c q : ℝ) (hp : 0 < p) (hc : 0 ≤ c)
    (hE : ∀ n, (p-1) * E (n+1) ≤ E n - E (n+1))
    (hF : ∀ n, (p-1) * F (n+1) ≤ F n - F (n+1))
    (n : ℕ) (h : q^2 ≤ c * (E n + F n)) :
    p^n * q^2 ≤ c * (E 0 + F 0) := by
  calc
    _ ≤ p^n * (c * (E n + F n)) := mul_le_mul_of_nonneg_left h (pow_nonneg hp.le n)
    _ = c * (p^n * E n + p^n * F n) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (add_le_add (channel_room_decay E p hp hE n) (channel_room_decay F p hp hF n)) hc

end InverseScattering
