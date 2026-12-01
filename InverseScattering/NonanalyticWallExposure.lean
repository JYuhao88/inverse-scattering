module

public import InverseScattering.ExposedBoundary

/-! # From exposed sound-soft wall patches to inclusion -/

public section

open Set
set_option autoImplicit false

namespace InverseScattering

/-- An exposed reference wall point outside the comparison closure has a whole
local reference wall patch on which the comparison total field vanishes. -/
theorem exists_zero_patch_of_exposed_reference_wall
    {k : ℝ} {d : UnitSphere3} {D C : Set Space3} {base p : Space3}
    {u v su sv : Space3 → ℂ} {a b : UnitSphere3 → ℂ}
    (hD : IsOpen D) (hCharts : HasConnectedExteriorCharts D)
    (hAccess : frontier D ⊆ closure (closure D)ᶜ)
    (hu : SoundSoftPlaneWaveField k d D u su a)
    (hv : SoundSoftPlaneWaveField k d C v sv b)
    (he : EqOn v u (connectedComponentIn ((closure C)ᶜ ∩ (closure D)ᶜ) base))
    (hpD : p ∈ frontier D) (hpC : p ∈ (closure C)ᶜ)
    (hpG : p ∈ closure (connectedComponentIn ((closure C)ᶜ ∩ (closure D)ᶜ) base)) :
    ∃ W : Set Space3, IsOpen W ∧ p ∈ W ∧ W ⊆ (closure C)ᶜ ∧
      EqOn v 0 (frontier D ∩ W) := by
  let U := (closure C)ᶜ ∩ (closure D)ᶜ
  let G := connectedComponentIn U base
  have hG : G ⊆ U := connectedComponentIn_subset _ _
  obtain ⟨W, hW, hpW, hWC, hConn⟩ :=
    hCharts p hpD (closure C)ᶜ isClosed_closure.isOpen_compl hpC
  obtain ⟨z, hzW, hzG⟩ := mem_closure_iff.mp hpG W hW hpW
  have hFlank : W ∩ (closure D)ᶜ ⊆ G := by
    change _ ⊆ connectedComponentIn U base
    rw [connectedComponentIn_eq hzG]
    exact hConn.subset_connectedComponentIn ⟨hzW, (hG hzG).2⟩
      (inter_subset_inter hWC Subset.rfl)
  refine ⟨W, hW, hpW, hWC, ?_⟩
  intro q hq
  have hqG : q ∈ closure G := by
    apply closure_mono hFlank
    rw [inter_comm]
    exact hW.closure_inter ⟨hAccess hq.1, hq.2⟩
  exact eq_zero_on_exposed_boundary hD hG hv hu he ⟨hq.1, hWC hq.2, hqG⟩

/-- In a matching pair the reference is contained in the comparison solid if
its walls admit no local nodal patch of the comparison total field. For a
nowhere-real-analytic smooth reference wall this premise is the analytic
graph step (Malgrange), which is supplied to this theorem. -/
theorem subset_of_same_farField_of_no_local_nodal_patch
    {k R : ℝ} {d : UnitSphere3} {D C : Set Space3} {base : Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hD : IsOpen D)
    (hRegC : interior (closure C) = C) (hConn : IsPreconnected (closure C)ᶜ)
    (hb : base ∈ (closure C)ᶜ ∩ (closure D)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ connectedComponentIn ((closure C)ᶜ ∩ (closure D)ᶜ) base)
    (hCharts : HasConnectedExteriorCharts D)
    (hAccess : frontier D ⊆ closure (closure D)ᶜ)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hNoPatch : ∀ p ∈ frontier D, ∀ W : Set Space3, IsOpen W → p ∈ W →
      W ⊆ (closure C)ᶜ → ¬ EqOn v 0 (frontier D ∩ W)) :
    D ⊆ C := by
  let U := (closure C)ᶜ ∩ (closure D)ᶜ
  let G := connectedComponentIn U base
  have hG : G ⊆ U := connectedComponentIn_subset _ _
  have hOpen : IsOpen G :=
    (isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl).connectedComponentIn
  have he := eqOn_total_of_same_scattered_farField hk hR hOpen
    isPreconnected_connectedComponentIn hTail (hv.equation.mono (hG.trans inter_subset_left))
    (hu.equation.mono (hG.trans inter_subset_right)) (hv.decomposition.mono
      (hG.trans inter_subset_left)) (hu.decomposition.mono (hG.trans inter_subset_right))
    hv.farField hu.farField
  have hClos : closure D ⊆ closure C := by
    apply closure_candidate_subset_closure_inner_of_no_exposed_frontier hConn hb
    rintro ⟨p, ⟨hpD, hpC⟩, hpG⟩
    obtain ⟨W, hW, hpW, hWC, hz⟩ :=
      exists_zero_patch_of_exposed_reference_wall hD hCharts hAccess hu hv he hpD hpC hpG
    exact hNoPatch p hpD W hW hpW hWC hz
  rw [← hRegC]
  exact (hD.subset_interior_iff.mpr subset_closure).trans (interior_mono hClos)

end InverseScattering
