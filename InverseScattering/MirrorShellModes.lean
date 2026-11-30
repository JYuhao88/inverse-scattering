module

public import InverseScattering.ShellMatching
public import InverseScattering.MirrorStanding

/-! # Four real shell modes from a matched mirror-symmetric scattering pair -/

public section

open Set Filter Topology
open scoped Laplacian

set_option autoImplicit false

namespace InverseScattering

/-- A real classical Dirichlet mode at eigenvalue `k²`. -/
structure RealClassicalDirichletMode (k : ℝ) (Ω : Set Space3) (u : Space3 → ℝ) : Prop where
  equation : ∀ x ∈ Ω, ContDiffAt ℝ 2 u x ∧ Δ u x + k ^ 2 * u x = 0
  continuousUpTo : ContinuousOn u (closure Ω)
  zeroBoundary : EqOn u 0 (frontier Ω)
  nontrivial : ∃ x ∈ Ω, u x ≠ 0

/-- The two derivatives use the same exterior-facing vector and opposite sides
of the same ray. The exterior field supplies the boundary endpoint value. -/
structure RealShellNormalMatch (k : ℝ) (Ω Γ : Set Space3) (ν : Space3 → Space3)
    (u v : Space3 → ℝ) : Prop where
  mode : RealClassicalDirichletMode k Ω u
  normalMatch : ∀ x ∈ Γ, ∃ q : ℝ,
    HasDerivWithinAt (u ∘ normalRay x (ν x)) q (Iio 0) 0 ∧
    HasOuterNormalTrace v x (ν x) q

/-- Real linear projections commute with the real-coefficient Helmholtz equation. -/
theorem realHelmholtz_comp_CLM
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (hu : SolvesHelmholtzOn k u U) (L : ℂ →L[ℝ] ℝ) :
    ∀ x ∈ U, ContDiffAt ℝ 2 (L ∘ u) x ∧ Δ (L ∘ u) x + k ^ 2 * (L ∘ u) x = 0 := by
  intro x hx
  obtain ⟨hDiff, hEq⟩ := hu x hx
  refine ⟨L.contDiff.contDiffAt.comp x hDiff, ?_⟩
  rw [hDiff.laplacian_CLM_comp_left]
  change L (Δ u x) + (k ^ 2 : ℝ) • L (u x) = 0
  rw [← L.map_smul, ← L.map_add]
  have hMul : (k ^ 2 : ℝ) • u x = (k : ℂ) ^ 2 * u x := by simp [Complex.real_smul]
  rw [hMul, hEq, map_zero]

private theorem projectedShellNormalMatch_of_exteriorEqOn
    {k : ℝ} {inner outer : Set Space3} {u v : Space3 → ℂ}
    {ν : Space3 → Space3} (L : ℂ →L[ℝ] ℝ)
    (hInner : IsOpen inner) (hOuter : IsOpen outer) (hNested : closure inner ⊆ outer)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hu : SolvesHelmholtzOn k u (closure inner)ᶜ)
    (huCont : ContinuousOn u innerᶜ) (hvCont : ContinuousOn v outerᶜ)
    (huZero : EqOn u 0 (frontier inner)) (hvZero : EqOn v 0 (frontier outer))
    (hEq : EqOn u v (closure outer)ᶜ)
    (hNe : ∃ x ∈ obstacleShell inner outer, L (u x) ≠ 0) :
    RealShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν (L ∘ u) (L ∘ v) := by
  have hShellIn : obstacleShell inner outer ⊆ (closure inner)ᶜ := inter_subset_right
  have hClosure : closure (obstacleShell inner outer) ⊆ innerᶜ :=
    closure_minimal (hShellIn.trans (compl_subset_compl.mpr subset_closure)) hInner.isClosed_compl
  have hAccess : frontier outer ⊆ closure (closure outer)ᶜ :=
    fun x hx => mem_closure_of_eventually_outwardRay (hOutside x hx)
  have hOuterZero := outer_zeroBoundary_of_exterior_eqOn hOuter hNested hu hvCont hvZero
    hAccess hEq
  refine ⟨⟨realHelmholtz_comp_CLM (hu.mono hShellIn) L,
    L.continuous.comp_continuousOn (huCont.mono hClosure), ?_, hNe⟩, ?_⟩
  · have hZero := shell_zeroBoundary_of_exterior_eqOn hOuter hNested hu hvCont huZero hvZero
      hAccess hEq
    intro x hx
    simp [Function.comp_apply, hZero hx]
  · intro x hx
    have hxIn := outer_frontier_subset_inner_exterior hOuter hNested hx
    have hDiff := (realHelmholtz_comp_CLM hu L x hxIn).1.differentiableAt (by decide)
    have hRay := hasDerivAt_normalRay (n := ν x) hDiff.hasFDerivAt
    have hNear :
        (L ∘ v) ∘ normalRay x (ν x) =ᶠ[𝓝[>] (0 : ℝ)] (L ∘ u) ∘ normalRay x (ν x) :=
      (hOutside x hx).mono fun _ ht => congrArg L (hEq ht).symm
    have hAtZero :
        ((L ∘ v) ∘ normalRay x (ν x)) 0 = ((L ∘ u) ∘ normalRay x (ν x)) 0 := by
      simp [Function.comp_apply, hOuterZero hx, hvZero hx]
    exact ⟨_, hRay.hasDerivWithinAt,
      hRay.hasDerivWithinAt.congr_of_eventuallyEq hNear hAtZero⟩

/-- The real and imaginary parts of the even standing wave, followed by
those of the odd standing wave. -/
@[expose] def standingShellComponent (even odd : Space3 → ℂ) : Fin 4 → Space3 → ℝ :=
  ![fun x => (even x).re, fun x => (even x).im, fun x => (odd x).re, fun x => (odd x).im]

/-- Four independent real shell modes and their exterior normal traces. -/
structure MirrorClassicalShellModes (k : ℝ) (Ω Γ : Set Space3) (ν : Space3 → Space3)
    (ei oi eo oo : Space3 → ℂ) : Prop where
  independent : LinearIndependent ℝ (fun i : Fin 4 => fun x : Ω => standingShellComponent ei oi i x)
  matched : ∀ i : Fin 4,
    RealShellNormalMatch k Ω Γ ν (standingShellComponent ei oi i) (standingShellComponent eo oo i)
  fromShell : ∀ x ∈ Γ, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ Ω

/-- Assemble the four-mode conclusion from standing-wave independence and
equality of the standing solutions in the common exterior. -/
theorem mirrorClassicalShellModes_of_standingFields
    {k : ℝ} {inner outer : Set Space3} {ν : Space3 → Space3}
    {incE incO : Space3 → ℝ} {ei oi eo oo sei soi seo soo : Space3 → ℂ}
    {aei aoi aeo aoo : UnitSphere3 → ℂ}
    (hInner : IsOpen inner) (hOuter : IsOpen outer) (hNested : closure inner ⊆ outer)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hInside : ∀ x ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ outer)
    (hei : SoundSoftStandingField k inner incE ei sei aei)
    (hoi : SoundSoftStandingField k inner incO oi soi aoi)
    (heo : SoundSoftStandingField k outer incE eo seo aeo)
    (hoo : SoundSoftStandingField k outer incO oo soo aoo)
    (hEqE : EqOn ei eo (closure outer)ᶜ) (hEqO : EqOn oi oo (closure outer)ᶜ)
    (hIndependent : LinearIndependent ℝ
      ![fun x : obstacleShell inner outer => (ei x).re, fun x : obstacleShell inner outer => (ei x).im,
        fun x : obstacleShell inner outer => (oi x).re, fun x : obstacleShell inner outer => (oi x).im]) :
    MirrorClassicalShellModes k (obstacleShell inner outer) (frontier outer) ν ei oi eo oo := by
  have hParts : (fun i : Fin 4 => fun x : obstacleShell inner outer => standingShellComponent ei oi i x) =
      ![fun x : obstacleShell inner outer => (ei x).re, fun x : obstacleShell inner outer => (ei x).im,
        fun x : obstacleShell inner outer => (oi x).re, fun x : obstacleShell inner outer => (oi x).im] := by
    funext i x
    fin_cases i <;> rfl
  have hIndependent' := hParts ▸ hIndependent
  have hNZ (i : Fin 4) : ∃ x ∈ obstacleShell inner outer, standingShellComponent ei oi i x ≠ 0 := by
    by_contra! h
    exact hIndependent'.ne_zero i (funext fun x => h x x.property)
  have hEven (L : ℂ →L[ℝ] ℝ) (hNe : ∃ x ∈ obstacleShell inner outer, L (ei x) ≠ 0) :=
    projectedShellNormalMatch_of_exteriorEqOn L hInner hOuter hNested hOutside
      hei.equation hei.continuousUpTo heo.continuousUpTo hei.zeroBoundary heo.zeroBoundary hEqE hNe
  have hOdd (L : ℂ →L[ℝ] ℝ) (hNe : ∃ x ∈ obstacleShell inner outer, L (oi x) ≠ 0) :=
    projectedShellNormalMatch_of_exteriorEqOn L hInner hOuter hNested hOutside
      hoi.equation hoi.continuousUpTo hoo.continuousUpTo hoi.zeroBoundary hoo.zeroBoundary hEqO hNe
  refine ⟨hIndependent', ?_, ?_⟩
  · intro i
    fin_cases i
    · exact hEven Complex.reCLM (hNZ 0)
    · exact hEven Complex.imCLM (hNZ 1)
    · exact hOdd Complex.reCLM (hNZ 2)
    · exact hOdd Complex.imCLM (hNZ 3)
  · intro x hx
    have hFront := outer_frontier_subset_inner_exterior hOuter hNested hx
    exact (hInside x hx).and ((normalRay_tendstoWithin x (ν x) (Iio 0)).eventually
      (isClosed_closure.isOpen_compl.eventually_mem hFront))

private theorem mapsTo_exterior_of_preimage_eq (A : Space3 ≃ₗᵢ[ℝ] Space3)
    {D : Set Space3} (hSym : A ⁻¹' D = D) :
    MapsTo A (closure D)ᶜ (closure D)ᶜ := by
  have hClosure : A ⁻¹' closure D = closure D :=
    (A.toHomeomorph.preimage_closure D).trans (congrArg closure hSym)
  intro x hx hAx
  apply hx
  change x ∈ A ⁻¹' closure D at hAx
  rwa [hClosure] at hAx

/-- A single measured plane wave for a strictly nested mirror-symmetric
pair forces four independent real Dirichlet modes on the shell. The
even and odd normal traces match the corresponding exterior standing
fields on the outer surface. -/
theorem mirrorClassicalShellModes_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {u v su sv : Space3 → ℂ} {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (A : Space3 ≃ₗᵢ[ℝ] Space3)
    (hInv : Function.Involutive A) (hReverse : A (d : Space3) = -(d : Space3))
    (hSymIn : A ⁻¹' inner = inner) (hSymOut : A ⁻¹' outer = outer)
    (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hInnerNe : inner.Nonempty) (hBounded : Bornology.IsBounded inner)
    (hNested : closure inner ⊆ outer) (hShell : (obstacleShell inner outer).Nonempty)
    (hConnIn : IsPreconnected (closure inner)ᶜ) (hConnOut : IsPreconnected (closure outer)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessIn : frontier inner ⊆ closure (closure inner)ᶜ)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hInside : ∀ x ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ outer)
    (hu : SoundSoftPlaneWaveField k d inner u su a)
    (hv : SoundSoftPlaneWaveField k d outer v sv a) :
    MirrorClassicalShellModes k (obstacleShell inner outer) (frontier outer) ν
      (mirrorEven A u) (mirrorOdd A u) (mirrorEven A v) (mirrorOdd A v) := by
  have hExt : (closure outer)ᶜ ⊆ (closure inner)ᶜ :=
    compl_subset_compl.mpr (hNested.trans subset_closure)
  have hMapIn := mapsTo_exterior_of_preimage_eq A hSymIn
  have hMapOut := mapsTo_exterior_of_preimage_eq A hSymOut
  have hMapShell : MapsTo A (obstacleShell inner outer) (obstacleShell inner outer) := by
    intro x hx
    have hOuterMem : x ∈ A ⁻¹' outer := hSymOut.symm ▸ hx.1
    exact ⟨hOuterMem, hMapIn hx.2⟩
  have hEq := eqOn_total_of_same_scattered_farField hk hR isClosed_closure.isOpen_compl hConnOut
    hTail (hu.equation.mono hExt) hv.equation (hu.decomposition.mono hExt) hv.decomposition
    hu.farField hv.farField
  have hEqE : EqOn (mirrorEven A u) (mirrorEven A v) (closure outer)ᶜ := by
    intro x hx
    simp [mirrorEven, Function.comp_apply, hEq hx, hEq (hMapOut hx)]
  have hEqO : EqOn (mirrorOdd A u) (mirrorOdd A v) (closure outer)ᶜ := by
    intro x hx
    simp [mirrorOdd, Function.comp_apply, hEq hx, hEq (hMapOut hx)]
  obtain ⟨hei, hoi⟩ := soundSoftStandingFields_of_planeWave A hReverse hSymIn hu
  obtain ⟨heo, hoo⟩ := soundSoftStandingFields_of_planeWave A hReverse hSymOut hv
  have hIndependent := linearIndependent_four_mirrorStanding_parts hk hR A hInv hReverse hSymIn
    hInner hInnerNe hBounded hConnIn (hTail.trans hExt) hAccessIn (isOpen_obstacleShell hOuter)
    hShell inter_subset_right hMapShell hu
  exact mirrorClassicalShellModes_of_standingFields hInner hOuter hNested hOutside hInside
    hei hoi heo hoo hEqE hEqO hIndependent

end InverseScattering
