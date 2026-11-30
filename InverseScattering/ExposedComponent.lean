module

public import Mathlib.Topology.Connected.LocallyConnected

/-! # A common exterior component with no exposed candidate boundary -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

private theorem closure_inter_subset_connectedComponentIn
    {X : Type*} [TopologicalSpace X] {U : Set X} {p : X} (hp : p ∈ U) :
    closure (connectedComponentIn U p) ∩ U ⊆ connectedComponentIn U p := by
  rintro x ⟨hxClosure, hxU⟩
  let G := connectedComponentIn U p
  have hPreconnected : IsPreconnected (insert x G) :=
    isPreconnected_connectedComponentIn.subset_closure
      (subset_insert x G) (insert_subset hxClosure subset_closure)
  have hpInsert : p ∈ insert x G := mem_insert_of_mem x (mem_connectedComponentIn hp)
  have hInsertU : insert x G ⊆ U := insert_subset hxU (connectedComponentIn_subset U p)
  exact hPreconnected.subset_connectedComponentIn hpInsert hInsertU (mem_insert x G)

/-- If the closure of the common exterior component reaches no candidate
frontier point inside the inner exterior, the component fills the inner
exterior. Openness and local connectedness make that component open. -/
theorem connectedComponentIn_eq_of_no_exposed_frontier
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]
    {Xi candidate : Set X} {p : X}
    (hXi : IsOpen Xi) (hConn : IsPreconnected Xi)
    (hp : p ∈ Xi ∩ (closure candidate)ᶜ)
    (hNo : ¬ (frontier candidate ∩ Xi ∩
      closure (connectedComponentIn (Xi ∩ (closure candidate)ᶜ) p)).Nonempty) :
    connectedComponentIn (Xi ∩ (closure candidate)ᶜ) p = Xi := by
  let U := Xi ∩ (closure candidate)ᶜ
  let G := connectedComponentIn U p
  have hSub : G ⊆ U := connectedComponentIn_subset U p
  have hOpen : IsOpen G := (hXi.inter isClosed_closure.isOpen_compl).connectedComponentIn
  have hClosure : closure G ⊆ (interior candidate)ᶜ :=
    closure_minimal
      (hSub.trans (inter_subset_right.trans
        (compl_subset_compl.mpr (interior_subset.trans subset_closure))))
      isOpen_interior.isClosed_compl
  have hClosedIn : closure G ∩ Xi ⊆ G := by
    rintro x ⟨hxClosure, hxXi⟩
    have hxExterior : x ∈ (closure candidate)ᶜ := by
      by_contra hx
      have hxCl : x ∈ closure candidate := by simpa using hx
      have hxFront : x ∈ frontier candidate := ⟨hxCl, hClosure hxClosure⟩
      exact hNo ⟨x, ⟨hxFront, hxXi⟩, hxClosure⟩
    exact closure_inter_subset_connectedComponentIn hp ⟨hxClosure, hxXi, hxExterior⟩
  exact (hSub.trans inter_subset_left).antisymm
    (hConn.subset_of_closure_inter_subset hOpen ⟨p, hp.1, mem_connectedComponentIn hp⟩ hClosedIn)

/-- An obstacle whose frontier has no exposed point against the selected
common exterior component is contained, with its closure, in the closed
inner obstacle. -/
theorem closure_candidate_subset_closure_inner_of_no_exposed_frontier
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]
    {inner candidate : Set X} {p : X}
    (hConn : IsPreconnected (closure inner)ᶜ)
    (hp : p ∈ (closure inner)ᶜ ∩ (closure candidate)ᶜ)
    (hNo : ¬ (frontier candidate ∩ (closure inner)ᶜ ∩
      closure (connectedComponentIn ((closure inner)ᶜ ∩ (closure candidate)ᶜ) p)).Nonempty) :
    closure candidate ⊆ closure inner := by
  have hEq := connectedComponentIn_eq_of_no_exposed_frontier
    isClosed_closure.isOpen_compl hConn hp hNo
  have hSub : (closure inner)ᶜ ⊆ (closure candidate)ᶜ := by
    rw [← hEq]
    exact (connectedComponentIn_subset _ _).trans inter_subset_right
  exact compl_subset_compl.mp hSub

end InverseScattering
