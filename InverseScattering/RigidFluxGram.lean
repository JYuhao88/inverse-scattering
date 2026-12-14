module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Strict flux minor after removing the scattered column

Real coordinates for a Hermitian test. Neither physical positivity nor the
exterior kernel classification is assumed to follow from this algebra.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Once the common scattered column is removed, the commutator contributes
a second square. The sign convention for this coordinate is immaterial. -/
theorem rigidFlux_strict_minor (A B C D : ℝ) (hA : 0 < A)
    (h : ∀ x y z : ℝ, z ≠ 0 →
      0 < A * (x^2 + y^2) + 2 * (C*x + D*y) * z + B*z^2) :
    C^2 + D^2 < A * B := by
  have ht := h (-C) (-D) A (ne_of_gt hA)
  apply lt_of_mul_lt_mul_left _ hA.le
  linarith only [ht]

/-- Schur complement in real coordinates. The projection coefficient
is scaled by N to avoid dividing by a possibly small radiation norm. -/
theorem rigidFlux_centered_identity (N a b c d u v x y z : ℝ) :
    N^2 * (a * (x^2 + y^2) + 2 * (c*x + d*y) * z + b*z^2) -
      N * ((u*x + v*z)^2 + (u*y)^2) =
    N * ((N*a-u^2) * (x^2+y^2) + 2 * ((N*c-u*v)*x + N*d*y) * z +
      (N*b-v^2)*z^2) := by
  ring

/-- Positivity tested only on the scaled projections suffices. Here
u and v are the half moments and d is the signed quarter bracket. -/
theorem rigidFlux_centered_bound (N a b c d u v : ℝ) (hN : 0 < N)
    (h : ∀ x y z : ℝ, x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0 →
      0 < N^2 * (a * (x^2 + y^2) + 2 * (c*x + d*y) * z + b*z^2) -
        N * ((u*x + v*z)^2 + (u*y)^2)) :
    0 < N*a-u^2 ∧ (N*c-u*v)^2 + (N*d)^2 < (N*a-u^2) * (N*b-v^2) := by
  have hc : ∀ x y z : ℝ, x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0 →
      0 < (N*a-u^2) * (x^2+y^2) + 2 * ((N*c-u*v)*x + N*d*y) * z +
          (N*b-v^2)*z^2 := by
    intro x y z hx
    have hs := h x y z hx
    rw [rigidFlux_centered_identity] at hs
    exact pos_of_mul_pos_right hs hN.le
  have ha : 0 < N*a-u^2 := by
    simpa using hc 1 0 0 (Or.inl one_ne_zero)
  exact ⟨ha, rigidFlux_strict_minor _ _ _ _ ha fun x y z hz =>
    hc x y z (Or.inr (Or.inr hz))⟩

end InverseScattering
