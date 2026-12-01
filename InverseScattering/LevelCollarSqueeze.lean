module

public import InverseScattering.BarrierEnclosure
public import InverseScattering.NodalChamberTruncation
import Mathlib.Topology.Order.IntermediateValue

/-! # Continuous-level squeeze and Dirichlet comparison in a fixed collar -/

public section

open Set Filter Topology MeasureTheory
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

private theorem closure_inter_subset_level_component {X : Type*} [TopologicalSpace X]
    {U : Set X} {p : X} (hp : p ∈ U) :
    closure (connectedComponentIn U p) ∩ U ⊆ connectedComponentIn U p := by
  rintro x ⟨hx, hxU⟩
  let G := connectedComponentIn U p
  apply (isPreconnected_connectedComponentIn.subset_closure (subset_insert x G)
    (insert_subset hx subset_closure)).subset_connectedComponentIn
      (mem_insert_of_mem x (mem_connectedComponentIn hp))
      (insert_subset hxU (connectedComponentIn_subset U p)) (mem_insert x G)

/-- If the high component misses every middle level, it is the whole physical
exterior. The proof uses relative closedness rather than a last path crossing. -/
theorem levelExterior_component_eq_of_middle_disjoint
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]
    {E : Set X} (hE : IsOpen E) (hConn : IsPreconnected E)
    {level : X → ℝ} (hlevel : Continuous level) {cut low high : ℝ}
    (hcut : cut < low) (hband : low < high) {p : X} (hp : p ∈ E)
    (hpHigh : high ≤ level p)
    (hMiss : Disjoint (connectedComponentIn ({x | cut < level x} ∩ E) p)
      {x | low < level x ∧ level x < high}) :
    connectedComponentIn ({x | cut < level x} ∩ E) p = E ∧
      E ⊆ {x | high ≤ level x} := by
  let U := {x | cut < level x} ∩ E
  let G := connectedComponentIn U p
  have hpU : p ∈ U := ⟨(hcut.trans hband).trans_le hpHigh, hp⟩
  have hpG : p ∈ G := mem_connectedComponentIn hpU
  have hG : G ⊆ U := connectedComponentIn_subset _ _
  have hGopen : IsOpen G := ((isOpen_lt continuous_const hlevel).inter hE).connectedComponentIn
  have hAbove : G ⊆ {x | high ≤ level x} := by
    intro x hx
    change high ≤ level x
    by_contra! hxLow
    obtain ⟨y, hy₁, hy₂⟩ := exists_between (max_lt hband hxLow)
    obtain ⟨z, hz, hzy⟩ :=
      isPreconnected_connectedComponentIn.intermediate_value hx hpG hlevel.continuousOn
        (show y ∈ Icc (level x) (level p) from
          ⟨(le_max_right _ _).trans hy₁.le, hy₂.le.trans hpHigh⟩)
    exact (disjoint_left.mp hMiss hz) ⟨(le_max_left _ _).trans_lt (hzy ▸ hy₁),
      hzy ▸ hy₂⟩
  have hClosure := closure_minimal hAbove (isClosed_le continuous_const hlevel)
  have hRel : closure G ∩ E ⊆ G := by
    rintro x ⟨hx, hxE⟩
    apply closure_inter_subset_level_component hpU
    exact ⟨hx, (hcut.trans hband).trans_le (hClosure hx), hxE⟩
  have heq : G = E := (hG.trans inter_subset_right).antisymm
    (hConn.subset_of_closure_inter_subset hGopen ⟨p, hp, hpG⟩ hRel)
  exact ⟨heq, heq ▸ hAbove⟩

/-- The inaccessible middle belt forces the full open core into the solid,
including points that might otherwise touch the candidate wall. -/
theorem levelCore_subset_of_middle_disjoint
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]
    {D : Set X} (hReg : interior (closure D) = D)
    (hConn : IsPreconnected (closure D)ᶜ)
    {level : X → ℝ} (hlevel : Continuous level) {cut low high : ℝ}
    (hcut : cut < low) (hband : low < high) {p : X} (hp : p ∈ (closure D)ᶜ)
    (hpHigh : high ≤ level p)
    (hMiss : Disjoint (connectedComponentIn ({x | cut < level x} ∩ (closure D)ᶜ) p)
      {x | low < level x ∧ level x < high}) :
    {x | level x < high} ⊆ D := by
  have hAbove := (levelExterior_component_eq_of_middle_disjoint
    isClosed_closure.isOpen_compl hConn hlevel hcut hband hp hpHigh hMiss).2
  apply (interior_maximal _ (isOpen_lt hlevel continuous_const)).trans_eq hReg
  intro x hx
  by_contra hxD
  exact (not_lt_of_ge (hAbove hxD)) hx

/-- If the whole middle belt is in the common component, every high
physical exterior point is also in that component. -/
theorem levelExterior_above_subset_component_of_middle_subset
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]
    {E : Set X} (hE : IsOpen E) (hConn : IsPreconnected E)
    {level : X → ℝ} (hlevel : Continuous level) {cut low high : ℝ}
    (hcut : cut < low) (hband : low < high) {p : X}
    (hNonempty : {x | low < level x ∧ level x < high}.Nonempty)
    (hMiddle : {x | low < level x ∧ level x < high} ⊆
      connectedComponentIn ({x | cut < level x} ∩ E) p) :
    {x | high ≤ level x} ∩ E ⊆ connectedComponentIn ({x | cut < level x} ∩ E) p := by
  intro x hx
  let U := {x | cut < level x} ∩ E
  have hxU : x ∈ U := ⟨(hcut.trans hband).trans_le hx.1, hx.2⟩
  by_cases hMeet : Disjoint (connectedComponentIn U x) {y | low < level y ∧ level y < high}
  · have hEq := (levelExterior_component_eq_of_middle_disjoint hE hConn hlevel
      hcut hband hx.2 hx.1 hMeet).1
    obtain ⟨y, hy⟩ := hNonempty
    have hyE : y ∈ E := (connectedComponentIn_subset _ _ (hMiddle hy)).2
    have hyX : y ∈ connectedComponentIn U x := by rwa [hEq]
    exact ((disjoint_left.mp hMeet hyX) hy).elim
  · rw [not_disjoint_iff_nonempty_inter] at hMeet
    obtain ⟨y, hy, hyMid⟩ := hMeet
    have heq : connectedComponentIn U x = connectedComponentIn U p :=
      (connectedComponentIn_eq hy).trans (connectedComponentIn_eq (hMiddle hyMid)).symm
    exact heq ▸ mem_connectedComponentIn hxU

/-- Excluding the component frontier on a connected belt yields the
two alternatives used in level-set squeezing. In the accessible case
the entire high physical exterior joins the common component. In the
inaccessible case the open core is contained in the solid. -/
theorem levelSqueeze_dichotomy_of_middle_frontier_avoidance
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]
    {D G M : Set X} (hReg : interior (closure D) = D)
    (hConn : IsPreconnected (closure D)ᶜ)
    {level : X → ℝ} (hlevel : Continuous level) {cut low high : ℝ}
    (hcut : cut < low) (hband : low < high) {p : X}
    (hp : p ∈ (closure D)ᶜ) (hpHigh : high ≤ level p)
    (hG : G = connectedComponentIn ({x | cut < level x} ∩ (closure D)ᶜ) p)
    (hM : M = {x | low < level x ∧ level x < high})
    (hMconn : IsPreconnected M) (hMne : M.Nonempty)
    (hAvoid : Disjoint M (frontier G)) :
    (M ⊆ G ∧ {x | high ≤ level x} ∩ (closure D)ᶜ ⊆ G) ∨
      ({x | level x < high} ⊆ D ∧ G = (closure D)ᶜ) := by
  subst G
  subst M
  let G := connectedComponentIn ({x | cut < level x} ∩ (closure D)ᶜ) p
  have hOpen : IsOpen G :=
    ((isOpen_lt continuous_const hlevel).inter isClosed_closure.isOpen_compl).connectedComponentIn
  have hSides : {x | low < level x ∧ level x < high} ⊆ G ∨
      {x | low < level x ∧ level x < high} ⊆ (closure G)ᶜ := by
    apply hMconn.subset_or_subset hOpen isClosed_closure.isOpen_compl
    · exact disjoint_left.mpr (fun _ h h' => h' (subset_closure h))
    · intro x hx
      by_cases hxG : x ∈ G
      · exact Or.inl hxG
      · exact Or.inr (fun hxCl => (disjoint_left.mp hAvoid hx)
          (hOpen.frontier_eq.symm ▸ (show x ∈ closure G \ G from ⟨hxCl, hxG⟩)))
  rcases hSides with hM | hM
  · exact Or.inl ⟨hM, levelExterior_above_subset_component_of_middle_subset
      isClosed_closure.isOpen_compl hConn hlevel hcut hband hMne hM⟩
  · have hMiss : Disjoint G {x | low < level x ∧ level x < high} :=
      disjoint_left.mpr (fun _ hg hm => hM hm (subset_closure hg))
    exact Or.inr ⟨levelCore_subset_of_middle_disjoint hReg hConn hlevel hcut hband hp hpHigh hMiss,
      (levelExterior_component_eq_of_middle_disjoint isClosed_closure.isOpen_compl
        hConn hlevel hcut hband hp hpHigh hMiss).1⟩

/-- Exterior accessibility and agreement on the selected component give
the actual Dirichlet value at all wall points in the open level range. -/
theorem levelWall_eq_zero_of_exterior_agreement
    {X F : Type*} [TopologicalSpace X] [TopologicalSpace F] [T2Space F] [Zero F]
    {D G : Set X} (hD : IsOpen D) {level : X → ℝ} (hlevel : Continuous level) {low : ℝ}
    (hReach : {x | low < level x} ∩ (closure D)ᶜ ⊆ G)
    (hAccess : frontier D ⊆ closure (closure D)ᶜ)
    {u v : X → F} (hCont : ∀ x, low < level x → ContinuousAt u x)
    (hv : ContinuousOn v Dᶜ) (hZero : EqOn v 0 (frontier D))
    (hEq : EqOn u v G) :
    EqOn u 0 (frontier D ∩ {x | low < level x}) := by
  intro x hx
  let A := {x | low < level x}
  let L := A ∩ (closure D)ᶜ
  have hA : IsOpen A := isOpen_lt continuous_const hlevel
  have hxL : x ∈ closure L := by
    rw [show L = (closure D)ᶜ ∩ A by exact inter_comm _ _]
    exact hA.closure_inter ⟨hAccess hx.1, hx.2⟩
  let : (𝓝[L] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hxL
  have hlimU : Tendsto u (𝓝[L] x) (𝓝 (u x)) := (hCont _ hx.2).continuousWithinAt
  have hlimV : Tendsto v (𝓝[L] x) (𝓝 (v x)) :=
    (hv x (hD.frontier_eq ▸ hx.1).2).mono
      (inter_subset_right.trans (compl_subset_compl.mpr subset_closure))
  have hNear : u =ᶠ[𝓝[L] x] v := by
    filter_upwards [self_mem_nhdsWithin] with _ hy
    exact hEq (hReach hy)
  exact (tendsto_nhds_unique_of_eventuallyEq hlimU hlimV hNear).trans (hZero hx.1)

/-- For two solids squeezed between the same levels, the closure of either
open difference stays in the closed collar. -/
theorem closure_obstacleShell_subset_closedLevelCollar
    {inner outer : Set Space3} {level : Space3 → ℝ} (hlevel : Continuous level)
    {a b : ℝ} (hInner : {x | level x < a} ⊆ inner)
    (hOuter : outer ⊆ {x | level x < b}) :
    closure (obstacleShell inner outer) ⊆ {x | a ≤ level x ∧ level x ≤ b} := by
  apply closure_minimal _ ((isClosed_le continuous_const hlevel).inter
    (isClosed_le hlevel continuous_const))
  intro x hx
  exact ⟨le_of_not_gt fun h => hx.2 (subset_closure (hInner h)), (hOuter hx.1).le⟩

theorem isCompact_closure_obstacleShell_of_bounded_closedLevelCollar
    {inner outer : Set Space3} {level : Space3 → ℝ} (hlevel : Continuous level)
    {a b : ℝ} (hInner : {x | level x < a} ⊆ inner)
    (hOuter : outer ⊆ {x | level x < b})
    (hBound : Bornology.IsBounded {x : Space3 | a ≤ level x ∧ level x ≤ b}) :
    IsCompact (closure (obstacleShell inner outer)) := by
  exact (hBound.subset ((subset_closure (s := obstacleShell inner outer)).trans
    (closure_obstacleShell_subset_closedLevelCollar hlevel hInner hOuter))).isCompact_closure

/-- Two regular-open solids squeezed in one bounded collar coincide if
the common continued field has zero data on their walls and the collar
has a strict energy gap. Smooth positive-part tests handle both open
differences, including when their boundaries have no prescribed regularity. -/
theorem eq_of_squeezed_obstacles_of_common_dirichlet_energy_gap
    {D₁ D₂ S U : Set Space3} {level : Space3 → ℝ} {u : Space3 → ℂ}
    {a b k gap : ℝ} (hk : 0 < k) (hlevel : Continuous level)
    (hReg₁ : interior (closure D₁) = D₁) (hReg₂ : interior (closure D₂) = D₂)
    (hCore₁ : {x | level x < a} ⊆ D₁) (hCore₂ : {x | level x < a} ⊆ D₂)
    (hUpper₁ : D₁ ⊆ {x | level x < b}) (hUpper₂ : D₂ ⊆ {x | level x < b})
    (hCollar : {x | a ≤ level x ∧ level x ≤ b} ⊆ S)
    (hBound : Bornology.IsBounded {x : Space3 | a ≤ level x ∧ level x ≤ b})
    (hS : MeasurableSet S) (hSU : S ⊆ U)
    (hU : IsOpen U) (hConn : IsPreconnected U) (hSol : SolvesHelmholtzOn k u U)
    (hN : ∃ x ∈ U, u x ≠ 0)
    (hWall₁ : EqOn u 0 (frontier D₁)) (hWall₂ : EqOn u 0 (frontier D₂))
    (hGap : k ^ 2 < gap)
    (hEnergy : ∀ φ : Space3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ S →
      gap * (∫ x in S, φ x ^ 2) ≤
        ∫ x in S, ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2) :
    D₁ = D₂ := by
  have eliminate {Di Do : Set Space3} (hR : interior (closure Di) = Di) (hO : IsOpen Do)
      (hI : {x | level x < a} ⊆ Di) (hB : Do ⊆ {x | level x < b})
      (hi : EqOn u 0 (frontier Di)) (ho : EqOn u 0 (frontier Do)) :
      Do ⊆ Di := by
    let W := obstacleShell Di Do
    have hWopen : IsOpen W := isOpen_obstacleShell hO
    have hWcl : closure W ⊆ S :=
      (closure_obstacleShell_subset_closedLevelCollar hlevel hI hB).trans hCollar
    have hWsub : W ⊆ S := subset_closure.trans hWcl
    have hWU := hWsub.trans hSU
    suffices hDo : Do ⊆ closure Di by
      exact (interior_maximal hDo hO).trans_eq hR
    intro x hx
    by_contra hxDi
    have hxW : x ∈ W := ⟨hx, hxDi⟩
    have hNonzero : ∃ y ∈ W, u y ≠ 0 := by
      by_contra! hzero
      obtain ⟨y, hy, hny⟩ := hN
      have hNear : u =ᶠ[𝓝 x] 0 :=
        (hWopen.eventually_mem hxW).mono fun z hz => hzero z hz
      exact hny (eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hU hConn hSol
        (hWU hxW) hNear hy)
    have hMode : ClassicalDirichletMode k W u :=
      ⟨hSol.mono hWU, hSol.continuousOn.mono (hWcl.trans hSU),
        fun _ hz => (frontier_obstacleShell_subset Di Do hz).elim (fun h => ho h) (fun h => hi h), hNonzero⟩
    have hWcompact : IsCompact (closure W) :=
      isCompact_closure_obstacleShell_of_bounded_closedLevelCollar hlevel hI hB hBound
    exact hMode.not_of_nodalChamber_energy_gap hWopen hWcompact hS hWsub hGap hEnergy
  have hOpen₁ : IsOpen D₁ := hReg₁ ▸ isOpen_interior
  have hOpen₂ : IsOpen D₂ := hReg₂ ▸ isOpen_interior
  exact (eliminate hReg₂ hOpen₁ hCore₂ hUpper₁ hWall₂ hWall₁).antisymm
    (eliminate hReg₁ hOpen₂ hCore₁ hUpper₂ hWall₁ hWall₂)

end InverseScattering
