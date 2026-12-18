module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Removing a negative subspace in the filled-domain test

Work on the realification. The index computation, the trace lift
and the existence of a full negative family are analytic inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering.FilledEnergy

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- A zero diagonal on a nonnegative subspace annihilates that subspace. -/
theorem polarize (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (symm : ∀ u v, B u v = B v u) (H : Submodule ℝ V)
    (pos : ∀ z ∈ H, 0 ≤ B z z) {x y : V} (hx : x ∈ H) (hy : y ∈ H)
    (zero : B x x = 0) : B x y = 0 := by
  have h := pos ((B y y + 1) • x - (B x y) • y)
    (H.sub_mem (H.smul_mem _ hx) (H.smul_mem _ hy))
  simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
    smul_eq_mul, zero, symm y x] at h
  by_contra ne
  have hp : 0 < (B y y + 2) * (B x y)^2 :=
    mul_pos (by linarith [pos y hy]) (sq_pos_of_ne_zero ne)
  linarith only [h, hp]

/-- The remaining zero condition is precisely membership in the radical. -/
theorem radical (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (symm : ∀ u v, B u v = B v u) (H : Submodule ℝ V)
    (pos : ∀ z ∈ H, 0 ≤ B z z)
    (split : ∀ y : V, ∃ z ∈ H, ∀ u ∈ H, B u y = B u z)
    {x : V} (hx : x ∈ H) : B x x = 0 ↔ ∀ y, B x y = 0 := by
  constructor
  · intro zero y
    obtain ⟨z, hz, eq⟩ := split y
    rw [eq x hx]
    exact polarize B symm H pos hx hz zero
  · intro h
    exact h x

/-- A strictly negative projection and its nonnegative remainder
give a nonnegative test by changing the sign of the projected energy. -/
theorem corrected (a b : ℝ) (ha : a ≤ 0) (hb : 0 ≤ b - a) :
    0 ≤ b - 2 * a ∧ (b - 2 * a = 0 ↔ a = 0 ∧ b = 0) := by
  refine ⟨by linarith, ?_⟩
  constructor
  · intro e
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩
    ring

end InverseScattering.FilledEnergy
