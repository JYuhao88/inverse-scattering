module

public import InverseScattering.ShellMatching

/-! # Identification of nonremovable sets of continued scattering fields -/

public section

open Filter Set Topology
set_option autoImplicit false

namespace InverseScattering

/-- Points of an excluded set where the exterior representative has no
finite limit when approached through its complement. -/
@[expose] def nonremovableValues {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (K : Set X) (u : X → Y) : Set X :=
  {x ∈ K | ¬ ∃ z, Tendsto u (𝓝[Kᶜ] x) (𝓝 z)}

/-- Agreement off two closed supports transfers a finite limit from the
second field at every point outside its excluded set. -/
theorem closure_nonremovableValues_subset {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {K L : Set X} {u v : X → Y}
    (hClosed : IsClosed L) (hCont : ContinuousOn v Lᶜ) (he : EqOn u v (Kᶜ ∩ Lᶜ)) :
    closure (nonremovableValues K u) ⊆ L := by
  apply closure_minimal _ hClosed
  rintro x ⟨_, hbad⟩
  by_contra hx
  have hL : Lᶜ ∈ 𝓝 x := hClosed.isOpen_compl.mem_nhds hx
  have heq : u =ᶠ[𝓝[Kᶜ] x] v := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds hL] with y hy hyl
    exact he ⟨hy, hyl⟩
  have hcv : ContinuousAt v x := hCont.continuousAt hL
  exact hbad ⟨v x, (hcv.tendsto.mono_left nhdsWithin_le_nhds).congr' heq.symm⟩

/-- A common plane-wave far field identifies the entire closed singular
support whenever nonremovable value singularities are dense in each support
and continuation off their union is connected. -/
theorem focalSupports_eq_of_same_farField
    {k R : ℝ} {K L : Set Space3} {u v incident : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hK : IsClosed K) (hL : IsClosed L)
    (hConn : IsPreconnected (Kᶜ ∩ Lᶜ)) (hTail : {x | R < ‖x‖} ⊆ Kᶜ ∩ Lᶜ)
    (hu : SolvesHelmholtzOn k u Kᶜ) (hv : SolvesHelmholtzOn k v Lᶜ)
    (huf : HasPhysicalFarField k (u - incident) a)
    (hvf : HasPhysicalFarField k (v - incident) a)
    (hSingK : K ⊆ closure (nonremovableValues K u))
    (hSingL : L ⊆ closure (nonremovableValues L v)) : K = L := by
  have he : EqOn u v (Kᶜ ∩ Lᶜ) :=
    eqOn_total_of_same_scattered_farField (incident := incident) hk hR (hK.isOpen_compl.inter hL.isOpen_compl)
      hConn hTail (hu.mono inter_subset_left) (hv.mono inter_subset_right)
      (fun x _ => by simp) (fun x _ => by simp) huf hvf
  exact Set.Subset.antisymm
    (hSingK.trans (closure_nonremovableValues_subset hL hv.continuousOn he))
    (hSingL.trans (closure_nonremovableValues_subset hK hu.continuousOn
      (by simpa only [inter_comm] using he.symm)))

end InverseScattering
