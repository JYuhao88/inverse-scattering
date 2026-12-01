module

public import InverseScattering.FocalSupport

/-! # Identification of closed cuts with no two-sided Helmholtz extension -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- A point of the cut is nonremovable when no local Helmholtz solution
agrees with the given field on the entire complement of the cut in its
neighborhood. In particular this tests both sides of a disk when the
complement of the disk is locally disconnected. -/
@[expose] def nonremovableHelmholtzPatches (k : ℝ) (K : Set Space3)
    (u : Space3 → ℂ) : Set Space3 :=
  {x ∈ K | ¬ ∃ U : Set Space3, IsOpen U ∧ x ∈ U ∧
    ∃ w : Space3 → ℂ, SolvesHelmholtzOn k w U ∧ EqOn w u (U ∩ Kᶜ)}

/-- Nonremovability of a finite value implies nonremovability as a
local Helmholtz patch. -/
theorem nonremovableValues_subset_nonremovableHelmholtzPatches
    {k : ℝ} {K : Set Space3} {u : Space3 → ℂ} :
    nonremovableValues K u ⊆ nonremovableHelmholtzPatches k K u := by
  rintro x ⟨hx, hNoLimit⟩
  refine ⟨hx, ?_⟩
  rintro ⟨U, hU, hxU, w, hw, he⟩
  have hNear : w =ᶠ[𝓝[Kᶜ] x] u := by
    filter_upwards [mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hxU), self_mem_nhdsWithin] with y hy hK
    exact he ⟨hy, hK⟩
  exact hNoLimit ⟨w x, ((hw x hxU).1.continuousAt.tendsto.mono_left
    nhdsWithin_le_nhds).congr' hNear⟩

/-- Agreement on the common open complement transfers a Helmholtz patch
from the second field at every point off the second closed cut. -/
theorem closure_nonremovableHelmholtzPatches_subset
    {k : ℝ} {K L : Set Space3} {u v : Space3 → ℂ}
    (hL : IsClosed L) (hv : SolvesHelmholtzOn k v Lᶜ)
    (he : EqOn u v (Kᶜ ∩ Lᶜ)) :
    closure (nonremovableHelmholtzPatches k K u) ⊆ L := by
  apply closure_minimal _ hL
  rintro x ⟨_, hNoPatch⟩
  by_contra hx
  exact hNoPatch ⟨Lᶜ, hL.isOpen_compl, hx, v, hv,
    fun _ hy => (he ⟨hy.2, hy.1⟩).symm⟩

/-- A common far field identifies closed cuts when their nonremovable
Helmholtz points are dense in each cut and the common complement is
preconnected. No finite-value singularity is required. -/
theorem focalCuts_eq_of_same_farField
    {k R : ℝ} {K L : Set Space3} {u v incident : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hK : IsClosed K) (hL : IsClosed L)
    (hConn : IsPreconnected (Kᶜ ∩ Lᶜ)) (hTail : {x | R < ‖x‖} ⊆ Kᶜ ∩ Lᶜ)
    (hu : SolvesHelmholtzOn k u Kᶜ) (hv : SolvesHelmholtzOn k v Lᶜ)
    (huf : HasPhysicalFarField k (u - incident) a)
    (hvf : HasPhysicalFarField k (v - incident) a)
    (hSingK : K ⊆ closure (nonremovableHelmholtzPatches k K u))
    (hSingL : L ⊆ closure (nonremovableHelmholtzPatches k L v)) : K = L := by
  have he : EqOn u v (Kᶜ ∩ Lᶜ) :=
    eqOn_total_of_same_scattered_farField (incident := incident) hk hR
      (hK.isOpen_compl.inter hL.isOpen_compl) hConn hTail
      (hu.mono inter_subset_left) (hv.mono inter_subset_right)
      (fun x _ => by simp) (fun x _ => by simp) huf hvf
  exact Set.Subset.antisymm
    (hSingK.trans (closure_nonremovableHelmholtzPatches_subset hL hv he))
    (hSingL.trans (closure_nonremovableHelmholtzPatches_subset hK hu
      (by simpa only [inter_comm] using he.symm)))

private theorem continued_total_farField
    {k R : ℝ} {u u₀ s incident : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hR : 0 ≤ R) (hExt : EqOn u u₀ {x | R < ‖x‖})
    (hTotal : EqOn u₀ (incident + s) {x | R < ‖x‖})
    (hf : HasPhysicalFarField k s a) :
    HasPhysicalFarField k (u - incident) a := by
  apply (show HasFarField _ _ _ _ _ from hf).congr_field
  have hr : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
    tendsto_fst.eventually (eventually_gt_atTop R)
  filter_upwards [hr] with p hp
  have hx : p.1 • (p.2 : Space3) ∈ {x : Space3 | R < ‖x‖} := by
    simpa only [mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2]
      using hp
  simp only [Pi.sub_apply, hExt hx, hTotal hx, Pi.add_apply,
    add_sub_cancel_left]

/-- The two continued fields inherit the far-field hypothesis from actual
sound-soft plane-wave solutions. Agreement with each physical total is
needed only on the common radial tail. -/
theorem focalCuts_eq_of_same_soundSoft_farField
    {k R : ℝ} {d : UnitSphere3} {D₁ D₂ K L : Set Space3}
    {u v u₀ v₀ s₁ s₂ : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hK : IsClosed K) (hL : IsClosed L)
    (hConn : IsPreconnected (Kᶜ ∩ Lᶜ))
    (hTail : {x | R < ‖x‖} ⊆ Kᶜ ∩ Lᶜ)
    (hTail₁ : {x | R < ‖x‖} ⊆ (closure D₁)ᶜ)
    (hTail₂ : {x | R < ‖x‖} ⊆ (closure D₂)ᶜ)
    (hu : SolvesHelmholtzOn k u Kᶜ) (hv : SolvesHelmholtzOn k v Lᶜ)
    (hu₀ : SoundSoftPlaneWaveField k d D₁ u₀ s₁ a)
    (hv₀ : SoundSoftPlaneWaveField k d D₂ v₀ s₂ a)
    (hExt₁ : EqOn u u₀ {x | R < ‖x‖}) (hExt₂ : EqOn v v₀ {x | R < ‖x‖})
    (hSingK : K ⊆ closure (nonremovableHelmholtzPatches k K u))
    (hSingL : L ⊆ closure (nonremovableHelmholtzPatches k L v)) : K = L :=
  focalCuts_eq_of_same_farField hk hR hK hL hConn hTail hu hv
    (continued_total_farField hR hExt₁ (hu₀.decomposition.mono hTail₁) hu₀.farField)
    (continued_total_farField hR hExt₂ (hv₀.decomposition.mono hTail₂) hv₀.farField)
    hSingK hSingL

end InverseScattering
