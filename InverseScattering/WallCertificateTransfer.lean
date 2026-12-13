module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transfer of strict certificates across a resonant wall

The real part of the complex Hilbert product is used throughout. The
cross-pairing hypothesis is the output of a Green and Rellich calculation.
A linear test on quadratic forms models trace pairing with an arrow matrix.
No inverse for the interior value trace is assumed.
-/

public section
set_option autoImplicit false
namespace InverseScattering

open scoped InnerProductSpace

variable {W E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Transfer from the density Gram form to the bulk by a bounded contraction.
The test equality and the strict lower bound hold for the same form. -/
theorem wall_density_to_bulk (test : (W → ℝ) →ₗ[ℝ] ℝ)
    (bulk density cert : W → ℝ) (α : ℝ) (ha : 0 < α)
    (hdom : ∀ x, α * density x ≤ bulk x)
    (hpair : test cert = test density) :
    test (bulk - α • density + α • cert) = test bulk ∧
    ∀ x, 0 < cert x → 0 < (bulk - α • density + α • cert) x := by
  constructor
  · rw [map_add, map_sub, map_smul, map_smul, hpair, sub_add_cancel]
  · intro x hx
    change 0 < bulk x - α * density x + α * cert x
    exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr (hdom x)) (mul_pos ha hx)

/-- Pull the bulk certificate back to the far-field form. Any family of
tests can use the same transfer as long as the pairing holds for each. -/
theorem wall_bulk_to_far_pairing (test : (W → ℝ) →ₗ[ℝ] ℝ)
    (R V : W → E) (bulk : W → ℝ) (t : ℝ)
    (hpair : test bulk = test (fun x => ⟪R x, V x⟫_ℝ)) :
    test (fun x => ‖R x - t • V x‖ ^ 2 + 2 * t * bulk x - t ^ 2 * ‖V x‖ ^ 2) =
      test (fun x => ‖R x‖ ^ 2) := by
  have eq : (fun x => ‖R x - t • V x‖ ^ 2 + 2 * t * bulk x - t ^ 2 * ‖V x‖ ^ 2) =
      (fun x => ‖R x‖ ^ 2) + (2 * t) • (bulk - (fun x => ⟪R x, V x⟫_ℝ)) := by
    funext x
    change _ = ‖R x‖ ^ 2 + 2 * t * (bulk x - ⟪R x, V x⟫_ℝ)
    rw [norm_sub_sq_real, real_inner_smul_right, norm_smul,
      Real.norm_eq_abs, mul_pow, sq_abs]
    ring
  rw [eq, map_add, map_smul, map_sub, hpair, sub_self, smul_zero, add_zero]

/-- A quantitative strict margin on the entire coefficient space.
The constants bound the bulk certificate below and the multiplier above. -/
theorem wall_bulk_to_far_margin (R V : E) (bulk weight c C t : ℝ)
    (ht : 0 < t) (hc : t * C < 2 * c) (hw : 0 < weight)
    (hb : c * weight ≤ bulk) (hv : ‖V‖ ^ 2 ≤ C * weight) :
    0 < t * (2 * c - t * C) * weight ∧
    t * (2 * c - t * C) * weight ≤
      ‖R - t • V‖ ^ 2 + 2 * t * bulk - t ^ 2 * ‖V‖ ^ 2 := by
  refine ⟨mul_pos (mul_pos ht (sub_pos.mpr hc)) hw, ?_⟩
  have h₁ := mul_le_mul_of_nonneg_left hb (show 0 ≤ 2 * t by linarith)
  have h₂ := mul_le_mul_of_nonneg_left hv (sq_nonneg t)
  linarith only [h₁, h₂, sq_nonneg ‖R - t • V‖]

/-- Per-mode minimization in the real shell estimate. -/
theorem wall_band_square (g w : E) (a b : ℝ) :
    (a + b) * (a * ‖g - w‖ ^ 2 + b * ‖w‖ ^ 2) - a * b * ‖g‖ ^ 2 =
      ‖a • g - (a + b) • w‖ ^ 2 := by
  rw [norm_sub_sq_real, norm_sub_sq_real, real_inner_smul_left,
    real_inner_smul_right, norm_smul, norm_smul, Real.norm_eq_abs,
    Real.norm_eq_abs, mul_pow, mul_pow, sq_abs, sq_abs]
  ring

end InverseScattering
