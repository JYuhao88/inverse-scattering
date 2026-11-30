module

public import InverseScattering.ObstacleMembershipPacking
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Data.Fin.SuccPred

/-! # The open increments of a nested family of filled obstacle unions -/

public section

open Set MeasureTheory
open scoped ENNReal

set_option autoImplicit false

namespace InverseScattering

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

/-- The region acquired between two successive filled unions. -/
@[expose] def filledChamberIncrement (K : Fin (n + 1) → Set X) (i : Fin n) : Set X :=
  interior (K i.succ) \ K i.castSucc

/-- Only the two filled boundaries can contribute to the increment's boundary. -/
theorem frontier_filledChamberIncrement_subset (K : Fin (n + 1) → Set X) (i : Fin n) :
    frontier (filledChamberIncrement K i) ⊆ frontier (K i.succ) ∪ frontier (K i.castSucc) := by
  have h := frontier_inter_subset (interior (K i.succ)) (K i.castSucc)ᶜ
  rw [frontier_compl] at h
  exact h.trans (union_subset_union (inter_subset_left.trans frontier_interior_subset)
    inter_subset_right)

/-- A single continuous physical field whose value is zero on all filled
boundaries has zero data on each increment boundary, including irregular edges. -/
theorem eqOn_frontier_filledChamberIncrement {Y : Type*} (K : Fin (n + 1) → Set X)
    (u : X → Y) (z : Y) (h : ∀ j, EqOn u (fun _ => z) (frontier (K j))) (i : Fin n) :
    EqOn u (fun _ => z) (frontier (filledChamberIncrement K i)) := by
  intro x hx
  rcases frontier_filledChamberIncrement_subset K i hx with h₁ | h₀
  · exact h i.succ h₁
  · exact h i.castSucc h₀

/-- Open increments from different positions of an increasing chain are disjoint. -/
theorem pairwise_disjoint_filledChamberIncrement (K : Fin (n + 1) → Set X) (hK : Monotone K) :
    Pairwise fun i j => Disjoint (filledChamberIncrement K i) (filledChamberIncrement K j) := by
  have ordered (i j : Fin n) (hij : i < j) :
      Disjoint (filledChamberIncrement K i) (filledChamberIncrement K j) := by
    apply Set.disjoint_left.mpr
    intro x hi hj
    exact hj.2 (hK (Fin.succ_le_castSucc_iff.mpr hij) (interior_subset hi.1))
  intro i j hij
  rcases lt_or_gt_of_ne hij with h | h
  · exact ordered i j h
  · exact (ordered j i h).symm

/-- A uniform minimum chamber cost bounds the number of added obstacles.
The first filled body is explicitly excluded from the containing volume. -/
theorem card_mul_le_measure_filledChamberIncrements [MeasurableSpace X] [OpensMeasurableSpace X]
    (μ : Measure X) (K : Fin (n + 1) → Set X) (hK : Monotone K)
    (hClosed : ∀ i, IsClosed (K i)) (B : Set X) (hB : K (Fin.last n) ⊆ B)
    (v : ℝ≥0∞) (hCost : ∀ i, v ≤ μ (filledChamberIncrement K i)) :
    (n : ℝ≥0∞) * v ≤ μ (B \ K 0) := by
  have hsub (i : Fin n) : filledChamberIncrement K i ⊆ B \ K 0 := by
    intro x hx
    exact ⟨hB (hK (Fin.le_last _) (interior_subset hx.1)),
      fun hx₀ => hx.2 (hK (Fin.zero_le _) hx₀)⟩
  have hMeas (i : Fin n) : MeasurableSet (filledChamberIncrement K i) :=
    isOpen_interior.measurableSet.diff (hClosed i.castSucc).measurableSet
  simpa using card_mul_le_measure_of_disjoint_packing μ (filledChamberIncrement K)
    (B \ K 0) v hMeas (pairwise_disjoint_filledChamberIncrement K hK) hsub hCost

end InverseScattering
