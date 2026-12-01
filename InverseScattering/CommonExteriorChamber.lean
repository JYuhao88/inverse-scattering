module

public import InverseScattering.NodalChamberTruncation
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Tactic.Linarith

/-! # The open discrepancy chamber of a common exterior -/

public section

open Filter MeasureTheory Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- The frontier of the common exterior component lies on the physical walls. -/
theorem frontier_commonExteriorComponent_subset
    {D C : Set Space3} {p : Space3} (hp : p ∈ (closure D)ᶜ ∩ (closure C)ᶜ) :
    frontier (connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) p) ⊆
      frontier D ∪ frontier C := by
  let U : Set Space3 := (closure D)ᶜ ∩ (closure C)ᶜ
  let G := connectedComponentIn U p
  have hSub : G ⊆ U := connectedComponentIn_subset _ _
  have hOpenU : IsOpen U := isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl
  have hOpenG : IsOpen G := hOpenU.connectedComponentIn
  intro x hx
  change x ∈ frontier G at hx
  rw [hOpenG.frontier_eq] at hx
  have hNotU : x ∉ U := by
    intro hxU
    have hPreconnected : IsPreconnected (insert x G) :=
      isPreconnected_connectedComponentIn.subset_closure
        (subset_insert x G) (insert_subset hx.1 subset_closure)
    exact hx.2 (hPreconnected.subset_connectedComponentIn
      (mem_insert_of_mem x (mem_connectedComponentIn hp))
      (insert_subset hxU hSub) (mem_insert x G))
  have hLeft : closure G ⊆ (interior D)ᶜ :=
    closure_minimal (hSub.trans (inter_subset_left.trans
      (compl_subset_compl.mpr (interior_subset.trans subset_closure))))
      isOpen_interior.isClosed_compl
  have hRight : closure G ⊆ (interior C)ᶜ :=
    closure_minimal (hSub.trans (inter_subset_right.trans
      (compl_subset_compl.mpr (interior_subset.trans subset_closure))))
      isOpen_interior.isClosed_compl
  by_cases hD : x ∈ closure D
  · exact Or.inl ⟨hD, hLeft hx.1⟩
  · exact Or.inr ⟨by
      by_contra hC
      exact hNotU ⟨hD, hC⟩, hRight hx.1⟩

/-- The physical field of the first obstacle is a Dirichlet mode on its
open discrepancy chamber whenever that chamber is nonempty. -/
theorem classicalMode_of_commonExterior_chamber
    {k R : ℝ} {d : UnitSphere3} {D C G : Set Space3}
    {u v su sv : Space3 → ℂ} {a b : UnitSphere3 → ℂ}
    (hk : 0 < k) (hD : IsOpen D) (hC : IsOpen C)
    (hConnD : IsPreconnected (closure D)ᶜ)
    (hG : G ⊆ (closure D)ᶜ ∩ (closure C)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ G)
    (hFront : frontier G ⊆ frontier D ∪ frontier C)
    (hu : SoundSoftPlaneWaveField k d D u su a)
    (hv : SoundSoftPlaneWaveField k d C v sv b) (he : EqOn u v G)
    (hne : (obstacleShell D (closure G)ᶜ).Nonempty) :
    ClassicalDirichletMode k (obstacleShell D (closure G)ᶜ) u := by
  let W := obstacleShell D (closure G)ᶜ
  have hWopen : IsOpen W := isOpen_obstacleShell isClosed_closure.isOpen_compl
  have hWext : W ⊆ (closure D)ᶜ := inter_subset_right
  have hWD : closure W ⊆ Dᶜ :=
    closure_minimal (hWext.trans (compl_subset_compl.mpr subset_closure))
      hD.isClosed_compl
  have hGD : G ⊆ Dᶜ := hG.trans
    (inter_subset_left.trans (compl_subset_compl.mpr subset_closure))
  have hGC : G ⊆ Cᶜ := hG.trans
    (inter_subset_right.trans (compl_subset_compl.mpr subset_closure))
  have hEqualClosure : EqOn u v (closure G) := by
    intro x hx
    have hLu := (hu.continuousUpTo x (closure_minimal hGD hD.isClosed_compl hx)).mono hGD
    have hLv := (hv.continuousUpTo x (closure_minimal hGC hC.isClosed_compl hx)).mono hGC
    have : (𝓝[G] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hx
    exact tendsto_nhds_unique_of_eventuallyEq hLu hLv
      (he.eventuallyEq_of_mem self_mem_nhdsWithin)
  refine ⟨hu.equation.mono hWext, hu.continuousUpTo.mono hWD, ?_, ?_⟩
  · intro x hx
    obtain h | h := frontier_obstacleShell_subset D (closure G)ᶜ hx
    · have hΓ : x ∈ frontier G :=
        frontier_closure_subset (by simpa only [frontier_compl] using h)
      rcases hFront hΓ with hd | hc
      · exact hu.zeroBoundary hd
      · exact (hEqualClosure hΓ.1).trans (hv.zeroBoundary hc)
    · exact hu.zeroBoundary h
  · exact exists_ne_zero_on_open_of_totalPlaneWave hk isClosed_closure.isOpen_compl hConnD
      (hTail.trans (hG.trans inter_subset_left)) hu.equation hu.decomposition hu.farField
      hWopen hne hWext

/-- A Dirichlet energy gap on a set containing the bounded common fill
excludes any distinct realizations with the same single physical far field.
No regularity of the difference chambers is required. -/
theorem eq_obstacles_of_same_farField_of_commonExterior_energy_gap
    {k R gap : ℝ} {d : UnitSphere3} {D C G S : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R)
    (hD : interior (closure D) = D) (hC : interior (closure C) = C)
    (hConnD : IsPreconnected (closure D)ᶜ) (hConnC : IsPreconnected (closure C)ᶜ)
    (hOpenG : IsOpen G) (hConnG : IsPreconnected G)
    (hG : G ⊆ (closure D)ᶜ ∩ (closure C)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ G)
    (hFront : frontier G ⊆ frontier D ∪ frontier C)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hS : MeasurableSet S) (hFill : Gᶜ ⊆ S) (hGap : k ^ 2 < gap)
    (hEnergy : ∀ φ : Space3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ S →
      gap * (∫ x in S, φ x ^ 2) ≤
        ∫ x in S, ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2) :
    D = C := by
  have hOpenD : IsOpen D := hD ▸ isOpen_interior
  have hOpenC : IsOpen C := hC ▸ isOpen_interior
  have hGD := hG.trans inter_subset_left
  have hGC := hG.trans inter_subset_right
  have hEq := eqOn_total_of_same_scattered_farField hk hR hOpenG hConnG hTail
    (hu.equation.mono hGD) (hv.equation.mono hGC) (hu.decomposition.mono hGD)
    (hv.decomposition.mono hGC) hu.farField hv.farField
  have hCompact : IsCompact Gᶜ := by
    apply (isCompact_closedBall (0 : Space3) R).of_isClosed_subset hOpenG.isClosed_compl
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
    have hSubW : W ⊆ Gᶜ :=
      inter_subset_left.trans (compl_subset_compl.mpr subset_closure)
    have hCompactW : IsCompact (closure W) :=
      hCompact.of_isClosed_subset isClosed_closure (closure_minimal hSubW hOpenG.isClosed_compl)
    suffices h : Do ⊆ closure Di by
      exact (interior_maximal h ho).trans_eq hi
    intro x hx
    by_contra hxi
    have hG' : G ⊆ Doᶜ :=
      hAway.trans (compl_subset_compl.mpr subset_closure)
    have hxo : x ∉ closure G := fun hxG => closure_minimal hG' ho.isClosed_compl hxG hx
    exact (hMode ⟨x, hxo, hxi⟩).not_of_nodalChamber_energy_gap
      hOpenW hCompactW hS (hSubW.trans hFill) hGap hEnergy
  have hFront' : frontier G ⊆ frontier C ∪ frontier D := by
    simpa only [union_comm] using hFront
  exact (hEliminate hC hOpenD hGD
    (classicalMode_of_commonExterior_chamber hk hOpenC hOpenD hConnC
      (fun _ hx => ⟨(hG hx).2, (hG hx).1⟩) hTail hFront' hv hu hEq.symm)).antisymm
    (hEliminate hD hOpenC hGC
      (classicalMode_of_commonExterior_chamber hk hOpenD hOpenC hConnD hG hTail hFront hu hv hEq))

/-- The comparison needs only a bounded enclosing set with preconnected
exterior and an energy window containing that set. The unbounded component
and its exposed frontier are constructed from the two physical obstacles. -/
theorem eq_obstacles_of_same_farField_of_enclosingSet_energy_gap
    {k gap : ℝ} {d : UnitSphere3} {D C K S : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k)
    (hD : interior (closure D) = D) (hC : interior (closure C) = C)
    (hConnD : IsPreconnected (closure D)ᶜ) (hConnC : IsPreconnected (closure C)ᶜ)
    (hBound : Bornology.IsBounded K) (hConnK : IsPreconnected Kᶜ)
    (hDK : closure D ⊆ K) (hCK : closure C ⊆ K)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hS : MeasurableSet S) (hKS : K ⊆ S) (hGap : k ^ 2 < gap)
    (hEnergy : ∀ φ : Space3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ S →
      gap * (∫ x in S, φ x ^ 2) ≤
        ∫ x in S, ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2) :
    D = C := by
  obtain ⟨r, hr⟩ := hBound.subset_closedBall (0 : Space3)
  let R := max r 0
  have hR : 0 ≤ R := le_max_right _ _
  have hRad : {x : Space3 | R < ‖x‖} ⊆ Kᶜ := by
    intro x hx hxK
    have h := hr hxK
    rw [Metric.mem_closedBall, dist_zero_right] at h
    exact (not_lt_of_ge (h.trans (le_max_left _ _))) hx
  let U : Set Space3 := (closure D)ᶜ ∩ (closure C)ᶜ
  have hKext : Kᶜ ⊆ U :=
    subset_inter (compl_subset_compl.mpr hDK) (compl_subset_compl.mpr hCK)
  obtain ⟨p, hp⟩ := exists_norm_eq Space3 (c := R + 1) (by linarith)
  have hpK : p ∈ Kᶜ := hRad (show R < ‖p‖ by rw [hp]; linarith)
  have hpU := hKext hpK
  let G := connectedComponentIn U p
  have hKG : Kᶜ ⊆ G := hConnK.subset_connectedComponentIn hpK hKext
  have hUopen : IsOpen U := isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl
  have hFill : Gᶜ ⊆ K := by simpa only [compl_compl] using compl_subset_compl.mpr hKG
  exact eq_obstacles_of_same_farField_of_commonExterior_energy_gap hk hR hD hC hConnD hConnC
    hUopen.connectedComponentIn isPreconnected_connectedComponentIn (connectedComponentIn_subset _ _)
    (hRad.trans hKG) (frontier_commonExteriorComponent_subset hpU) hu hv hS
    (hFill.trans hKS) hGap hEnergy

private theorem joinedIn_compl_bounded_convex_radial {K : Set Space3} {c x : Space3}
    (hK : Convex ℝ K) (hc : c ∈ K) (hx : x ∈ Kᶜ) {s : ℝ} (hs : 1 ≤ s) :
    JoinedIn Kᶜ x (c + s • (x - c)) := by
  refine JoinedIn.ofLine (f := fun t : ℝ => c + (1 + t * (s - 1)) • (x - c))
    (Continuous.continuousOn (by fun_prop)) (by simp) ?_ ?_
  · simp
  · rintro _ ⟨t, ht, rfl⟩
    let f := 1 + t * (s - 1)
    have hf : 1 ≤ f :=
      le_add_of_nonneg_right (mul_nonneg ht.1 (sub_nonneg.mpr hs))
    have hfpos : 0 < f := zero_lt_one.trans_le hf
    intro hmem
    have hh := (hK.starConvex hc).add_smul_sub_mem hmem (inv_nonneg.mpr hfpos.le)
      (inv_le_one_of_one_le₀ hf)
    apply hx
    change c + f⁻¹ • ((c + f • (x - c)) - c) ∈ K at hh
    simpa only [add_sub_cancel_left, smul_smul, inv_mul_cancel₀ hfpos.ne', one_smul,
      add_sub_cancel] using hh

/-- A bounded convex set in three-space has preconnected exterior. This
applies to the intersection of the balls supplied by measured data. -/
theorem isPreconnected_compl_of_bounded_convex {K : Set Space3}
    (hBound : Bornology.IsBounded K) (hK : Convex ℝ K) : IsPreconnected Kᶜ := by
  by_cases hne : K.Nonempty
  · obtain ⟨c, hc⟩ := hne
    obtain ⟨q, hq⟩ := hBound.subset_closedBall c
    have hdim : 1 < Module.rank ℝ Space3 := by
      rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
      norm_num
    have hSphere (r : ℝ) (hr : q < r) : Metric.sphere c r ⊆ Kᶜ := by
      intro x hx hxK
      have h := hq hxK
      rw [Metric.mem_closedBall] at h
      rw [Metric.mem_sphere] at hx
      exact (not_le_of_gt hr) (hx ▸ h)
    have hRad (x : Space3) (hx : x ∈ Kᶜ) {r : ℝ} (hr : ‖x - c‖ ≤ r) :
        ∃ y ∈ Metric.sphere c r, JoinedIn Kᶜ x y := by
      have hpos : 0 < ‖x - c‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (fun he => hx (he ▸ hc)))
      have hs : 1 ≤ r / ‖x - c‖ := (le_div_iff₀ hpos).mpr (by simpa only [one_mul] using hr)
      refine ⟨c + (r / ‖x - c‖) • (x - c), ?_, joinedIn_compl_bounded_convex_radial hK hc hx hs⟩
      rw [Metric.mem_sphere, dist_eq_norm, add_sub_cancel_left, norm_smul,
        Real.norm_of_nonneg (zero_le_one.trans hs), div_mul_cancel₀ _ hpos.ne']
    have hPath : IsPathConnected Kᶜ := by
      apply isPathConnected_iff.mpr
      refine ⟨(isPathConnected_sphere hdim c (by positivity : 0 ≤ max q 0 + 1)).nonempty.mono
        (hSphere (max q 0 + 1) (by linarith only [le_max_left q 0])), ?_⟩
      intro x hx y hy
      let r := max q 0 + 1 + ‖x - c‖ + ‖y - c‖
      have hr₀ : 0 ≤ r := by dsimp [r]; positivity
      have hqr : q < r := by
        dsimp [r]
        linarith only [le_max_left q 0, norm_nonneg (x - c), norm_nonneg (y - c)]
      obtain ⟨x', hx', hxx'⟩ := hRad x hx (r := r) (by
        dsimp [r]
        linarith only [le_max_right q 0, norm_nonneg (y - c)])
      obtain ⟨y', hy', hyy'⟩ := hRad y hy (r := r) (by
        dsimp [r]
        linarith only [le_max_right q 0, norm_nonneg (x - c)])
      have hxy := (isPathConnected_sphere hdim c hr₀).joinedIn x' hx' y' hy'
      exact hxx'.trans ((hxy.mono (hSphere r hqr)).trans hyy'.symm)
    exact hPath.isConnected.isPreconnected
  · have hEmpty : K = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
    simp only [hEmpty, compl_empty]
    exact isPreconnected_univ

end InverseScattering
