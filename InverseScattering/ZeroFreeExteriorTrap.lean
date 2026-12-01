module

public import InverseScattering.BarrierEnclosure
public import InverseScattering.CommonExteriorChamber

/-! # A zero-free exterior confines every equal-data comparison -/

public section

open Set MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- If the actual total field is zero-free throughout the connected complement
of a bounded enclosing set, all equal-data comparison closures lie in that
set. No comparison size, common exterior connectedness, or enclosure wall
regularity is used. -/
theorem closure_subset_enclosure_of_same_farField_of_zero_free_exterior
    {k : ℝ} {d : UnitSphere3} {D C K : Set Space3}
    {u v su sv : Space3 → ℂ} {amp : UnitSphere3 → ℂ}
    (hk : 0 < k) (hC : IsOpen C) (hBoundK : Bornology.IsBounded K)
    (hBoundC : Bornology.IsBounded (closure C))
    (hDK : closure D ⊆ K) (hConnK : IsPreconnected Kᶜ)
    (hFree : ∀ x ∈ Kᶜ, u x ≠ 0)
    (hu : SoundSoftPlaneWaveField k d D u su amp)
    (hv : SoundSoftPlaneWaveField k d C v sv amp) :
    closure C ⊆ K := by
  obtain ⟨r, hr⟩ := (hBoundK.union hBoundC).subset_closedBall (0 : Space3)
  let R := max r 0
  have hR : 0 ≤ R := le_max_right _ _
  let Tail : Set Space3 := {x | R < ‖x‖}
  let U : Set Space3 := (closure D)ᶜ ∩ (closure C)ᶜ
  have hTailBoth : Tail ⊆ Kᶜ ∩ (closure C)ᶜ := by
    intro x hx
    have hxr : R < ‖x‖ := hx
    have hxUnion : x ∉ K ∪ closure C := by
      intro hUnion
      have h := hr hUnion
      rw [Metric.mem_closedBall, dist_zero_right] at h
      exact (h.trans (le_max_left r 0)).not_gt hxr
    exact ⟨fun h => hxUnion (Or.inl h), fun h => hxUnion (Or.inr h)⟩
  have hTconn : IsPreconnected Tail := by
    have hEq : Tail = (Metric.closedBall (0 : Space3) R)ᶜ := by
      ext x
      simp [Tail, Metric.mem_closedBall, dist_zero_right]
    rw [hEq]
    exact isPreconnected_compl_of_bounded_convex Metric.isBounded_closedBall
      (convex_closedBall _ _)
  have hKU : Kᶜ ⊆ (closure D)ᶜ := compl_subset_compl.mpr hDK
  have hTU : Tail ⊆ U := fun _ hx => ⟨hKU (hTailBoth hx).1, (hTailBoth hx).2⟩
  obtain ⟨base, hBase⟩ := exists_norm_eq Space3 (c := R + 1) (by linarith)
  have hb : base ∈ Tail := by change R < ‖base‖; rw [hBase]; linarith
  have hTG := hTconn.subset_connectedComponentIn hb hTU
  have hKG : Kᶜ ⊆ connectedComponentIn U base :=
    zeroFree_subset_commonExterior_of_same_farField hk hR hC (hTU hb) hTG hu hv
      hConnK hKU ⟨base, (hTailBoth hb).1, hTG hb⟩ hFree
  exact compl_subset_compl.mp
    (hKG.trans ((connectedComponentIn_subset U base).trans inter_subset_right))

/-- The confinement criterion combines with any certified Dirichlet energy gap
on an enclosing set, including a network with a multidirectional gap. -/
theorem eq_of_same_farField_of_zero_free_exterior_and_energy_gap
    {k gap : ℝ} {d : UnitSphere3} {D C K S : Set Space3}
    {u v su sv : Space3 → ℂ} {amp : UnitSphere3 → ℂ}
    (hk : 0 < k) (hD : interior (closure D) = D) (hC : interior (closure C) = C)
    (hConnD : IsPreconnected (closure D)ᶜ) (hConnC : IsPreconnected (closure C)ᶜ)
    (hBoundK : Bornology.IsBounded K) (hBoundC : Bornology.IsBounded (closure C))
    (hDK : closure D ⊆ K) (hConnK : IsPreconnected Kᶜ)
    (hFree : ∀ x ∈ Kᶜ, u x ≠ 0)
    (hu : SoundSoftPlaneWaveField k d D u su amp)
    (hv : SoundSoftPlaneWaveField k d C v sv amp)
    (hS : MeasurableSet S) (hKS : K ⊆ S) (hGap : k ^ 2 < gap)
    (hEnergy : ∀ φ : Space3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ S →
      gap * (∫ x in S, φ x ^ 2) ≤
        ∫ x in S, ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2) :
    D = C := by
  have hCK := closure_subset_enclosure_of_same_farField_of_zero_free_exterior
    hk (hC ▸ isOpen_interior) hBoundK hBoundC hDK hConnK hFree hu hv
  exact eq_obstacles_of_same_farField_of_enclosingSet_energy_gap
    hk hD hC hConnD hConnC hBoundK hConnK hDK hCK hu hv hS hKS hGap hEnergy

end InverseScattering
