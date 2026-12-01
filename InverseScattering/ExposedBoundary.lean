module

public import InverseScattering.ExposedComponent
public import InverseScattering.ShellMatching
import Mathlib.Topology.Connected.Clopen

/-! # Exposed boundary points and a zero-free exterior collar -/

public section

open Set Filter Topology
set_option autoImplicit false

namespace InverseScattering

/-- Smaller open charts with connected exterior flank, as supplied by a local
smooth boundary graph. The open neighborhood can be chosen inside any given one. -/
@[expose] def HasConnectedExteriorCharts (D : Set Space3) : Prop :=
  ∀ x ∈ frontier D, ∀ V : Set Space3, IsOpen V → x ∈ V →
    ∃ W : Set Space3, IsOpen W ∧ x ∈ W ∧ W ⊆ V ∧ IsPreconnected (W ∩ (closure D)ᶜ)

/-- The reference field vanishes on every candidate wall point reached from
the chosen common exterior component where the reference field is defined. -/
theorem eq_zero_on_exposed_boundary {k : ℝ} {d : UnitSphere3} {D C G : Set Space3}
    {u v su sv : Space3 → ℂ} {a b : UnitSphere3 → ℂ}
    (hC : IsOpen C) (hG : G ⊆ (closure D)ᶜ ∩ (closure C)ᶜ)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv b)
    (he : EqOn u v G) :
    EqOn u 0 (frontier C ∩ ((closure D)ᶜ ∩ closure G)) := by
  intro x hx
  have hIn : x ∈ Cᶜ := (hC.frontier_eq ▸ hx.1).2
  have hLeft := (hu.equation x hx.2.1).1.continuousAt.continuousWithinAt (s := G)
  have hRight := (hv.continuousUpTo x hIn).mono
    ((hG.trans inter_subset_right).trans (compl_subset_compl.mpr subset_closure))
  have : (𝓝[G] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hx.2.2
  exact (tendsto_nhds_unique_of_eventuallyEq hLeft hRight
    (he.eventuallyEq_of_mem self_mem_nhdsWithin)).trans (hv.zeroBoundary hx.1)

/-- Away from an exceptional set on the reference wall, exterior nonvanishing
makes the exposed set relatively closed. Connected exterior charts make it
relatively open, so it fills the punctured candidate wall if it meets it. -/
theorem punctured_frontier_subset_exposed_of_zero_free_collar
    {D C W Z : Set Space3} {base : Space3} {u : Space3 → ℂ}
    (hD : IsOpen D) (hΓ : IsPreconnected (frontier C \ Z))
    (hCharts : HasConnectedExteriorCharts C)
    (hAccess : frontier C ⊆ closure (closure C)ᶜ)
    (hW : IsOpen W) (hCover : frontier D \ Z ⊆ W)
    (hFree : ∀ x ∈ W ∩ (closure D)ᶜ, u x ≠ 0)
    (hZero : EqOn u 0 (frontier C ∩ ((closure D)ᶜ ∩ closure
      (connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) base))))
    (hNe : ((frontier C \ Z) ∩ ((closure D)ᶜ ∩ closure
      (connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) base))).Nonempty) :
    frontier C \ Z ⊆ (closure D)ᶜ ∩ closure
      (connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) base) := by
  let X := (closure D)ᶜ
  let Y := (closure C)ᶜ
  let G := connectedComponentIn (X ∩ Y) base
  let A := frontier C ∩ (X ∩ closure G)
  have hX : IsOpen X := isClosed_closure.isOpen_compl
  have hG : G ⊆ X ∩ Y := connectedComponentIn_subset _ _
  have hAW : A ⊆ Wᶜ := fun x hx hw => hFree x ⟨hw, hx.2.1⟩ (hZero hx)
  let T := frontier C \ Z
  have hClosed : IsClosed ((↑) ⁻¹' A : Set T) := by
    apply closure_subset_iff_isClosed.mp
    intro x hx
    have hxA : (x : Space3) ∈ closure A :=
      closure_minimal (s := ((↑) ⁻¹' A : Set T)) (preimage_mono subset_closure)
        (isClosed_closure.preimage continuous_subtype_val) hx
    have hΓx := x.property.1
    have hgx := closure_minimal (s := A) (inter_subset_right.trans inter_subset_right) isClosed_closure hxA
    have hnw := closure_minimal hAW hW.isClosed_compl hxA
    have hNotIn : (x : Space3) ∈ Dᶜ := closure_minimal (s := A)
      ((inter_subset_right.trans inter_subset_left).trans (compl_subset_compl.mpr subset_closure))
        hD.isClosed_compl hxA
    refine ⟨hΓx, ?_, hgx⟩
    intro hc
    exact hnw (hCover ⟨hD.frontier_eq.symm ▸ ⟨hc, hNotIn⟩, x.property.2⟩)
  have hOpen : IsOpen ((↑) ⁻¹' A : Set T) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨N, hN, hxN, hNX, hConn⟩ := hCharts x x.property.1 X hX hx.2.1
    obtain ⟨z, hzN, hzG⟩ := mem_closure_iff.mp hx.2.2 N hN hxN
    have hFlank : N ∩ Y ⊆ G := by
      change _ ⊆ connectedComponentIn (X ∩ Y) base
      rw [connectedComponentIn_eq hzG]
      exact hConn.subset_connectedComponentIn ⟨hzN, (hG hzG).2⟩
        (inter_subset_inter hNX Subset.rfl)
    apply Filter.mem_of_superset ((hN.preimage continuous_subtype_val).mem_nhds hxN)
    intro y hy
    refine ⟨y.property.1, hNX hy, closure_mono hFlank ?_⟩
    rw [inter_comm]
    exact hN.closure_inter ⟨hAccess y.property.1, hy⟩
  let : PreconnectedSpace T := isPreconnected_iff_preconnectedSpace.mp hΓ
  obtain ⟨x, hx⟩ := hNe
  have hAll := isPreconnected_univ.subset_isClopen
    (show IsClopen ((↑) ⁻¹' A : Set T) from
      ⟨hClosed, hOpen⟩)
    (show (univ ∩ ((↑) ⁻¹' A : Set T)).Nonempty from ⟨⟨x, hx.1⟩, mem_univ _, hx.1.1, hx.2⟩)
  exact fun y hy => (show y ∈ A from hAll (mem_univ (⟨y, hy⟩ : T))).2

/-- From the same physical far field, an exposed candidate wall either never
enters the reference exterior, forcing inclusion, or its regular portion
lies outside. The exceptional set may be removed when the remaining
candidate wall is connected. -/
theorem containment_or_exterior_of_same_farField_of_wall_collar
    {k R : ℝ} {d : UnitSphere3} {D C W Z : Set Space3} {base : Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hD : IsOpen D) (hC : IsOpen C)
    (hConn : IsPreconnected (closure D)ᶜ) (hb : base ∈ (closure D)ᶜ ∩ (closure C)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) base)
    (hΓ : IsPreconnected (frontier C \ Z)) (hZ : Z ⊆ frontier D)
    (hCharts : HasConnectedExteriorCharts C) (hAccess : frontier C ⊆ closure (closure C)ᶜ)
    (hW : IsOpen W) (hCover : frontier D \ Z ⊆ W)
    (hFree : ∀ x ∈ W ∩ (closure D)ᶜ, u x ≠ 0)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a) :
    closure C ⊆ closure D ∨ frontier C \ Z ⊆ (closure D)ᶜ := by
  let G := connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) base
  have hG : G ⊆ (closure D)ᶜ ∩ (closure C)ᶜ := connectedComponentIn_subset _ _
  by_cases hNe : (frontier C ∩ (closure D)ᶜ ∩ closure G).Nonempty
  · have he := eqOn_total_of_same_scattered_farField hk hR
      ((isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl).connectedComponentIn)
      isPreconnected_connectedComponentIn hTail (hu.equation.mono (hG.trans inter_subset_left))
      (hv.equation.mono (hG.trans inter_subset_right)) (hu.decomposition.mono (hG.trans inter_subset_left))
      (hv.decomposition.mono (hG.trans inter_subset_right)) hu.farField hv.farField
    have hz := eq_zero_on_exposed_boundary hC hG hu hv he
    obtain ⟨p, hp, hpG⟩ := hNe
    have hpZ : p ∉ Z := fun h => hp.2 (frontier_subset_closure (hZ h))
    exact Or.inr ((punctured_frontier_subset_exposed_of_zero_free_collar hD hΓ hCharts hAccess
      hW hCover hFree hz ⟨p, ⟨hp.1, hpZ⟩, hp.2, hpG⟩).trans inter_subset_left)
  · exact Or.inl (closure_candidate_subset_closure_inner_of_no_exposed_frontier hConn hb hNe)

end InverseScattering
