module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Module

/-! # Two real columns at a second Dirichlet eigenvalue

Here L pairs a function with the ground state and Q is its shifted
Dirichlet form. The weak limit and spectral properties are hypotheses.
The positive part p of one limiting mode h supplies an additional
neutral test against the other column g. -/

public section
set_option autoImplicit false

namespace InverseScattering.SecondModeLimit

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- Project along the positive part. No simplicity is needed to obtain
equality in the energy bound for the second column. -/
theorem project (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (L : V →ₗ[ℝ] ℝ)
    (gap : ∀ w, L w = 0 → 0 ≤ Q w w)
    (g p : V) (hp : 0 < L p) (hgg : Q g g ≤ 0)
    (hpp : Q p p = 0) (hgp : Q g p = 0) (hpg : Q p g = 0) :
    Q g g = 0 ∧ ∃ a : ℝ, L (g - a • p) = 0 ∧ Q (g - a • p) (g - a • p) = 0 := by
  let a := L g / L p
  have hl : L (g - a • p) = 0 := by
    rw [map_sub, map_smul, smul_eq_mul]
    exact sub_eq_zero.mpr (div_mul_cancel₀ _ hp.ne').symm
  have he : Q (g - a • p) (g - a • p) = Q g g := by
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
      smul_eq_mul, hpp, hgp, hpg, mul_zero, sub_zero]
  have hh := gap _ hl
  rw [he] at hh
  have eq := le_antisymm hgg hh
  exact ⟨eq, a, hl, he.trans eq⟩

/-- At a simple endpoint two independent limiting columns generate a
positive multiple of the absolute value 2p - h. No sign convention on
the second column is required. -/
theorem positiveCombination (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (L : V →ₗ[ℝ] ℝ)
    (gap : ∀ w, L w = 0 → 0 ≤ Q w w)
    (g p h : V) (hp : 0 < L p) (hgg : Q g g ≤ 0)
    (hpp : Q p p = 0) (hgp : Q g p = 0) (hpg : Q p g = 0)
    (simple : ∀ w, L w = 0 → Q w w = 0 → ∃ b : ℝ, w = b • h)
    (indep : ∀ b : ℝ, g ≠ b • h) :
    ∃ x y c : ℝ, x ≠ 0 ∧ 0 < c ∧ x • g + y • h = c • ((2 : ℝ) • p - h) := by
  obtain ⟨_, a, hl, he⟩ := project Q L gap g p hp hgg hpp hgp hpg
  obtain ⟨b, hb⟩ := simple _ hl he
  have ha : a ≠ 0 := by
    intro hz
    rw [hz, zero_smul, sub_zero] at hb
    exact indep b hb
  refine ⟨2 * a, -(2 * b + a) * a, a ^ 2, mul_ne_zero two_ne_zero ha,
    sq_pos_of_ne_zero ha, ?_⟩
  rw [sub_eq_iff_eq_add.mp hb]
  module

end InverseScattering.SecondModeLimit
