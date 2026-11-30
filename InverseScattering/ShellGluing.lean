module

public import InverseScattering.InterfaceGluing
public import InverseScattering.ShellMatching
import Mathlib.Topology.Piecewise

/-! # The physical converse to the strict shell reduction -/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

private theorem inner_frontier_subset_shell_frontier
    {inner outer : Set Space3} (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer)
    (hAccessInner : frontier inner ⊆ closure (closure inner)ᶜ) :
    frontier inner ⊆ frontier (obstacleShell inner outer) := by
  intro x hx
  have hInnerClose := frontier_subset_closure hx
  have hxOuter := hNested hInnerClose
  have hxClose : x ∈ closure (obstacleShell inner outer) := by
    simpa only [obstacleShell, inter_comm] using
      (hOuter.closure_inter ⟨hAccessInner hx, hxOuter⟩)
  rw [(isOpen_obstacleShell hOuter).frontier_eq]
  exact ⟨hxClose, fun h => h.2 hInnerClose⟩

private theorem outer_frontier_subset_shell_frontier_of_shellNormalMatch
    {k : ℝ} {inner outer : Set Space3} {ν : Space3 → Space3} {g w : Space3 → ℂ}
    (hOuter : IsOpen outer)
    (hMatch : ShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν g w) :
    frontier outer ⊆ frontier (obstacleShell inner outer) := by
  intro x hx
  have hxClose := mem_closure_of_tendsto (normalRay_tendstoWithin x (ν x) (Iio 0))
    (hMatch.fromShell x hx)
  rw [(isOpen_obstacleShell hOuter).frontier_eq]
  exact ⟨hxClose, fun hy => (hOuter.frontier_eq ▸ hx).2 hy.1⟩

/-- A shell mode with the actual exterior normal trace glues to the outer
total field. The explicit glued field is a sound-soft solution for the inner
obstacle and has the same far-field amplitude as the outer solution. Only
C² representatives at the interface are required of the two pieces. -/
theorem soundSoftPlaneWaveField_piecewise_of_shellNormalMatch
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    [DecidablePred (· ∈ outer)] {w v sv g : Space3 → ℂ}
    {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hR : 0 ≤ R) (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessInner : frontier inner ⊆ closure (closure inner)ᶜ)
    (hWall : HasWallTangents (frontier outer) ν)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hTrace : ∀ x ∈ frontier outer, HasOuterNormalTrace v x (ν x) (g x))
    (hReg : ∀ x ∈ frontier outer, ContDiffAt ℝ 2 w x ∧ ContDiffAt ℝ 2 v x)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hMatch : ShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν g w) :
    SoundSoftPlaneWaveField k d inner (outer.piecewise w v)
      (outer.piecewise w v - planeWave k d) a := by
  let u := outer.piecewise w v
  let U := (closure inner)ᶜ
  have hU : IsOpen U := isClosed_closure.isOpen_compl
  have hinFront := inner_frontier_subset_shell_frontier hOuter hNested hAccessInner
  have houtFront := outer_frontier_subset_shell_frontier_of_shellNormalMatch hOuter hMatch
  have hSameValue : EqOn w v (frontier outer) := by
    intro x hx
    exact (hMatch.mode.zeroBoundary (houtFront hx)).trans (hv.zeroBoundary hx).symm
  have hSameNormal (x : Space3) (hx : x ∈ frontier outer) :
      fderiv ℝ w x (ν x) = fderiv ℝ v x (ν x) := by
    have hwFull := hasDerivAt_normalRay (n := ν x)
      ((hReg x hx).1.differentiableAt (by decide)).hasFDerivAt
    have hvFull := hasDerivAt_normalRay (n := ν x)
      ((hReg x hx).2.differentiableAt (by decide)).hasFDerivAt
    have hwOne := hwFull.hasDerivWithinAt.derivWithin (uniqueDiffWithinAt_Iio (0 : ℝ))
    have hvOne := hvFull.hasDerivWithinAt.derivWithin (uniqueDiffWithinAt_Ioi (0 : ℝ))
    have hwTrace := (hMatch.normalTrace x hx).derivWithin (uniqueDiffWithinAt_Iio (0 : ℝ))
    have hvTrace := (hTrace x hx).derivWithin (uniqueDiffWithinAt_Ioi (0 : ℝ))
    exact hwOne.symm.trans (hwTrace.trans (hvTrace.symm.trans hvOne))
  have hInEq : SolvesHelmholtzOn k w (U ∩ outer) := by
    simpa only [U, obstacleShell, inter_comm] using hMatch.mode.equation
  have hEquation : SolvesHelmholtzOn k u U := by
    exact solvesHelmholtzOn_piecewise_of_cauchy_match hU hOuter
      (hWall.inter_open_left hU) (fun x hx => mem_closure_of_eventually_outwardRay (hOutside x hx.2))
      hInEq (hv.equation.mono inter_subset_right) (fun x hx => hReg x hx.2)
      (hSameValue.mono inter_subset_right) (fun x hx => hSameNormal x hx.2)
  have hLeftClosure : innerᶜ ∩ closure outer ⊆ closure (obstacleShell inner outer) := by
    intro x hx
    by_cases hxOuter : x ∈ outer
    · by_cases hxClose : x ∈ closure inner
      · exact frontier_subset_closure (hinFront (hInner.frontier_eq.symm ▸ ⟨hxClose, hx.1⟩))
      · exact subset_closure ⟨hxOuter, hxClose⟩
    · exact frontier_subset_closure (houtFront (hOuter.frontier_eq.symm ▸ ⟨hx.2, hxOuter⟩))
  have hRightClosure : innerᶜ ∩ closure outerᶜ ⊆ outerᶜ := by
    rw [hOuter.isClosed_compl.closure_eq]
    exact inter_subset_right
  have hCont : ContinuousOn u innerᶜ :=
    ContinuousOn.piecewise (fun x hx => hSameValue hx.2)
      (hMatch.mode.continuousUpTo.mono hLeftClosure) (hv.continuousUpTo.mono hRightClosure)
  have hBoundary : EqOn u 0 (frontier inner) := by
    intro x hx
    rw [show u x = w x from piecewise_eq_of_mem _ _ _ (hNested (frontier_subset_closure hx))]
    exact hMatch.mode.zeroBoundary (hinFront hx)
  have hExterior : EqOn u v (closure outer)ᶜ :=
    fun x hx => piecewise_eq_of_notMem _ _ _ (fun h => hx (subset_closure h))
  have hScatter : EqOn (u - planeWave k d) sv (closure outer)ᶜ := by
    intro x hx
    simp only [Pi.sub_apply, hExterior hx, hv.decomposition hx, Pi.add_apply, add_sub_cancel_left]
  have hFar : HasPhysicalFarField k (u - planeWave k d) a := by
    apply (show HasFarField _ _ _ _ _ from hv.farField).congr_field
    have hRad : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
      tendsto_fst.eventually (eventually_gt_atTop R)
    filter_upwards [hRad] with p hp
    have hx : p.1 • (p.2 : Space3) ∈ (closure outer)ᶜ := hTail (by
      simpa only [mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2] using hp)
    exact (hScatter hx).symm
  refine ⟨hEquation, hCont, hBoundary, ?_, hFar⟩
  intro x _
  simp only [Pi.add_apply, Pi.sub_apply, ← add_sub_assoc, add_sub_cancel_left]

/-- For a fixed exterior sound-soft field, equal far fields are equivalent
to an actual shell normal match with C² representatives at the outer wall. -/
theorem exists_soundSoft_match_iff_exists_shellNormalMatch
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3} {v sv g : Space3 → ℂ}
    {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer) (hShell : (obstacleShell inner outer).Nonempty)
    (hConnIn : IsPreconnected (closure inner)ᶜ) (hConnOut : IsPreconnected (closure outer)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessInner : frontier inner ⊆ closure (closure inner)ᶜ)
    (hWall : HasWallTangents (frontier outer) ν)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hInside : ∀ x ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ outer)
    (hTrace : ∀ x ∈ frontier outer, HasOuterNormalTrace v x (ν x) (g x))
    (hOuterReg : ∀ x ∈ frontier outer, ContDiffAt ℝ 2 v x)
    (hv : SoundSoftPlaneWaveField k d outer v sv a) :
    (∃ u su, SoundSoftPlaneWaveField k d inner u su a) ↔
      ∃ w : Space3 → ℂ, ShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν g w ∧
        ∀ x ∈ frontier outer, ContDiffAt ℝ 2 w x := by
  constructor
  · rintro ⟨u, su, hu⟩
    exact ⟨u, shellNormalMatch_of_same_farField hk hR hInner hOuter hNested hShell
      hConnIn hConnOut hTail hu hv hOutside hInside hTrace,
      fun x hx => (hu.equation x (outer_frontier_subset_inner_exterior hOuter hNested hx)).1⟩
  · rintro ⟨w, hMatch, hInnerReg⟩
    classical
    exact ⟨_, _, soundSoftPlaneWaveField_piecewise_of_shellNormalMatch hR hInner hOuter
      hNested hTail hAccessInner hWall hOutside hTrace
      (fun x hx => ⟨hInnerReg x hx, hOuterReg x hx⟩) hv hMatch⟩

end InverseScattering
