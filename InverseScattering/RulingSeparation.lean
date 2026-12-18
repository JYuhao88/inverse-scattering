module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Algebra and compactness for the paired ruling tests

The analytic kernel theorem, physical exclusion and expansion of the transposed
tests in a finite-dimensional span are separate inputs.
-/

public section
set_option autoImplicit false
open Set

namespace InverseScattering.RulingSeparation

/-- The direction of the first ruling is null for the bilinear square. -/
theorem null_direction (z : ℂ) :
    (1 - z ^ 2) ^ 2 + (Complex.I * (1 + z ^ 2)) ^ 2 + (-2 * z) ^ 2 = 0 := by
  rw [mul_pow Complex.I, Complex.I_sq]
  ring

/-- The affine line stays in the complex quadric. -/
theorem on_quadric (z r : ℂ) :
    (z + r * (1 - z ^ 2)) ^ 2 +
    (Complex.I * (-z + r * (1 + z ^ 2))) ^ 2 +
    (1 - 2 * z * r) ^ 2 = 1 := by
  rw [mul_pow Complex.I, Complex.I_sq]
  ring

/-- A nonzero escaping parameter cannot give an identically zero multiplier. -/
theorem separates_centers (a b c : ℂ)
    (h : ∀ z : ℂ, (1 - z ^ 2) * a + Complex.I * (1 + z ^ 2) * b - 2 * z * c = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  have hb : Complex.I * b = 0 := by
    linear_combination (h 1) / 4 + (h (-1)) / 4
  have hb' := (mul_eq_zero.mp hb).resolve_left Complex.I_ne_zero
  refine ⟨?_, hb', ?_⟩
  · linear_combination (h 0) - hb
  · linear_combination (h (-1)) / 4 - (h 1) / 4

/-- A countable family of continuous readings with no common zero on a compact
parameter set admits a finite prefix with a strictly positive uniform margin. -/
theorem prefix_margin {X : Type*} [TopologicalSpace X] {K : Set X}
    (hc : IsCompact K) (hne : K.Nonempty) (f : ℕ → X → ℂ)
    (hcont : ∀ i, Continuous (f i)) (h : ∀ x ∈ K, ∃ i, f i x ≠ 0) :
    ∃ (n : ℕ) (c : ℝ), 0 < c ∧ ∀ x ∈ K, c ≤ ∑ i ∈ Finset.range n, ‖f i x‖ := by
  let g (n : ℕ) (x : X) := ∑ i ∈ Finset.range n, ‖f i x‖
  have hg (n : ℕ) : Continuous (g n) :=
    continuous_finsetSum _ (fun i _ => (hcont i).norm)
  let U (n : ℕ) := {x | 0 < g n x}
  have hm : Monotone U := by
    intro m n hmn x hx
    exact lt_of_lt_of_le (show 0 < g m x from hx)
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hmn)
        (fun i _ _ => norm_nonneg (f i x)))
  have cover : K ⊆ ⋃ n, U n := by
    intro x hx
    obtain ⟨i, hi⟩ := h x hx
    apply mem_iUnion.mpr
    refine ⟨i + 1, ?_⟩
    change 0 < g (i + 1) x
    exact lt_of_lt_of_le (norm_pos_iff.mpr hi)
      (Finset.single_le_sum (f := fun j => ‖f j x‖) (fun j _ => norm_nonneg _)
        (Finset.mem_range.mpr (Nat.lt_succ_self i)))
  obtain ⟨n, hn⟩ := hc.elim_directed_cover U
    (fun m => isOpen_lt continuous_const (hg m)) cover hm.directed_le
  obtain ⟨x, hx, hmin⟩ := hc.exists_isMinOn hne (hg n).continuousOn
  exact ⟨n, g n x, hn hx, fun _ hy => hmin hy⟩

end InverseScattering.RulingSeparation
