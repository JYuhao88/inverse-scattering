module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two real columns of a normalized complex trace

The mass lost under weak convergence is t. The limit pairing is a + i b.
The analytic identity linking these numbers to the energy is an input.
-/

public section

set_option autoImplicit false

namespace InverseScattering.TraceEnergy

/-- Positive semidefinite matrices with prescribed trace and traceless part. -/
theorem defect_disk (t a b : ℝ) :
    (∃ x y z : ℝ, 0 ≤ x ∧ 0 ≤ z ∧ y ^ 2 ≤ x * z ∧
      x + z = t ∧ a + 2 * (x - z) = 0 ∧ b + 4 * y = 0) ↔
    0 ≤ t ∧ a ^ 2 + b ^ 2 ≤ 4 * t ^ 2 := by
  constructor
  · rintro ⟨x, y, z, hx, hz, hd, ht, ha, hb⟩
    have ea : a = -2 * (x - z) := by linarith
    have eb : b = -4 * y := by linarith
    rw [← ht, ea, eb]
    exact ⟨add_nonneg hx hz, by nlinarith [hd]⟩
  · rintro ⟨ht, hd⟩
    refine ⟨(2 * t - a) / 4, -b / 4, (2 * t + a) / 4, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · by_contra! h
      have hp : 0 < a - 2 * t := by linarith
      nlinarith [sq_nonneg b, mul_nonneg ht hp.le, sq_pos_of_pos hp]
    · by_contra! h
      have hp : 0 < -a - 2 * t := by linarith
      nlinarith [sq_nonneg b, mul_nonneg ht hp.le, sq_pos_of_pos hp]
    · nlinarith
    · ring
    · ring
    · ring

/-- If the weak limit is zero, the integrated energy matrix is scalar. -/
theorem balanced {x y z : ℝ} (ht : x + z = 1)
    (ha : 0 + 2 * (x - z) = 0) (hb : 0 + 4 * y = 0) :
    x = 1 / 2 ∧ y = 0 ∧ z = 1 / 2 := by
  exact ⟨by linarith, by linarith, by linarith⟩

end InverseScattering.TraceEnergy
