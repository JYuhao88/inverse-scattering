module

public import InverseScattering.BarrierEnclosure
public import InverseScattering.CommonExteriorChamber
public import InverseScattering.NodalCandidates

/-! # Access to the wall through the unbounded nonzero locus

Only the wall needs to be approached from infinity. Bounded components of
the nonzero locus are allowed. The access assumption concerns one physical
field at a time and makes no reference to a comparison obstacle.
-/

public section

open Set Bornology

set_option autoImplicit false

namespace InverseScattering

/-- Every wall point can be approximated by exterior points in unbounded
components of the nonzero locus of the total field. -/
@[expose] def HasZeroFreeWallAccess (D : Set Space3) (u : Space3 → ℂ) : Prop :=
  frontier D ⊆ closure {x ∈ exteriorNonzeroSet D u |
    ¬ IsBounded (connectedComponentIn (exteriorNonzeroSet D u) x)}

/-- One unbounded preconnected zero-free witness whose closure reaches the
whole wall suffices. Its shape and its distance to the wall are unrestricted. -/
theorem hasZeroFreeWallAccess_of_preconnected
    {D K : Set Space3} {u : Space3 → ℂ}
    (hK : IsPreconnected K) (hExt : K ⊆ (closure D)ᶜ)
    (hFree : ∀ x ∈ K, u x ≠ 0) (hFar : ¬ IsBounded K)
    (hWall : frontier D ⊆ closure K) : HasZeroFreeWallAccess D u := by
  have hN : K ⊆ exteriorNonzeroSet D u := fun x hx => ⟨hExt hx, hFree x hx⟩
  refine hWall.trans (closure_mono ?_)
  exact fun _ hx => ⟨hN hx, fun hb => hFar (hb.subset (hK.subset_connectedComponentIn hx hN))⟩

/-- A zero-free reference component reaching infinity cannot enter a
comparison solid with the same physical far field. Only the unbounded
common exterior component is used for continuation. -/
theorem closure_zeroFree_subset_compl_of_same_farField
    {k : ℝ} {d : UnitSphere3} {D C K : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hC : IsOpen C) (hBD : IsBounded D) (hBC : IsBounded C)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hK : IsPreconnected K) (hN : K ⊆ exteriorNonzeroSet D u) (hFar : ¬ IsBounded K) :
    closure K ⊆ Cᶜ := by
  obtain ⟨r, hr⟩ := (hBD.closure.union hBC.closure).subset_closedBall (0 : Space3)
  let R := max r 0
  let T : Set Space3 := {x | R < ‖x‖}
  let U := (closure D)ᶜ ∩ (closure C)ᶜ
  have hEq : T = (Metric.closedBall (0 : Space3) R)ᶜ := by
    ext x
    simp [T, Metric.mem_closedBall, dist_zero_right]
  have hTU : T ⊆ U := by
    unfold U
    rw [hEq, ← compl_union]
    exact compl_subset_compl.mpr (hr.trans (Metric.closedBall_subset_closedBall (le_max_left r 0)))
  have hT : IsPreconnected T := hEq.symm ▸
    isPreconnected_compl_of_bounded_convex Metric.isBounded_closedBall (convex_closedBall _ _)
  have hKT : (K ∩ T).Nonempty := by
    rw [hEq]
    by_contra h
    have hSub : K ⊆ Metric.closedBall (0 : Space3) R := by
      intro x hx
      by_contra hxOut
      exact h ⟨x, hx, hxOut⟩
    exact hFar (Metric.isBounded_closedBall.subset hSub)
  obtain ⟨base, hbK, hbT⟩ := hKT
  have hTG := hT.subset_connectedComponentIn hbT hTU
  have hKG : K ⊆ connectedComponentIn U base :=
    zeroFree_subset_commonExterior_of_same_farField hk (le_max_right r 0) hC (hTU hbT) hTG
      hu hv hK (fun _ hx => (hN hx).1) ⟨base, hbK, hTG hbT⟩ (fun _ hx => (hN hx).2)
  apply closure_minimal _ hC.isClosed_compl
  exact hKG.trans ((connectedComponentIn_subset U base).trans
    (inter_subset_right.trans (compl_subset_compl.mpr subset_closure)))

/-- Even without access, overlap or connectedness hypotheses, any nonzero
reference exterior point inside the comparison solid belongs to a bounded
component. This does not assert that the component is contained in the solid. -/
theorem bounded_nonzero_component_of_mem_of_same_farField
    {k : ℝ} {d : UnitSphere3} {D C : Set Space3} {x : Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hC : IsOpen C) (hBD : IsBounded D) (hBC : IsBounded C)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hx : x ∈ exteriorNonzeroSet D u) (hxC : x ∈ C) :
    IsBounded (connectedComponentIn (exteriorNonzeroSet D u) x) := by
  by_contra hFar
  exact closure_zeroFree_subset_compl_of_same_farField hk hC hBD hBC hu hv
    isPreconnected_connectedComponentIn (connectedComponentIn_subset _ _) hFar
    (subset_closure (mem_connectedComponentIn hx)) hxC

/-- No point of the accessible reference wall can lie inside the comparison
solid. The comparison may be disconnected and need not contain the reference. -/
theorem disjoint_frontier_of_same_farField_of_wallAccess
    {k : ℝ} {d : UnitSphere3} {D C : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hC : IsOpen C) (hBD : IsBounded D) (hBC : IsBounded C)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hAccess : HasZeroFreeWallAccess D u) :
    Disjoint (frontier D) C := by
  have hAvoid : frontier D ⊆ Cᶜ := by
    refine Subset.trans hAccess (closure_minimal ?_ hC.isClosed_compl)
    rintro x ⟨hx, hFar⟩
    exact fun hxC => hFar (bounded_nonzero_component_of_mem_of_same_farField
      hk hC hBD hBC hu hv hx hxC)
  exact Set.disjoint_left.mpr (fun _ hx => hAvoid hx)

/-- This also applies to an individual preconnected piece of a comparison
solid. Only the pieces meeting the reference closure are forced inside. -/
theorem subset_interior_of_meet_of_disjoint_frontier {X : Type*} [TopologicalSpace X]
    {D S : Set X} (hS : IsPreconnected S) (hMeet : (closure D ∩ S).Nonempty)
    (hAvoid : Disjoint (frontier D) S) : S ⊆ interior D := by
  have hIn : closure D ∩ S ⊆ interior D := by
    rintro x ⟨hx, hxS⟩
    by_contra h
    exact Set.disjoint_left.mp hAvoid ⟨hx, h⟩ hxS
  obtain ⟨x, hx, hxS⟩ := hMeet
  exact hS.subset_of_closure_inter_subset isOpen_interior ⟨x, hxS, hIn ⟨hx, hxS⟩⟩
    (fun _ hy => hIn ⟨closure_mono interior_subset hy.1, hy.2⟩)

/-- One accessible wall suffices for inclusion of an overlapping connected
solid. The connectedness here is that of the solid itself. -/
theorem subset_of_same_farField_of_wallAccess
    {k : ℝ} {d : UnitSphere3} {D C : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hC : IsOpen C) (hBD : IsBounded D) (hBC : IsBounded C)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hAccess : HasZeroFreeWallAccess D u) (hConn : IsPreconnected C)
    (hMeet : (closure D ∩ C).Nonempty) : C ⊆ D := by
  have hAvoid := disjoint_frontier_of_same_farField_of_wallAccess hk hC hBD hBC hu hv hAccess
  exact (subset_interior_of_meet_of_disjoint_frontier hConn hMeet hAvoid).trans interior_subset

/-- A single incident plane wave determines an overlapping connected solid
within the class with zero-free wall access. Neither nesting nor any
symmetry is assumed. Access and overlap are separate hypotheses. -/
theorem eq_of_same_farField_of_wallAccess
    {k : ℝ} {d : UnitSphere3} {D C : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hD : IsOpen D) (hC : IsOpen C) (hBD : IsBounded D) (hBC : IsBounded C)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hAccessD : HasZeroFreeWallAccess D u) (hAccessC : HasZeroFreeWallAccess C v)
    (hConnD : IsPreconnected D) (hConnC : IsPreconnected C)
    (hMeet : (D ∩ C).Nonempty) : D = C := by
  obtain ⟨x, hxD, hxC⟩ := hMeet
  exact Subset.antisymm
    (subset_of_same_farField_of_wallAccess hk hD hBC hBD hv hu hAccessC hConnD
      ⟨x, subset_closure hxC, hxD⟩)
    (subset_of_same_farField_of_wallAccess hk hC hBD hBC hu hv hAccessD hConnC
      ⟨x, subset_closure hxD, hxC⟩)

end InverseScattering
