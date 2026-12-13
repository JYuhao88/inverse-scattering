module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-! # Rank-one radiation certificate

Work on the underlying real inner product spaces of coefficient vectors.
The adjoint pairing below is the real part of the complex pairing. With
nonzero first coordinate, divide by that coordinate before applying the
completion of squares. The zero first coordinate has its own estimate.
-/

public section
set_option autoImplicit false
namespace InverseScattering

open scoped InnerProductSpace

variable {U V : Type*} [NormedAddCommGroup U] [InnerProductSpace ℝ U]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The row acts by β + H* y, with β = t d − H* H d. -/
theorem rank_one_shifted_row (H : U →ₗ[ℝ] V) (A : V →ₗ[ℝ] U)
    (t : ℝ) (d : U) (v : V) :
    (t • d - A (H d)) + A (H d + v) = t • d + A v := by
  rw [map_add, ← add_assoc, sub_add_cancel]

/-- The exact scaled quadratic form in the normalized radiation coordinate.
It retains the adjoint even when the complex Gram matrix is not real. -/
theorem rank_one_certificate_square (H : U →ₗ[ℝ] V) (A : V →ₗ[ℝ] U)
    (hA : ∀ x y, ⟪x, A y⟫_ℝ = ⟪H x, y⟫_ℝ)
    (γ t : ℝ) (d : U) (v : V) :
    t * (γ - t + ‖H d + v‖ ^ 2) - ‖(t • d - A (H d)) + A (H d + v)‖ ^ 2 =
    t * (γ - t - (t * ‖d‖ ^ 2 - ‖H d‖ ^ 2)) + (t * ‖v‖ ^ 2 - ‖A v‖ ^ 2) := by
  rw [rank_one_shifted_row, norm_add_sq_real, norm_add_sq_real,
      real_inner_smul_left, hA, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
  ring

/-- Strict positivity in the normalized affine chart. -/
theorem rank_one_certificate_positive (H : U →ₗ[ℝ] V) (A : V →ₗ[ℝ] U)
    (hA : ∀ x y, ⟪x, A y⟫_ℝ = ⟪H x, y⟫_ℝ)
    (γ t : ℝ) (d : U) (ht : 0 < t)
    (hg : 0 < γ - t - (t * ‖d‖ ^ 2 - ‖H d‖ ^ 2))
    (hb : ∀ v, ‖A v‖ ^ 2 ≤ t * ‖v‖ ^ 2) (y : V) :
    0 < t * (γ - t + ‖y‖ ^ 2) - ‖(t • d - A (H d)) + A y‖ ^ 2 := by
  have h := rank_one_certificate_square H A hA γ t d (y - H d)
  rw [show H d + (y - H d) = y by abel] at h
  rw [h]
  exact add_pos_of_pos_of_nonneg (mul_pos ht hg) (sub_nonneg.mpr (hb _))

/-- Positive cost on a nonzero vector in the radiation kernel. -/
theorem rank_one_certificate_kernel (A : V →ₗ[ℝ] U)
    (t s : ℝ) (hs : s < t) (hb : ∀ v, ‖A v‖ ^ 2 ≤ s * ‖v‖ ^ 2)
    (v : V) (hv : v ≠ 0) : 0 < t * ‖v‖ ^ 2 - ‖A v‖ ^ 2 := by
  exact sub_pos.mpr ((hb v).trans_lt (mul_lt_mul_of_pos_right hs
    (pow_pos (norm_pos_iff.mpr hv) 2)))

end InverseScattering
