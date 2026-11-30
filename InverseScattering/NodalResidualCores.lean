module

public import Mathlib.Data.Set.SymmDiff
public import Mathlib.Topology.Connected.Basic

/-! # Approximate nodal candidates from connected high-value cores -/

public section

open Set
open scoped symmDiff

set_option autoImplicit false

namespace InverseScattering

/-- If each reference region outside the low-value set belongs to a
connected core avoiding the trial boundary, the trial set is approximated
by a union of reference regions. All disagreement is in the low-value set. -/
theorem exists_label_symmDiff_subset_low_of_connected_cores
    {X ι : Type*} [TopologicalSpace X] {trial base low : Set X}
    (hOpen : IsOpen trial) (hbase : base ⊆ trial)
    (region core : ι → Set X)
    (hcover : (trial \ base) \ low ⊆ ⋃ i, region i)
    (hcore : ∀ i, region i \ low ⊆ core i)
    (hconn : ∀ i, IsPreconnected (core i))
    (hfront : ∀ i, Disjoint (core i) (frontier trial)) :
    ∃ selected : Set ι, trial ∆ (base ∪ ⋃ i ∈ selected, region i) ⊆ low := by
  let selected : Set ι := {i | (core i ∩ trial).Nonempty}
  have hinside (i : ι) (hi : i ∈ selected) : core i ⊆ trial := by
    refine (hconn i).subset_of_closure_inter_subset hOpen hi ?_
    rintro x ⟨hcl, hx⟩
    by_contra hout
    exact Set.disjoint_left.mp (hfront i) hx (by rw [hOpen.frontier_eq]; exact ⟨hcl, hout⟩)
  refine ⟨selected, ?_⟩
  intro x hx
  by_contra hlow
  rcases Set.mem_symmDiff.mp hx with ⟨htrial, hout⟩ | ⟨hin, htrial⟩
  · have hnbase : x ∉ base := fun hb => hout (Or.inl hb)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover ⟨⟨htrial, hnbase⟩, hlow⟩)
    have hk := hcore i ⟨hi, hlow⟩
    exact hout (Or.inr (mem_iUnion₂.mpr ⟨i, ⟨x, hk, htrial⟩, hi⟩))
  · rcases hin with hmem | hmem
    · exact htrial (hbase hmem)
    · obtain ⟨i, hi, hregion⟩ := mem_iUnion₂.mp hmem
      exact htrial (hinside i hi (hcore i ⟨hregion, hlow⟩))

end InverseScattering
