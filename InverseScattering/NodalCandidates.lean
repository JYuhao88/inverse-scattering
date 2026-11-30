module

public import InverseScattering.ShellMatching
public import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.Powerset
import Mathlib.Topology.Connected.Basic

/-! # Recovering a nodal obstacle from its bounded nonzero components -/

public section

open Set Bornology

set_option autoImplicit false

namespace InverseScattering

/-- The nonzero locus of the inner total field in its exterior. -/
@[expose] def exteriorNonzeroSet (Di : Set Space3) (u : Space3 → ℂ) : Set Space3 :=
  {x | x ∉ closure Di ∧ u x ≠ 0}

theorem isOpen_exteriorNonzeroSet {Di : Set Space3} {u : Space3 → ℂ}
    (hu : ContinuousOn u (closure Di)ᶜ) : IsOpen (exteriorNonzeroSet Di u) :=
  hu.isOpen_inter_preimage isClosed_closure.isOpen_compl isOpen_compl_singleton

/-- The nonzero locus of a sound-soft plane-wave total field is dense in its
connected exterior, by unique continuation and nonvanishing in the far zone. -/
theorem exterior_subset_closure_nonzeroSet_of_soundSoftPlaneWaveField
    {k R : ℝ} {d : UnitSphere3} {Di : Set Space3} {u s : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hConn : IsPreconnected (closure Di)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure Di)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u s a) :
    (closure Di)ᶜ ⊆ closure (exteriorNonzeroSet Di u) := by
  have hOpen : IsOpen (closure Di)ᶜ := isClosed_closure.isOpen_compl
  intro x hx
  refine mem_closure_iff.mpr fun W hW hxW => ?_
  obtain ⟨y, hy, hNonzero⟩ := exists_ne_zero_on_open_of_totalPlaneWave
    hk hOpen hConn hTail hu.equation hu.decomposition hu.farField
    (hW.inter hOpen) ⟨x, hxW, hx⟩ inter_subset_right
  exact ⟨y, hy.1, hy.2, hNonzero⟩

/-- A bounded regular-open candidate containing the inner obstacle. -/
abbrev NodalCandidate (Di : Set Space3) (u : Space3 → ℂ) :=
  {D : Set Space3 // interior (closure D) = D ∧ Di ⊆ D ∧ IsBounded D ∧
    ∀ x ∈ frontier D, u x = 0}

/-- A nonzero component meeting the candidate lies entirely inside it. -/
theorem nonzero_component_subset_nodalCandidate {Di : Set Space3} {u : Space3 → ℂ}
    (D : NodalCandidate Di u) {x : Space3} (hx : x ∈ exteriorNonzeroSet Di u)
    (hxD : x ∈ (D : Set Space3)) :
    connectedComponentIn (exteriorNonzeroSet Di u) x ⊆ (D : Set Space3) := by
  have hOpen : IsOpen (D : Set Space3) := D.property.1 ▸ isOpen_interior
  refine isPreconnected_connectedComponentIn.subset_of_closure_inter_subset hOpen
    ⟨x, mem_connectedComponentIn hx, hxD⟩ ?_
  rintro y ⟨hyCl, hyComponent⟩
  by_contra hyD
  have hyFrontier : y ∈ frontier (D : Set Space3) := by
    rw [hOpen.frontier_eq]
    exact ⟨hyCl, hyD⟩
  exact (connectedComponentIn_subset _ _ hyComponent).2 (D.property.2.2.2 y hyFrontier)

/-- Label a candidate by the indices of components contained in it. -/
@[expose] def nodalCandidateLabel {Di : Set Space3} {u : Space3 → ℂ} {n : ℕ}
    (C : Fin n → Set Space3) (D : NodalCandidate Di u) : Set (Fin n) :=
  {j | C j ⊆ (D : Set Space3)}

/-- The obstacle is the regular-open hull of the inner obstacle and the
components selected by its label. It suffices that the list covers the bounded
components of the exterior nonzero set. -/
theorem nodalCandidate_eq_regularOpenHull {Di : Set Space3} {u : Space3 → ℂ} {n : ℕ}
    (C : Fin n → Set Space3)
    (hCover : ∀ x ∈ exteriorNonzeroSet Di u,
      IsBounded (connectedComponentIn (exteriorNonzeroSet Di u) x) →
        ∃ j, C j = connectedComponentIn (exteriorNonzeroSet Di u) x)
    (hDense : (closure Di)ᶜ ⊆ closure (exteriorNonzeroSet Di u))
    (D : NodalCandidate Di u) :
    (D : Set Space3) = interior (closure (Di ∪ ⋃ j ∈ nodalCandidateLabel C D, C j)) := by
  have hOpen : IsOpen (D : Set Space3) := D.property.1 ▸ isOpen_interior
  have hCoverInside : exteriorNonzeroSet Di u ∩ (D : Set Space3) ⊆
      ⋃ j ∈ nodalCandidateLabel C D, C j := by
    rintro x ⟨hx, hxD⟩
    have hComponent := nonzero_component_subset_nodalCandidate D hx hxD
    obtain ⟨j, hj⟩ := hCover x hx (D.property.2.2.1.subset hComponent)
    refine mem_iUnion₂.mpr ⟨j, ?_, ?_⟩
    · change C j ⊆ (D : Set Space3)
      rwa [hj]
    · rw [hj]
      exact mem_connectedComponentIn hx
  have hHull : (D : Set Space3) ⊆ closure (Di ∪ ⋃ j ∈ nodalCandidateLabel C D, C j) := by
    intro x hxD
    by_cases hxDi : x ∈ closure Di
    · exact closure_mono (subset_union_left (s := Di)) hxDi
    · refine mem_closure_iff.mpr fun W hW hxW => ?_
      obtain ⟨y, hyW, hy⟩ := mem_closure_iff.mp (hDense hxDi) (W ∩ (D : Set Space3))
        (hW.inter hOpen) ⟨hxW, hxD⟩
      exact ⟨y, hyW.1, Or.inr (hCoverInside ⟨hy, hyW.2⟩)⟩
  refine subset_antisymm (hOpen.subset_interior_iff.mpr hHull) ?_
  rw [← D.property.1]
  refine interior_mono (closure_mono (union_subset D.property.2.1 ?_))
  intro x hx
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
  exact hj hxj

/-- Two different regular-open nodal candidates have different labels. -/
theorem nodalCandidateLabel_injective {Di : Set Space3} {u : Space3 → ℂ} {n : ℕ}
    (C : Fin n → Set Space3)
    (hCover : ∀ x ∈ exteriorNonzeroSet Di u,
      IsBounded (connectedComponentIn (exteriorNonzeroSet Di u) x) →
        ∃ j, C j = connectedComponentIn (exteriorNonzeroSet Di u) x)
    (hDense : (closure Di)ᶜ ⊆ closure (exteriorNonzeroSet Di u)) :
    Function.Injective (nodalCandidateLabel C : NodalCandidate Di u → Set (Fin n)) := by
  intro D₁ D₂ h
  apply Subtype.ext
  exact (nodalCandidate_eq_regularOpenHull C hCover hDense D₁).trans
    (by rw [h]; exact (nodalCandidate_eq_regularOpenHull C hCover hDense D₂).symm)

/-- If there are at most `n` bounded components, there are at most `2^n`
bounded regular-open nodal candidates. The finite list may repeat components. -/
theorem finite_nodalCandidates_of_component_list {Di : Set Space3} {u : Space3 → ℂ} {n : ℕ}
    (C : Fin n → Set Space3)
    (hCover : ∀ x ∈ exteriorNonzeroSet Di u,
      IsBounded (connectedComponentIn (exteriorNonzeroSet Di u) x) →
        ∃ j, C j = connectedComponentIn (exteriorNonzeroSet Di u) x)
    (hDense : (closure Di)ᶜ ⊆ closure (exteriorNonzeroSet Di u)) :
    Finite (NodalCandidate Di u) ∧ Nat.card (NodalCandidate Di u) ≤ 2 ^ n := by
  have hInj := nodalCandidateLabel_injective C hCover hDense
  exact ⟨Finite.of_injective (nodalCandidateLabel C) hInj, by
    simpa only [Nat.card_eq_fintype_card, Fintype.card_set, Fintype.card_fin] using
      Nat.card_le_card_of_injective (nodalCandidateLabel C) hInj⟩

/-- The empty label reconstructs the regular-open hull of the inner obstacle.
Excluding this domain removes one label from the count. For a regular-open
inner obstacle this bounds the number of distinct candidates by `2^n - 1`. -/
theorem finite_distinct_nodalCandidates_of_component_list {Di : Set Space3}
    {u : Space3 → ℂ} {n : ℕ} (C : Fin n → Set Space3)
    (hCover : ∀ x ∈ exteriorNonzeroSet Di u,
      IsBounded (connectedComponentIn (exteriorNonzeroSet Di u) x) →
        ∃ j, C j = connectedComponentIn (exteriorNonzeroSet Di u) x)
    (hDense : (closure Di)ᶜ ⊆ closure (exteriorNonzeroSet Di u)) :
    Nat.card {D : NodalCandidate Di u // (D : Set Space3) ≠ interior (closure Di)} < 2 ^ n := by
  classical
  let Distinct := {D : NodalCandidate Di u // (D : Set Space3) ≠ interior (closure Di)}
  let label : Distinct → Set (Fin n) := fun D => nodalCandidateLabel C D.val
  have hInj : Function.Injective label :=
    (nodalCandidateLabel_injective C hCover hDense).comp Subtype.val_injective
  have hMissing : (∅ : Set (Fin n)) ∉ range label := by
    rintro ⟨D, hD⟩
    apply D.property
    change nodalCandidateLabel C D.val = ∅ at hD
    simpa [hD] using nodalCandidate_eq_regularOpenHull C hCover hDense D.val
  let : Finite Distinct := Finite.of_injective label hInj
  let : Fintype Distinct := Fintype.ofFinite Distinct
  simpa only [Nat.card_eq_fintype_card, Fintype.card_set, Fintype.card_fin] using
    Fintype.card_lt_of_injective_of_notMem label hInj hMissing

/-- If every nonzero component of the fixed inner total field is unbounded,
one full far-field pattern determines that obstacle among all bounded
regular-open obstacles enclosing it, even when the boundaries touch. -/
theorem eq_of_enclosing_same_farField_of_unbounded_components
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hRegIn : interior (closure Di) = Di) (hRegOut : interior (closure Do) = Do)
    (hInclude : Di ⊆ Do) (hBound : IsBounded Do)
    (hConnIn : IsPreconnected (closure Di)ᶜ) (hConnOut : IsPreconnected (closure Do)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    (hUnbounded : ∀ x ∈ exteriorNonzeroSet Di u,
      ¬ IsBounded (connectedComponentIn (exteriorNonzeroSet Di u) x)) : Do = Di := by
  have hOpen := hRegOut ▸ isOpen_interior (s := closure Do)
  have hAccessible : frontier Do ⊆ closure (closure Do)ᶜ := by
    rw [closure_compl, hRegOut]
    exact fun _ hx => (hOpen.frontier_eq ▸ hx).2
  have hz := outer_zeroBoundary_of_same_farField hk hR hOpen hInclude
    hConnOut hTail hAccessible hu hv
  let D : NodalCandidate Di u := ⟨Do, hRegOut, hInclude, hBound, fun x hx => hz hx⟩
  have hDense := exterior_subset_closure_nonzeroSet_of_soundSoftPlaneWaveField hk hConnIn
    (hTail.trans (compl_subset_compl.mpr (closure_mono hInclude))) hu
  have hHull := nodalCandidate_eq_regularOpenHull (n := 0) (fun i => Fin.elim0 i)
    (fun x hx hb => False.elim (hUnbounded x hx hb)) hDense D
  simpa only [iUnion_of_empty, union_empty, hRegIn] using hHull

end InverseScattering
