module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Counting marked factors and derivative orders in the projected boundary equations.
For each node d counts singular factors, k counts derivatives of the cutoff,
l counts child slots, r counts large inputs, and u is the sum of their shifted orders.
The estimates are conditional on the transfer and degree counts from the integral. -/

public section
set_option autoImplicit false
namespace InverseScattering.AngularBudget
open Finset

theorem transfers {d b t large r : ℕ}
    (stop : 2*b ≤ d + t) (lost : t + large ≤ b + r)
    (subset : large ≤ b) : 2*large ≤ d + r := by
  omega

theorem node {m l d k r large j u : ℕ}
    (pos : 1 ≤ m) (degree : d + k ≤ m) (slots : l ≤ d)
    (leaf : m = 1 → l = 0)
    (hits : 2*large ≤ d + r) (inputs : j + d + k ≤ m + r)
    (cost : u + 32*r ≤ j + large + 2*r)
    (small : r = 0 → u = 0) :
    4*u + 108*r + (d+k) + l + 3 ≤ 4*m := by
  by_cases hr : r = 0
  · have hu := small hr
    by_cases hm : m = 1
    · have hl := leaf hm
      omega
    · omega
  · omega

theorem total {V : Type*} [Fintype V] (m l L r u : V → ℕ) (n : ℕ)
    (degree : (∑ v, m v) = n + ∑ v, l v)
    (edges : (∑ v, l v) + 1 = Fintype.card V)
    (per : ∀ v, 4*u v + 108*r v + L v + l v + 3 ≤ 4*m v) :
    4*(∑ v, u v) + 108*(∑ v, r v) + (∑ v, L v) + 3 ≤ 4*n := by
  have h := Finset.sum_le_sum (s := (univ : Finset V)) (fun v _ => per v)
  simp only [sum_add_distrib, ← mul_sum, sum_const, card_univ, nsmul_eq_mul, Nat.cast_id] at h
  omega

theorem saving {n L R U : ℕ} (start : 64 ≤ n) (count : L + 1 ≤ 2*n)
    (combined : 4*U + 108*R + L + 3 ≤ 4*n)
    (small : R = 0 → U = 0) (many : 96 ≤ L ∨ 2 ≤ R) :
    16*U + L + 1 ≤ 16*(n-32) := by
  omega

end InverseScattering.AngularBudget
