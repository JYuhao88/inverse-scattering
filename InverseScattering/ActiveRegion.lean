module

public import InverseScattering.WallAccess

/-! # Components accessible to a connected realization

The pressure argument that forces occupancy of a region is separate from
the topological obstruction below. The scattering input is WallAccess.
-/

public section
open Set Bornology
set_option autoImplicit false
namespace InverseScattering

/-- For any index set of probes, if the probes distinguish different
components after the barrier is removed, they already distinguish different
components of the material. No boundary regularity of the barrier is needed. -/
theorem component_injection_of_barrier {X : Type*} [TopologicalSpace X] {C B : Set X}
    {ι : Type*} {x : ι → X} (hCB : C ⊆ B) (hx : ∀ i, x i ∈ C)
    (hs : Function.Injective (fun i => connectedComponentIn B (x i))) :
    Function.Injective (fun i => connectedComponentIn C (x i)) := by
  intro i j heq
  change connectedComponentIn C (x i) = connectedComponentIn C (x j) at heq
  have hj : x j ∈ connectedComponentIn C (x i) := by
    rw [heq]
    exact mem_connectedComponentIn (hx j)
  have hj' : x j ∈ connectedComponentIn B (x i) :=
    (isPreconnected_connectedComponentIn.subset_connectedComponentIn
      (mem_connectedComponentIn (hx i)) ((connectedComponentIn_subset C (x i)).trans hCB)) hj
  exact hs (connectedComponentIn_eq hj')

/-- An entire connected realization lies in just one open region outside
the closure of any unbounded connected part of the reference nonzero set. -/
theorem same_farField_one_region
    {k : ℝ} {d : UnitSphere3} {D C A : Set Space3} {x : Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hC : IsOpen C) (hBD : IsBounded D) (hBC : IsBounded C)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hA : IsPreconnected A) (hN : A ⊆ exteriorNonzeroSet D u) (hFar : ¬ IsBounded A)
    (hc : IsPreconnected C) (hx : x ∈ C) :
    C ⊆ connectedComponentIn (closure A)ᶜ x := by
  have h := closure_zeroFree_subset_compl_of_same_farField hk hC hBD hBC hu hv hA hN hFar
  exact hc.subset_connectedComponentIn hx (fun _ hy hz => h hz hy)

end InverseScattering
