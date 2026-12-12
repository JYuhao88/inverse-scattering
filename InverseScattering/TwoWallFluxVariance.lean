module

public import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Tactic.Ring

/-! # Variance and the correction term in the two-wall flux -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {δ t k u μ a b Q C : ℝ}

/-- Compatibility completes the square without dividing by the detuning. -/
theorem twoWall_flux_variance_identity
    (hComp : t * μ = t * a + u * b)
    (hFlux : δ * C = k * (Q - (t * (a ^ 2 - b ^ 2) + 2 * u * a * b))) :
    t * δ * C = k * (t * (Q - t * μ ^ 2) + (u ^ 2 + t ^ 2) * b ^ 2) := by
  rw [mul_assoc t δ C, hFlux, show t * (Q - t * μ ^ 2) = t * Q - (t * μ) ^ 2 by ring, hComp]
  ring

/-- The lower bound and equality criterion hold regardless of the sign of
the variance term. A nonnegative variance gives nonnegative total flux. -/
theorem twoWall_flux_variance_lower_and_eq_iff
    (ht : 0 < t) (hk : 0 < k) (hComp : t * μ = t * a + u * b)
    (hFlux : δ * C = k * (Q - (t * (a ^ 2 - b ^ 2) + 2 * u * a * b))) :
    k * (Q - t * μ ^ 2) ≤ δ * C ∧ (δ * C = k * (Q - t * μ ^ 2) ↔ b = 0) := by
  have hGap : t * (δ * C - k * (Q - t * μ ^ 2)) = k * (u ^ 2 + t ^ 2) * b ^ 2 := by
    rw [mul_sub, ← mul_assoc t δ C, twoWall_flux_variance_identity hComp hFlux]
    ring
  have hPos : 0 < k * (u ^ 2 + t ^ 2) :=
    mul_pos hk (add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_pos ht))
  constructor
  · apply sub_nonneg.mp
    apply nonneg_of_mul_nonneg_right _ ht
    rw [hGap]
    exact mul_nonneg hPos.le (sq_nonneg _)
  · constructor
    · intro h
      rw [h, sub_self, mul_zero] at hGap
      exact sq_eq_zero_iff.mp ((mul_eq_zero.mp hGap.symm).resolve_left hPos.ne')
    · intro h
      rw [h, zero_pow (by decide : 2 ≠ 0), mul_zero] at hGap
      exact sub_eq_zero.mp ((mul_eq_zero.mp hGap).resolve_left ht.ne')

/-- Correcting a linear constraint along a direction invisible to b
preserves the observed coefficient. -/
theorem twoWall_correct_constraint_preserve_coefficient
    {Z : Type*} [AddCommGroup Z] [Module ℝ Z] (L b : Z →ₗ[ℝ] ℝ)
    (s r : Z) (hr : L r ≠ 0) (hb : b r = 0) :
    L (s - (L s / L r) • r) = 0 ∧ b (s - (L s / L r) • r) = b s := by
  simp only [map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ hr, sub_self,
    hb, mul_zero, sub_zero, and_self]

end InverseScattering
