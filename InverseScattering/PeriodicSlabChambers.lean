module

public import InverseScattering.CommonExteriorChamber
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Tactic.Linarith

/-! # The common exterior and discrepancy chambers of obstacles in separated slabs -/

public section

open Set MeasureTheory Topology

set_option autoImplicit false

namespace InverseScattering

/-- At an unoccupied height the whole horizontal plane lies in the far
common exterior component. In particular the bounded fill cannot create
new heights outside the prescribed slabs. -/
theorem commonExterior_fill_subset_heights
    {D C : Set Space3} {I : Set ℝ} (height : Space3 →L[ℝ] ℝ)
    {e : Space3} (he : e ≠ 0) (hHorizontal : height e = 0)
    (hD : closure D ⊆ height ⁻¹' I) (hC : closure C ⊆ height ⁻¹' I)
    {p : Space3} {R : ℝ} (hR : 0 ≤ R)
    (hTail : {x : Space3 | R < ‖x‖} ⊆
      connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) p) :
    (connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) p)ᶜ ⊆ height ⁻¹' I := by
  let U := (closure D)ᶜ ∩ (closure C)ᶜ
  let G := connectedComponentIn U p
  intro x hx
  by_contra hxI
  let F : Set Space3 := {y | height y = height x}
  have hFU : F ⊆ U := by
    intro y hy
    change height y = height x at hy
    exact ⟨fun hd => hxI (show height x ∈ I from hy ▸ hD hd),
      fun hc => hxI (show height x ∈ I from hy ▸ hC hc)⟩
  have hConvex : Convex ℝ F := by
    intro y hy z hz a b _ _ hab
    change height y = height x at hy
    change height z = height x at hz
    change height (a • y + b • z) = height x
    rw [map_add, map_smul, map_smul, hy, hz, smul_eq_mul, smul_eq_mul, ← add_mul, hab, one_mul]
  have heNorm : 0 < ‖e‖ := norm_pos_iff.mpr he
  let t := (R + ‖x‖ + 1) / ‖e‖
  have ht : 0 ≤ t := div_nonneg (by positivity) heNorm.le
  let y := x + t • e
  have hyF : y ∈ F := by
    change height (x + t • e) = height x
    simp [hHorizontal]
  have hFar : R < ‖y‖ := by
    have hn := norm_sub_le y x
    change ‖(x + t • e) - x‖ ≤ ‖y‖ + ‖x‖ at hn
    rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht] at hn
    dsimp [t] at hn
    rw [div_mul_cancel₀ _ heNorm.ne'] at hn
    linarith only [hn]
  have hyG : y ∈ G := hTail hFar
  apply hx
  change x ∈ G
  rw [show G = connectedComponentIn U y from connectedComponentIn_eq hyG]
  exact hConvex.isPreconnected.subset_connectedComponentIn hyF hFU rfl

/-- Every nonempty preconnected subset of a union of pairwise disjoint open
sets belongs to one of them. The index type can be infinite or periodic. -/
theorem preconnected_subset_one_open_slab
    {X ι : Type*} [TopologicalSpace X] {S : ι → Set X} {W : Set X}
    (hS : ∀ i, IsOpen (S i)) (hDis : Pairwise (fun i j => Disjoint (S i) (S j)))
    (hW : IsPreconnected W) (hNe : W.Nonempty) (hSub : W ⊆ ⋃ i, S i) :
    ∃ i, W ⊆ S i := by
  obtain ⟨x, hx⟩ := hNe
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hSub hx)
  let V := ⋃ j : {j // j ≠ i}, S j
  have hV : IsOpen V := isOpen_iUnion fun j => hS j
  have hSep : Disjoint (S i) V := by
    apply disjoint_left.mpr
    intro y hy hy'
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy'
    exact disjoint_left.mp (hDis (Ne.symm j.property)) hy hj
  have hCover : W ⊆ S i ∪ V := by
    intro y hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hSub hy)
    by_cases hji : j = i
    · exact Or.inl (hji ▸ hj)
    · exact Or.inr (mem_iUnion.mpr ⟨⟨j, hji⟩, hj⟩)
  exact ⟨i, hW.subset_left_of_subset_union (hS i) hV hSep hCover ⟨x, hx, hi⟩⟩

/-- The boundary of an open chamber component belongs to the original
chamber boundary. Connected components are relatively closed, and local
connectedness makes them open. -/
theorem frontier_open_chamber_component_subset
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]
    {W : Set X} (hW : IsOpen W) {x : X} (hx : x ∈ W) :
    frontier (connectedComponentIn W x) ⊆ frontier W := by
  let C := connectedComponentIn W x
  have hSub : C ⊆ W := connectedComponentIn_subset _ _
  intro y hy
  change y ∈ frontier C at hy
  rw [hW.connectedComponentIn.frontier_eq] at hy
  rw [hW.frontier_eq]
  refine ⟨closure_mono hSub hy.1, ?_⟩
  intro hyW
  have hP : IsPreconnected (insert y C) :=
    isPreconnected_connectedComponentIn.subset_closure (subset_insert y C)
      (insert_subset hy.1 subset_closure)
  exact hy.2 (hP.subset_connectedComponentIn
    (mem_insert_of_mem y (mem_connectedComponentIn hx)) (insert_subset hyW hSub) (mem_insert y C))

/-- A bounded open discrepancy chamber cannot carry a nonzero classical
Dirichlet mode if it lies in a union of pairwise disjoint open slabs and
each slab separately has a strictly larger Dirichlet energy gap. The
chamber itself can be disconnected. -/
theorem ClassicalDirichletMode.not_of_separated_slab_gaps
    {ι : Type*} {S : ι → Set Space3} {W : Set Space3} {u : Space3 → ℂ}
    {k gap : ℝ} (hu : ClassicalDirichletMode k W u) (hW : IsOpen W)
    (hCompact : IsCompact (closure W)) (hS : ∀ i, IsOpen (S i))
    (hDis : Pairwise (fun i j => Disjoint (S i) (S j))) (hSub : W ⊆ ⋃ i, S i) (hGap : k ^ 2 < gap)
    (hEnergy : ∀ i (φ : Space3 → ℝ), ContDiff ℝ 1 φ → HasCompactSupport φ →
      tsupport φ ⊆ S i → gap * (∫ x in S i, φ x ^ 2) ≤
        ∫ x in S i, ∑ j : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ j)) ^ 2) :
    False := by
  obtain ⟨x, hx, hxu⟩ := hu.nontrivial
  let C := connectedComponentIn W x
  have hxC : x ∈ C := mem_connectedComponentIn hx
  have hCW : C ⊆ W := connectedComponentIn_subset _ _
  obtain ⟨i, hi⟩ := preconnected_subset_one_open_slab hS hDis
    (show IsPreconnected C from isPreconnected_connectedComponentIn) ⟨x, hxC⟩ (hCW.trans hSub)
  have hCMode : ClassicalDirichletMode k C u :=
    ⟨hu.equation.mono hCW, hu.continuousUpTo.mono (closure_mono hCW),
      hu.zeroBoundary.mono (frontier_open_chamber_component_subset hW hx), ⟨x, hxC, hxu⟩⟩
  exact hCMode.not_of_nodalChamber_energy_gap hW.connectedComponentIn
    (hCompact.of_isClosed_subset isClosed_closure (closure_mono hCW))
    (hS i).measurableSet hi hGap (hEnergy i)

/-- Equal physical far fields and prescribed gaps on separated horizontal
slabs imply equality of regular-open solids contained in the slabs. The
slabs can be unbounded and the obstacles can cross. -/
theorem eq_obstacles_of_same_farField_of_separated_slab_gaps
    {k R gap : ℝ} {d : UnitSphere3} {D C : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ} {p e : Space3}
    (hk : 0 < k) (hR : 0 ≤ R)
    (hD : interior (closure D) = D) (hC : interior (closure C) = C)
    (hConnD : IsPreconnected (closure D)ᶜ) (hConnC : IsPreconnected (closure C)ᶜ)
    (hp : p ∈ (closure D)ᶜ ∩ (closure C)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆
      connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) p)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (height : Space3 →L[ℝ] ℝ) (he : e ≠ 0) (hHorizontal : height e = 0)
    {ι : Type*} (I : ι → Set ℝ) (hI : ∀ i, IsOpen (I i))
    (hDis : Pairwise (fun i j => Disjoint (I i) (I j)))
    (hDHeight : closure D ⊆ height ⁻¹' (⋃ i, I i))
    (hCHeight : closure C ⊆ height ⁻¹' (⋃ i, I i)) (hGap : k ^ 2 < gap)
    (hEnergy : ∀ i (φ : Space3 → ℝ), ContDiff ℝ 1 φ → HasCompactSupport φ →
      tsupport φ ⊆ height ⁻¹' I i → gap * (∫ x in height ⁻¹' I i, φ x ^ 2) ≤
        ∫ x in height ⁻¹' I i, ∑ j : Fin 3,
          (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ j)) ^ 2) :
    D = C := by
  let G := connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) p
  let S (i : ι) : Set Space3 := height ⁻¹' I i
  have hGOpen : IsOpen G :=
    (isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl).connectedComponentIn
  have hDOpen : IsOpen D := hD ▸ isOpen_interior
  have hCOpen : IsOpen C := hC ▸ isOpen_interior
  have hG : G ⊆ (closure D)ᶜ ∩ (closure C)ᶜ := connectedComponentIn_subset _ _
  have hGD := hG.trans inter_subset_left
  have hGC := hG.trans inter_subset_right
  have hFront := frontier_commonExteriorComponent_subset hp
  have hEq := eqOn_total_of_same_scattered_farField hk hR hGOpen
    (show IsPreconnected G from isPreconnected_connectedComponentIn) hTail
    (hu.equation.mono hGD) (hv.equation.mono hGC) (hu.decomposition.mono hGD)
    (hv.decomposition.mono hGC) hu.farField hv.farField
  have hFill : Gᶜ ⊆ ⋃ i, S i := by
    have h := commonExterior_fill_subset_heights height he hHorizontal hDHeight hCHeight hR hTail
    simpa only [preimage_iUnion] using h
  have hCompact : IsCompact Gᶜ := by
    apply (isCompact_closedBall (0 : Space3) R).of_isClosed_subset hGOpen.isClosed_compl
    intro x hx
    rw [Metric.mem_closedBall, dist_zero_right]
    exact le_of_not_gt (fun h => hx (hTail h))
  have hEliminate {Di Do : Set Space3} {f : Space3 → ℂ}
      (hi : interior (closure Di) = Di) (ho : IsOpen Do)
      (hAway : G ⊆ (closure Do)ᶜ)
      (hMode : (obstacleShell Di (closure G)ᶜ).Nonempty →
        ClassicalDirichletMode k (obstacleShell Di (closure G)ᶜ) f) : Do ⊆ Di := by
    let W := obstacleShell Di (closure G)ᶜ
    have hOpenW : IsOpen W := isOpen_obstacleShell isClosed_closure.isOpen_compl
    have hSubW : W ⊆ Gᶜ := inter_subset_left.trans (compl_subset_compl.mpr subset_closure)
    have hCompactW : IsCompact (closure W) :=
      hCompact.of_isClosed_subset isClosed_closure (closure_minimal hSubW hGOpen.isClosed_compl)
    suffices h : Do ⊆ closure Di by
      exact (interior_maximal h ho).trans_eq hi
    intro x hx
    by_contra hxi
    have hG' : G ⊆ Doᶜ := hAway.trans (compl_subset_compl.mpr subset_closure)
    have hxo : x ∉ closure G := fun hxG => closure_minimal hG' ho.isClosed_compl hxG hx
    exact (hMode ⟨x, hxo, hxi⟩).not_of_separated_slab_gaps hOpenW hCompactW
      (fun i => (hI i).preimage height.continuous)
      (fun _ _ h => (hDis h).preimage height) (hSubW.trans hFill) hGap hEnergy
  have hFront' : frontier G ⊆ frontier C ∪ frontier D := by
    simpa only [union_comm] using hFront
  exact (hEliminate hC hDOpen hGD
    (classicalMode_of_commonExterior_chamber hk hCOpen hDOpen hConnC
      (fun _ hx => ⟨(hG hx).2, (hG hx).1⟩) hTail hFront' hv hu hEq.symm)).antisymm
    (hEliminate hD hCOpen hGC
      (classicalMode_of_commonExterior_chamber hk hDOpen hCOpen hConnD hG hTail hFront hu hv hEq))

end InverseScattering
