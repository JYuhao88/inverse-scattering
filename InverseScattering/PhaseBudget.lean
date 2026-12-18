module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Energy descent and two intensity tests

The PDE identities, analytic continuation and nonzero reference
on the chosen patch are hypotheses of the applications.
-/

public section
set_option autoImplicit false

namespace InverseScattering.PhaseBudget

/-- Testing the quadratic at t = m / N gives an improvement at least
m^2 / N. The denominator-free form uses only one admissible test. -/
theorem descent (N m cross cost initial least t : ℝ)
    (hN : 0 < N) (hm : 0 ≤ m) (hc : m ≤ cross)
    (hb : cost ≤ N) (ht : N * t = m)
    (h : least ≤ initial - 2 * t * cross + t^2 * cost) :
    m^2 ≤ N * (initial - least) := by
  have h1 := mul_le_mul_of_nonneg_left h hN.le
  have h2 := mul_le_mul_of_nonneg_left hc hm
  have h3 := mul_le_mul_of_nonneg_left hb (mul_nonneg hN.le (sq_nonneg t))
  have he : N * t * cross = m * cross := by rw [ht]
  have he' : N * t^2 * N = m^2 := by rw [← ht]; ring
  linarith

/-- A point on the same two circles has the same second coordinate
and either the same or the reflected first coordinate. -/
theorem circles (x y u v r : ℝ) (hr : r ≠ 0)
    (a : x^2 + y^2 = u^2 + v^2)
    (b : x^2 + (y - 2*r)^2 = u^2 + (v - 2*r)^2) :
    y = v ∧ (x = u ∨ x = -u) := by
  have h : r * (y - v) = 0 := by linarith
  have hy := sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left hr)
  refine ⟨hy, ?_⟩
  have h' : (x - u) * (x + u) = 0 := by rw [hy] at a; linarith
  rcases mul_eq_zero.mp h' with e | e
  · exact Or.inl (sub_eq_zero.mp e)
  · exact Or.inr (by linarith)

/-- An orientation witness rules out a nontrivial reflection.
This also includes a tangency. -/
theorem oriented (x y u v r : ℝ) (hr : r ≠ 0)
    (a : x^2 + y^2 = u^2 + v^2)
    (b : x^2 + (y - 2*r)^2 = u^2 + (v - 2*r)^2)
    (sgn : 0 ≤ x * u) : x = u ∧ y = v := by
  obtain ⟨e, h | h⟩ := circles x y u v r hr a b
  · exact ⟨h, e⟩
  · rw [h] at sgn
    have hu : u * u = 0 := by nlinarith [sq_nonneg u]
    have zero : u = 0 := by rcases mul_eq_zero.mp hu with t | t <;> exact t
    exact ⟨by rw [h, zero, neg_zero], e⟩

end InverseScattering.PhaseBudget
