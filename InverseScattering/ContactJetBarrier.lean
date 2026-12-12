module

public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Continuation with a compact space of lifts

The base can be the parameter interval of one escape path. The fiber retains
the axial variable and the value of the branch at the interior anchor.
Analytic preparation, the ceiling bound, and jet continuity supply the inputs.
-/

public section
set_option autoImplicit false
open Set Module

namespace InverseScattering

/-- After factoring off a common vanishing jet, products need only
multipliers through degree n-1. Both summands use the same smaller space. -/
theorem contactJet_rank {K A B : Type*} [Field K]
    [AddCommGroup A] [Module K A] [Module.Finite K A]
    [AddCommGroup B] [Module K B] [Module.Finite K B]
    (M : (A × A) →ₗ[K] A) (L : B →ₗ[K] A)
    (factor : ∀ p q : A, ∃ r s : B, M (p,q) = L r + L s) :
    finrank K (LinearMap.range M) ≤ finrank K B := by
  have hle : LinearMap.range M ≤ LinearMap.range L := by
    rintro _ ⟨⟨p,q⟩,rfl⟩
    obtain ⟨r,s,h⟩ := factor p q
    exact ⟨r+s, (map_add L r s).trans h.symm⟩
  exact (Submodule.finrank_mono hle).trans L.finrank_range_le

/-- If a vertical factor blocks openness, it must already produce a contact.
In the other case a limit of active lifts must leave the safe charts.
No continuous selection from the fiber is required. -/
theorem contactJet_forced {X Y : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    [TopologicalSpace Y] [CompactSpace Y]
    (active contact : Set (X × Y)) (test : ℕ → Set (X × Y))
    (seed : active.Nonempty) (escape : ∃ x, x ∉ Prod.fst '' active)
    (hop : IsOpen (Prod.fst '' active) ∨ (contact ∩ ⋂ n, test n).Nonempty)
    (hlim : closure active ⊆ active ∪ contact)
    (hcl : ∀ n, IsClosed (test n)) (hr : ∀ n, active ⊆ test n) :
    (contact ∩ ⋂ n, test n).Nonempty := by
  rcases hop with hopen | done
  · by_contra h
    have ha : IsClosed active := by
      apply isClosed_of_closure_subset
      intro p hp
      rcases hlim hp with h₁ | h₂
      · exact h₁
      · exact (h ⟨p, h₂, mem_iInter.mpr fun n => closure_minimal (hr n) (hcl n) hp⟩).elim
    have both : IsClopen (Prod.fst '' active) :=
      ⟨isClosedMap_fst_of_compactSpace _ ha, hopen⟩
    obtain ⟨x,hx⟩ := escape
    exact hx (by rw [both.eq_univ (seed.image Prod.fst)]; exact mem_univ x)
  · exact done

/-- When no contact passes all tests, one finite truncation works uniformly
on any compact set of candidate lifts, even for a continuum of paths. -/
theorem contactJet_finite {X : Type*} [TopologicalSpace X] (C : Set X)
    (hc : IsCompact C) (test : ℕ → Set X) (hcl : ∀ n, IsClosed (test n))
    (h : ∀ x ∈ C, ∃ n, x ∉ test n) :
    ∃ N, ∀ x ∈ C, ∃ n ≤ N, x ∉ test n := by
  let T (N : ℕ) := ⋂ n ≤ N, test n
  have hclosed : ∀ N, IsClosed (T N) := fun _ =>
    isClosed_iInter fun n => isClosed_iInter fun _ => hcl n
  have hd : Disjoint C (⋂ N, T N) := by
    apply disjoint_left.mpr
    intro x hx hx'
    obtain ⟨n,hn⟩ := h x hx
    exact hn (mem_iInter₂.mp (mem_iInter.mp hx' n) n le_rfl)
  have hanti : Antitone T := by
    intro i j hij x hx
    exact mem_iInter₂.mpr fun n hn => mem_iInter₂.mp hx n (hn.trans hij)
  obtain ⟨N,hN⟩ := hc.elim_directed_family_closed T hclosed hd hanti.directed_ge
  refine ⟨N, fun x hx => ?_⟩
  by_contra he
  apply disjoint_left.mp hN hx
  exact mem_iInter₂.mpr fun n hn => Classical.byContradiction fun hn' => he ⟨n,hn,hn'⟩

end InverseScattering
