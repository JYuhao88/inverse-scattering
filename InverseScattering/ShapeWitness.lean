module

public import Mathlib.RingTheory.Noetherian.Defs
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Tactic.Ring

/-! # Uniform tests for localized shape derivatives

The application takes g h to be the germ of the scalar first variation in
direction h, with the experiment and the dual row as germ variables.
The analytic germ ring and the scattering derivative are external inputs.
-/

public section
open Set
set_option autoImplicit false

namespace InverseScattering

/-- Finitely many members of the original family suffice. -/
theorem shapeWitness_finite {R Y : Type*} [CommRing R] [IsNoetherianRing R]
    (g : Y → R) :
    ∃ s : Finset R, (s : Set R) ⊆ range g ∧
      ∀ y, g y ∈ Submodule.span R (s : Set R) := by
  have hf : (Submodule.span R (range g)).FG := IsNoetherian.noetherian _
  obtain ⟨s, hs, he⟩ := (Submodule.fg_span_iff_fg_span_finset_subset _).mp hf
  refine ⟨s, hs, fun y => ?_⟩
  rw [← he]
  exact Submodule.subset_span (mem_range_self y)

/-- A pointwise bound may start on a different parameter box for each
control. A single box and constant work on a zero neighborhood. No division
by the witness size is used, so rank drops are allowed. -/
theorem shapeWitness_uniform {Y Z : Type*} [AddCommGroup Y] [TopologicalSpace Y]
    [IsTopologicalAddGroup Y] [BaireSpace Y]
    (L : Z → Y →+ ℝ) (hc : ∀ z, Continuous (L z))
    (box : ℕ → Set Z) (w : Z → ℝ)
    (h : ∀ y, ∃ n : ℕ, ∀ z ∈ box n, |L z y| ≤ (n : ℝ) * w z) :
    ∃ (n : ℕ) (U : Set Y), IsOpen U ∧ 0 ∈ U ∧
      ∀ y ∈ U, ∀ z ∈ box n, |L z y| ≤ (2 * (n : ℝ)) * w z := by
  let E (n : ℕ) : Set Y := {y | ∀ z ∈ box n, |L z y| ≤ (n : ℝ) * w z}
  have hclosed : ∀ n, IsClosed (E n) := by
    intro n
    have he : E n = ⋂ z ∈ box n, {y | |L z y| ≤ (n : ℝ) * w z} := by
      ext y
      simp [E]
    rw [he]
    exact isClosed_iInter fun z => isClosed_iInter fun _ =>
      isClosed_le (hc z).abs continuous_const
  have hcover : ⋃ n, E n = univ := eq_univ_of_forall fun y => mem_iUnion.mpr (h y)
  obtain ⟨n, y₀, hy₀⟩ := nonempty_interior_of_iUnion_of_closed hclosed hcover
  refine ⟨n, (fun y => y + y₀) ⁻¹' interior (E n),
    isOpen_interior.preimage (continuous_id.add continuous_const), ?_, ?_⟩
  · change (0 : Y) + y₀ ∈ interior (E n)
    rwa [zero_add]
  · intro y hy z hz
    have hy' : y + y₀ ∈ E n := interior_subset hy
    have h₀ : y₀ ∈ E n := interior_subset hy₀
    calc
      |L z y| = |L z (y + y₀) + -(L z y₀)| := by rw [map_add, add_neg_cancel_right]
      _ ≤ |L z (y + y₀)| + |-(L z y₀)| := abs_add_le _ _
      _ ≤ (n : ℝ) * w z + (n : ℝ) * w z := by
        rw [abs_neg]
        exact add_le_add (hy' z hz) (h₀ z hz)
      _ = _ := by ring

/-- Degree separation controls the multiplier even at a vanishing linear
part. l and b are norms of the linear and quadratic coefficients on H. -/
theorem shapeWitness_rescale {l b t c a M : ℝ}
    (ht : 0 ≤ t) (ht₁ : t ≤ 1) (hl : 0 ≤ l) (hc : 0 < c)
    (hsep : c * a ≤ l + b) (hcoef : t * l + t^2 * b ≤ M) :
    t^2 * a ≤ M / c := by
  apply (le_div_iff₀ hc).mpr
  calc
    t^2 * a * c = t^2 * (c * a) := by ring
    _ ≤ t^2 * (l + b) := mul_le_mul_of_nonneg_left hsep (sq_nonneg _)
    _ = t^2 * l + t^2 * b := mul_add _ _ _
    _ ≤ t * l + t^2 * b := by
      have hsq : t^2 ≤ t := by
        rw [sq]
        simpa using mul_le_mul_of_nonneg_left ht₁ ht
      exact add_le_add_left (mul_le_mul_of_nonneg_right hsq hl) _
    _ ≤ M := hcoef

end InverseScattering
