module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Data.Set.Countable
public import Mathlib.Topology.Instances.Rat
import Mathlib.Data.Rat.Encodable

/-! # Countable exhaustion of exceptional frequency sets -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- If every band-and-collar frequency set is finite or contains an open
interval, their countable union is countable unless one member already
contains an interval. -/
theorem countable_frequency_union_or_member_interval
    {ι : Type*} [Countable ι] (pieces : ι → Set ℝ)
    (hpieces : ∀ i, (pieces i).Finite ∨ ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ pieces i) :
    (⋃ i, pieces i).Countable ∨ ∃ i, ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ pieces i := by
  by_cases hInterval : ∃ i, ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ pieces i
  · exact Or.inr hInterval
  · refine Or.inl (Set.countable_iUnion fun i => ?_)
    rcases hpieces i with hFinite | hPiece
    · exact hFinite.countable
    · exact False.elim (hInterval ⟨i, hPiece⟩)

/-- A frequency set with the finite-or-interval dichotomy is finite if all
rational frequencies are excluded. -/
theorem finite_frequency_set_of_avoids_rat
    {s : Set ℝ} (hPieces : s.Finite ∨ ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ s)
    (hRat : ∀ q : ℚ, (q : ℝ) ∉ s) : s.Finite := by
  rcases hPieces with hFinite | ⟨a, b, hab, hsub⟩
  · exact hFinite
  · obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
    exact False.elim (hRat q (hsub ⟨haq, hqb⟩))

/-- Residual exclusion at each rational frequency gives finite exceptions
on each band-and-collar piece and countably many exceptions in the full
exhaustion. The finite-or-interval dichotomy is an input for the pieces. -/
theorem eventually_residual_countable_exceptional_frequencies
    {A ι : Type*} [TopologicalSpace A] [Countable ι]
    (pieces : A → ι → Set ℝ)
    (hPieces : ∀ x i, (pieces x i).Finite ∨ ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ pieces x i)
    (hRat : ∀ q : ℚ, ∀ᶠ x in residual A, (q : ℝ) ∉ ⋃ i, pieces x i) :
    ∀ᶠ x in residual A, (∀ i, (pieces x i).Finite) ∧ (⋃ i, pieces x i).Countable := by
  filter_upwards [eventually_countable_forall.mpr hRat] with x hx
  have hFinite : ∀ i, (pieces x i).Finite := fun i =>
    finite_frequency_set_of_avoids_rat (hPieces x i)
      (fun q hq => hx q (mem_iUnion.mpr ⟨i, hq⟩))
  exact ⟨hFinite, Set.countable_iUnion fun i => (hFinite i).countable⟩

end InverseScattering
