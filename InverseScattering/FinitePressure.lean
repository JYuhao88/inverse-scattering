module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith

/-! # Finite penalties on a compact set and an optical tangent

The compact set can be the normalized trace sphere. The signed form is
positive on the common zero set of an increasing sequence of measurements.
The analytic Rellich identity supplying this hypothesis is separate.
-/

public section

open Set
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

theorem finite_pressure_penalty {X : Type*} [TopologicalSpace X]
    {K : Set X} (hK : IsCompact K) (hne : K.Nonempty)
    (N : X → ℝ) (P : ℕ → X → ℝ)
    (hN : Continuous N) (hP : ∀ m, Continuous (P m))
    (h0 : ∀ m x, 0 ≤ P m x) (hm : Monotone P)
    (hk : ∀ x ∈ K, (∀ m, P m x = 0) → 0 < N x) :
    ∃ (m : ℕ) (c : ℝ), 0 < c ∧ ∀ x ∈ K, c ≤ N x + m * P m x := by
  let f (m : ℕ) (x : X) := N x + m * P m x
  have hc (m : ℕ) : Continuous (f m) :=
    hN.add (continuous_const.mul (hP m))
  let U (m : ℕ) := {x | 0 < f m x}
  have hu : Monotone U := by
    intro m n hmn x hx
    exact lt_of_lt_of_le (show 0 < f m x from hx)
      (add_le_add_right (mul_le_mul (Nat.cast_le.mpr hmn) (hm hmn x)
        (h0 m x) (Nat.cast_nonneg n)) _)
  have cover : K ⊆ ⋃ m, U m := by
    intro x hx
    apply mem_iUnion.mpr
    by_cases h : ∀ m, P m x = 0
    · exact ⟨0, by change 0 < N x + (↑(0 : ℕ) : ℝ) * P 0 x
                   simpa using hk x hx h⟩
    push Not at h
    obtain ⟨m, hm'⟩ := h
    have hp := lt_of_le_of_ne (h0 m x) (Ne.symm hm')
    obtain ⟨n, hn⟩ := exists_nat_gt (-N x / P m x)
    refine ⟨max m n, ?_⟩
    change 0 < N x + (↑(max m n) : ℝ) * P (max m n) x
    have hmul : (n : ℝ) * P m x ≤ (↑(max m n) : ℝ) * P (max m n) x :=
      mul_le_mul (Nat.cast_le.mpr (le_max_right m n)) (hm (le_max_left m n) x)
        hp.le (Nat.cast_nonneg _)
    linarith only [hmul, (div_lt_iff₀ hp).mp hn]
  obtain ⟨m, hm'⟩ := hK.elim_directed_cover U
    (fun i => isOpen_lt continuous_const (hc i)) cover hu.directed_le
  obtain ⟨z, hz, hmin⟩ := hK.exists_isMinOn hne (hc m).continuousOn
  exact ⟨m, f m z, hm' hz, fun _ hx => hmin hx⟩

/-- Along the zero set of a linear term plus a squared norm, the tangent
defect at the reference point is the squared distance of the images. -/
theorem optical_tangent_defect {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (a b : E) (u v : ℝ)
    (ha : u + ‖a‖ ^ 2 = 0) (hb : v + ‖b‖ ^ 2 = 0) :
    u - v + 2 * ⟪a - b, b⟫_ℝ = -‖a - b‖ ^ 2 := by
  rw [inner_sub_left, real_inner_self_eq_norm_sq, norm_sub_sq_real]
  linarith

end InverseScattering
