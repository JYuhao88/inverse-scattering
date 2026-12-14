module

public import Mathlib.Analysis.Normed.Field.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic.Linarith

/-! # An obstruction to a one-dimensional intermediate graded piece
The top homogeneous part of the sphere equation is the sum of three squares.
When the first coordinate generates the given real line, commutation and
this relation force all three images of that line to vanish.
-/

public section

set_option autoImplicit false

namespace InverseScattering

theorem realSphere_one_dimensional_step
    {U V W : Type*} [AddCommGroup U] [Module ℝ U]
    [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
    (X Y Z : U →ₗ[ℝ] V) (A B C : V →ₗ[ℝ] W) (u : U)
    (a b : ℝ) (hy : Y u = a • X u) (hz : Z u = b • X u)
    (hxy : B (X u) = A (Y u)) (hxz : C (X u) = A (Z u))
    (hsphere : A (X u) + B (Y u) + C (Z u) = 0) :
    A (X u) = 0 ∧ B (X u) = 0 ∧ C (X u) = 0 := by
  rw [hy, map_smul] at hxy
  rw [hz, map_smul] at hxz
  have hn : (1 + a*a + b*b : ℝ) ≠ 0 := by
    apply ne_of_gt
    nlinarith [sq_nonneg a, sq_nonneg b]
  have ht : (1 + a*a + b*b : ℝ) • A (X u) = 0 := by
    rw [add_smul, add_smul, one_smul, mul_smul, mul_smul]
    rw [hy, hz, map_smul, map_smul, hxy, hxz] at hsphere
    exact hsphere
  have hx := (smul_eq_zero.mp ht).resolve_left hn
  exact ⟨hx, by rw [hxy, hx, smul_zero], by rw [hxz, hx, smul_zero]⟩

/-- Two conjugations yield simultaneous dimension constraints.
The final assumption imports the trace rank bound on paired real directions. -/
theorem signedWeight_size_obstruction (m r b s q l : ℕ)
    (hm : 2*r ≤ m+s) (hr : b ≤ r) (hs : 2*q ≤ s)
    (hshadow : 2*s+l ≤ b) (hquadratic : s+10 ≤ b) :
    6*q+2*l ≤ m ∧ 2*q+20 ≤ m := by
  constructor <;> linarith

end InverseScattering
