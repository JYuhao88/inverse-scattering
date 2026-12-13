module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Real symmetric separation and diagonal data

The real and imaginary parts of the layers are independent variables in the
algebra. The PDE inputs (decaying sine layers, flat metric, and bounded
Cauchy-Riemann solutions) are supplied by the paper proofs.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- Complete the Hermitian form for real part I, even for |a| > 1. -/
theorem diagonal_signed_square (r s h g a : ℝ) :
    r^2 + s^2 + h^2 + g^2 + 2*a*(r*g - s*h) =
    (r+a*g)^2 + (s-a*h)^2 + (1-a^2)*(h^2+g^2) := by
  ring

/-- On the space of sample differences the imaginary off-diagonal defines
one real functional. A separating functional on the real slice can be
lifted by one skew coefficient, including when the slice is the whole space. -/
theorem diagonal_lift_skew {V : Type*} [AddCommGroup V] [Module ℝ V]
    (skew pair : V →ₗ[ℝ] ℝ)
    (ann : ∀ x, skew x = 0 → pair x = 0) :
    ∃ a : ℝ, ∀ x, pair x + a * skew x = 0 := by
  by_cases h : ∃ v, skew v ≠ 0
  · obtain ⟨v, hv⟩ := h
    refine ⟨-pair v / skew v, fun x => ?_⟩
    have hz : skew (skew v • x - skew x • v) = 0 := by
      simp only [map_sub, map_smul, smul_eq_mul]
      ring
    have t := ann _ hz
    simp only [map_sub, map_smul, smul_eq_mul] at t
    field_simp
    linarith
  · refine ⟨0, fun x => ?_⟩
    have hx : skew x = 0 := by
      by_contra hn
      exact h ⟨x, hn⟩
    simp [ann x hx]

/-- In a flat three-frame with just one extra normal, the three
off-diagonal Gauss equations after principal-axis rotation are inconsistent. -/
theorem diagonal_flat_obstruction (a b c : ℝ)
    (ab : 1 + a*b = 0) (ac : 1 + a*c = 0) (bc : 1 + b*c = 0) :
    False := by
  have ha : a ≠ 0 := by
    intro h
    rw [h, zero_mul] at ab
    linarith
  have he : b = c := mul_left_cancel₀ ha (by linarith)
  rw [he] at bc
  nlinarith [sq_nonneg c]

/-- Ordered planar derivatives give a second-order recurrence for local
moments. On the space of bounded smooth fields with bounded derivatives,
Liouville supplies the kernel inclusion used here. -/
theorem diagonal_planar_moments {V : Type*} [AddCommGroup V] [Module ℝ V]
    (D E : V →ₗ[ℝ] V) (k2 : ℝ) (M : ℕ → V)
    (liouville : ∀ x, E x = 0 → D x = 0)
    (zero : E (M 0) = 0) (one : E (M 1) = 0)
    (recurrence : ∀ n, E (M (n+2)) = D (E (M (n+1)) + k2 • M n)) :
    ∀ n, E (M n) = 0 := by
  have aux : ∀ n, E (M n) = 0 ∧ E (M (n+1)) = 0 := by
    intro n
    induction n with
    | zero => exact ⟨zero, one⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      rw [recurrence n, ih.2, zero_add, map_smul, liouville _ ih.1, smul_zero]
  exact fun n => (aux n).1

end InverseScattering
