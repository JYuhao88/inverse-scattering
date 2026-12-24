module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.Basic
public import Mathlib.Algebra.Ring.CharZero
public import Mathlib.Data.Nat.Cast.NeZero
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Round 1515. A finite window of consecutive coefficients detects
every nonzero weighted jet. The input is an affine recurrence for
the scalar kernel after dividing out the exponential base. -/

public section
set_option autoImplicit false
namespace InverseScattering.JetWindow
open Finset
variable {K : Type*} [Field K] [CharZero K]

def Rule (a b : ℕ) (c : ℕ → K) : Prop :=
  ∀ n : ℕ, (2 * ((n : K) + b)) * c (n+1) =
    (2 * ((n : K) + a) + 1) * c n

def step (c : ℕ → K) (n : ℕ) := c (n+2) - c (n+1)

omit [CharZero K] in
theorem stepRule {a b : ℕ} {c : ℕ → K} (h : Rule a b c) :
    Rule (a+1) (b+2) (step c) := by
  intro n
  have h₁ := h (n+1)
  have h₂ := h (n+2)
  simp only [step, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] at *
  linear_combination h₂ - h₁

theorem stepNe {a b : ℕ} {c : ℕ → K} (h : Rule a b c)
    (hc : ∀ n, c n ≠ 0) (n : ℕ) : step c n ≠ 0 := by
  intro hz
  have e := h (n+1)
  rw [sub_eq_zero.mp hz] at e
  have e' := mul_right_cancel₀ (hc (n+1)) e
  have hcast : ((2*b : ℕ) : K) = ((2*a+1 : ℕ) : K) := by
    simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one]
    linear_combination e'
  have hnat : 2*b = 2*a+1 := Nat.cast_injective hcast
  omega

omit [CharZero K] in
theorem eliminate {a b : ℕ} {c : ℕ → K} (h : Rule a b c)
    (u : ℕ → K) (i j : ℕ) :
    (2 * ((i : K) + b)) * (u j * c (i+1+j)) -
    (2 * ((i : K) + a) + 1) * (u j * c (i+j)) =
    (-2 * (j : K) * u j) * (c (i+j+1) - c (i+j)) := by
  rw [show i+1+j = i+j+1 by omega]
  have e := h (i+j)
  rw [Nat.cast_add] at e
  linear_combination u j * e

/-- Consecutive Hankel rows have trivial kernel. -/
theorem window {a b s : ℕ} {c u : ℕ → K} (h : Rule a b c)
    (hc : ∀ n, c n ≠ 0)
    (rows : ∀ i, i ≤ s → ∑ j ∈ range (s+1), u j * c (i+j) = 0) :
    ∀ j, j ≤ s → u j = 0 := by
  induction s generalizing a b c u with
  | zero =>
    intro j hj
    have e := rows 0 (by omega)
    have : j = 0 := by omega
    subst j
    simpa [hc 0] using e
  | succ s ih =>
    let v := fun j : ℕ => -2 * ((j+1 : ℕ) : K) * u (j+1)
    have next : ∀ i, i ≤ s → ∑ j ∈ range (s+1), v j * step c (i+j) = 0 := by
      intro i hi
      have e : (2 * ((i : K) + b)) * (∑ j ∈ range (s+1+1), u j * c (i+1+j)) -
          (2 * ((i : K) + a) + 1) * (∑ j ∈ range (s+1+1), u j * c (i+j)) = 0 := by
        rw [rows (i+1) (by omega), rows i (by omega)]
        ring
      rw [mul_sum, mul_sum, ← sum_sub_distrib] at e
      simp_rw [eliminate h u] at e
      rw [sum_range_succ'] at e
      simpa [v, step, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using e
    have result := ih (stepRule h) (stepNe h hc) next
    have tailZero : ∀ j, j ≤ s → u (j+1) = 0 := by
      intro j hj
      have e := result j hj
      have pos : ((j+1 : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      have two : (2 : K) ≠ 0 := two_ne_zero
      exact (mul_eq_zero.mp e).resolve_left (mul_ne_zero (neg_ne_zero.mpr two) pos)
    intro j hj
    cases j with
    | succ j => exact tailZero j (by omega)
    | zero =>
      have e := rows 0 (by omega)
      rw [sum_range_succ'] at e
      have tail : ∑ j ∈ range (s+1), u (j+1) * c (0+(j+1)) = 0 := by
        apply sum_eq_zero
        intro j hmem
        rw [tailZero j (by have := mem_range.mp hmem; omega), zero_mul]
      rw [tail] at e
      simpa [hc 0] using e

end InverseScattering.JetWindow

