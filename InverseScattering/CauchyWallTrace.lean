module

public import InverseScattering.WallCauchyJets
public import InverseScattering.CauchyPaste
public import InverseScattering.MirrorShellModes

/-! # Cauchy uniqueness and independent Neumann traces on a wall patch -/

public section

open Set Filter Topology
open scoped Laplacian

set_option autoImplicit false

namespace InverseScattering

/-- Zero Cauchy data on a smooth wall inside a connected neighborhood
force the Helmholtz field to vanish in that neighborhood. -/
theorem eqOn_zero_of_helmholtz_of_wall_outerNormalTrace
    {k : ℝ} {U D : Set Space3} {ν : Space3 → Space3} {f : Space3 → ℂ}
    (hk : 0 < k) (hU : IsOpen U) (hConn : IsPreconnected U) (hD : IsOpen D)
    (hLeft : (U ∩ D).Nonempty) (hRight : (U ∩ (closure D)ᶜ).Nonempty)
    (hWall : HasWallTangents (U ∩ frontier D) ν) (hf : SolvesHelmholtzOn k f U)
    (hZero : EqOn f 0 (U ∩ frontier D))
    (hNormal : ∀ x ∈ U ∩ frontier D, HasOuterNormalTrace f x (ν x) 0) :
    EqOn f 0 U :=
  eqOn_zero_of_helmholtz_of_vanishing_wall_two_jets hk hU hConn hD hLeft hRight hf
    (helmholtz_zero_jet_of_wall_outerNormalTrace hWall inter_subset_left hf hZero hNormal)

private theorem complexify_realHelmholtz
    {k : ℝ} {U : Set Space3} {f : Space3 → ℝ}
    (hf : ∀ x ∈ U, ContDiffAt ℝ 2 f x ∧ Δ f x + k ^ 2 * f x = 0) :
    SolvesHelmholtzOn k (Complex.ofRealCLM ∘ f) U := by
  intro x hx
  obtain ⟨hDiff, hEq⟩ := hf x hx
  refine ⟨Complex.ofRealCLM.contDiff.contDiffAt.comp x hDiff, ?_⟩
  rw [hDiff.laplacian_CLM_comp_left]
  simpa only [Function.comp_apply, Complex.ofRealCLM_apply, Complex.ofReal_add,
    Complex.ofReal_mul, Complex.ofReal_pow, Complex.ofReal_zero] using
    congrArg (fun r : ℝ => (r : ℂ)) hEq

private theorem complexify_outerNormalTrace
    {f : Space3 → ℝ} {x n : Space3} {q : ℝ} (h : HasOuterNormalTrace f x n q) :
    HasOuterNormalTrace (Complex.ofRealCLM ∘ f) x n (q : ℂ) :=
  Complex.ofRealCLM.hasFDerivAt.comp_hasDerivWithinAt 0 h

/-- Real-valued wall Cauchy uniqueness, with the real Helmholtz equation
and the physical one-sided normal trace. -/
theorem eqOn_zero_of_real_helmholtz_of_wall_outerNormalTrace
    {k : ℝ} {U D : Set Space3} {ν : Space3 → Space3} {f : Space3 → ℝ}
    (hk : 0 < k) (hU : IsOpen U) (hConn : IsPreconnected U) (hD : IsOpen D)
    (hLeft : (U ∩ D).Nonempty) (hRight : (U ∩ (closure D)ᶜ).Nonempty)
    (hWall : HasWallTangents (U ∩ frontier D) ν)
    (hf : ∀ x ∈ U, ContDiffAt ℝ 2 f x ∧ Δ f x + k ^ 2 * f x = 0)
    (hZero : EqOn f 0 (U ∩ frontier D))
    (hNormal : ∀ x ∈ U ∩ frontier D, HasOuterNormalTrace f x (ν x) 0) :
    EqOn f 0 U := by
  have hComplexZero : EqOn (Complex.ofRealCLM ∘ f) 0 (U ∩ frontier D) := by
    intro x hx
    simp [Function.comp_apply, hZero hx]
  have hComplexNormal (x : Space3) (hx : x ∈ U ∩ frontier D) :
      HasOuterNormalTrace (Complex.ofRealCLM ∘ f) x (ν x) 0 := by
    simpa only [Complex.ofReal_zero] using complexify_outerNormalTrace (hNormal x hx)
  have h := eqOn_zero_of_helmholtz_of_wall_outerNormalTrace hk hU hConn hD hLeft hRight
    hWall (complexify_realHelmholtz hf) hComplexZero hComplexNormal
  intro x hx
  simpa only [Function.comp_apply, Pi.zero_apply, Complex.ofRealCLM_apply,
    Complex.ofReal_re, Complex.zero_re] using congrArg Complex.re (h hx)

private theorem complexified_sum_solvesHelmholtzOn {ι : Type*}
    {k : ℝ} {U : Set Space3} {u : ι → Space3 → ℝ}
    (hu : ∀ i, ∀ x ∈ U, ContDiffAt ℝ 2 (u i) x ∧ Δ (u i) x + k ^ 2 * u i x = 0)
    (c : ι → ℝ) (s : Finset ι) :
    SolvesHelmholtzOn k (fun x => ((∑ i ∈ s, c i * u i x : ℝ) : ℂ)) U := by
  classical
  have hSum : SolvesHelmholtzOn k
      (∑ i ∈ s, (c i : ℂ) • (Complex.ofRealCLM ∘ u i)) U := by
    induction s using Finset.induction_on with
    | empty =>
      rw [Finset.sum_empty]
      intro x _
      exact ⟨contDiffAt_const, by simp [Pi.zero_def]⟩
    | @insert i s hi ih =>
      rw [Finset.sum_insert hi]
      exact ((complexify_realHelmholtz (hu i)).smul (c i : ℂ)).add ih
  have hEq : (fun x => ((∑ i ∈ s, c i * u i x : ℝ) : ℂ)) =
      (∑ i ∈ s, (c i : ℂ) • (Complex.ofRealCLM ∘ u i)) := by
    funext x
    simp only [Complex.ofReal_sum, Complex.ofReal_mul, Finset.sum_apply,
      Function.comp_apply, Complex.ofRealCLM_apply, Pi.smul_apply, smul_eq_mul]
  rwa [hEq]

/-- Real Helmholtz fields that are independent on one observation region and
have zero Dirichlet data on an interior wall have independent Neumann data
on any regular two-sided patch of that wall. -/
theorem linearIndependent_wallNormalTrace_of_realHelmholtz
    {ι : Type*} [Fintype ι] {k : ℝ} {U V L D : Set Space3} {ν : Space3 → Space3}
    {u : ι → Space3 → ℝ} {q : ι → (L ∩ frontier D : Set Space3) → ℝ}
    (hk : 0 < k) (hU : IsOpen U) (hUConn : IsPreconnected U) (hVU : V ⊆ U)
    (hL : IsOpen L) (hLConn : IsPreconnected L) (hLU : L ⊆ U) (hD : IsOpen D)
    (hLeft : (L ∩ D).Nonempty) (hRight : (L ∩ (closure D)ᶜ).Nonempty)
    (hWall : HasWallTangents (L ∩ frontier D) ν)
    (hu : ∀ i, ∀ x ∈ U, ContDiffAt ℝ 2 (u i) x ∧ Δ (u i) x + k ^ 2 * u i x = 0)
    (hDir : ∀ i, EqOn (u i) 0 (L ∩ frontier D))
    (hNormal : ∀ i (x : (L ∩ frontier D : Set Space3)), HasOuterNormalTrace (u i) x (ν x) (q i x))
    (hInd : LinearIndependent ℝ (fun i => fun x : V => u i x)) :
    LinearIndependent ℝ q := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c hRel
  let w (x : Space3) : ℂ := ((∑ i, c i * u i x : ℝ) : ℂ)
  have hPDE : SolvesHelmholtzOn k w U := complexified_sum_solvesHelmholtzOn hu c Finset.univ
  have hZero : EqOn w 0 (L ∩ frontier D) := by
    intro x hx
    have hz (i : ι) : u i x = 0 := hDir i hx
    simp [w, hz]
  have hTrace (x : Space3) (hx : x ∈ L ∩ frontier D) :
      HasOuterNormalTrace w x (ν x) 0 := by
    let xx : (L ∩ frontier D : Set Space3) := ⟨x, hx⟩
    have hOne (i : ι) :
        HasDerivWithinAt (fun t => c i * u i (normalRay x (ν x) t))
          (c i * q i xx) (Ioi 0) 0 :=
      (hNormal i xx).const_mul (c i)
    have hSum : HasDerivWithinAt (fun t => ∑ i, c i * u i (normalRay x (ν x) t))
        (∑ i, c i * q i xx) (Ioi 0) 0 :=
      HasDerivWithinAt.fun_sum fun i _ => hOne i
    have hEval := congrArg (fun g : (L ∩ frontier D : Set Space3) → ℝ => g xx) hRel
    have hVal : (∑ i, c i * q i xx) = 0 := by
      simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] using hEval
    rw [hVal] at hSum
    simpa only [w, Complex.ofReal_zero, Function.comp_def, Complex.ofRealCLM_apply] using
      (complexify_outerNormalTrace (f := fun y => ∑ i, c i * u i y) hSum)
  have hLocalZero := eqOn_zero_of_helmholtz_of_wall_outerNormalTrace hk hL hLConn hD hLeft hRight
    hWall (hPDE.mono hLU) hZero hTrace
  obtain ⟨x₀, hx₀⟩ := hLeft
  have hNear : w =ᶠ[𝓝 x₀] 0 := (hL.eventually_mem hx₀.1).mono fun _ hy => hLocalZero hy
  have hGlobalZero := eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hU hUConn hPDE
    (hLU hx₀.1) hNear
  apply (Fintype.linearIndependent_iff.mp hInd) c
  funext x
  have hAt := congrArg Complex.re (hGlobalZero (hVU x.property))
  simpa only [w, Pi.zero_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    Complex.ofReal_re, Complex.zero_re] using hAt

/-- The four shell modes furnished by a mirror-symmetric match have
independent Neumann traces on every regular two-sided outer wall patch.
Their scalar traces are the normal derivatives of the matched exterior
standing modes. -/
theorem exists_independent_mirrorShellWallNormalTraces
    {k : ℝ} {inner outer L : Set Space3} {ν : Space3 → Space3}
    {ei oi eo oo : Space3 → ℂ}
    (hk : 0 < k) (hOuter : IsOpen outer)
    (hConn : IsPreconnected (closure inner)ᶜ)
    (hL : IsOpen L) (hLConn : IsPreconnected L) (hLU : L ⊆ (closure inner)ᶜ)
    (hLeft : (L ∩ outer).Nonempty) (hRight : (L ∩ (closure outer)ᶜ).Nonempty)
    (hWall : HasWallTangents (L ∩ frontier outer) ν)
    (he : SolvesHelmholtzOn k ei (closure inner)ᶜ)
    (ho : SolvesHelmholtzOn k oi (closure inner)ᶜ)
    (hModes : MirrorClassicalShellModes k (obstacleShell inner outer) (frontier outer) ν
      ei oi eo oo) :
    ∃ q : Fin 4 → (L ∩ frontier outer : Set Space3) → ℝ,
      LinearIndependent ℝ q ∧ ∀ (i : Fin 4) (x : (L ∩ frontier outer : Set Space3)),
      HasOuterNormalTrace (standingShellComponent eo oo i) x (ν x) (q i x) := by
  let u := standingShellComponent ei oi
  let q (i : Fin 4) (x : (L ∩ frontier outer : Set Space3)) : ℝ :=
    fderiv ℝ (u i) x (ν x)
  have hReal (i : Fin 4) (x : Space3) (hx : x ∈ (closure inner)ᶜ) :
      ContDiffAt ℝ 2 (u i) x ∧ Δ (u i) x + k ^ 2 * u i x = 0 := by
    fin_cases i
    · exact realHelmholtz_comp_CLM he Complex.reCLM x hx
    · exact realHelmholtz_comp_CLM he Complex.imCLM x hx
    · exact realHelmholtz_comp_CLM ho Complex.reCLM x hx
    · exact realHelmholtz_comp_CLM ho Complex.imCLM x hx
  have hRay (i : Fin 4) (x : (L ∩ frontier outer : Set Space3)) :
      HasDerivAt (u i ∘ normalRay x (ν x)) (q i x) 0 :=
    hasDerivAt_normalRay ((hReal i x (hLU x.property.1)).1.differentiableAt (by decide)).hasFDerivAt
  refine ⟨q, ?_, ?_⟩
  · refine linearIndependent_wallNormalTrace_of_realHelmholtz hk isClosed_closure.isOpen_compl
      hConn (V := obstacleShell inner outer) inter_subset_right hL hLConn hLU hOuter
      hLeft hRight hWall hReal ?_ (fun i x => (hRay i x).hasDerivWithinAt) hModes.independent
    intro i x hx
    have hClose : x ∈ closure (obstacleShell inner outer) :=
      mem_closure_of_tendsto (normalRay_tendstoWithin x (ν x) (Iio 0)) (hModes.fromShell x hx.2)
    have hOutside : x ∉ obstacleShell inner outer :=
      fun h => (hOuter.frontier_eq ▸ hx.2).2 h.1
    have hFront : x ∈ frontier (obstacleShell inner outer) := by
      rw [(isOpen_obstacleShell (inner := inner) hOuter).frontier_eq]
      exact ⟨hClose, hOutside⟩
    exact (hModes.matched i).mode.zeroBoundary hFront
  · intro i x
    obtain ⟨r, hInside, hOutside⟩ := (hModes.matched i).normalMatch x x.property.2
    have hSide := uniqueDiffWithinAt_Iio (0 : ℝ)
    have hr : r = q i x := (hInside.derivWithin hSide).symm.trans
      ((hRay i x).hasDerivWithinAt.derivWithin hSide)
    rwa [hr] at hOutside

/-- One measured plane wave for a mirror-symmetric nested pair gives
four independent real exterior Neumann traces on each regular outer
wall patch. -/
theorem exists_independent_mirrorShellWallNormalTraces_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer L : Set Space3}
    {u v su sv : Space3 → ℂ} {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (A : Space3 ≃ₗᵢ[ℝ] Space3)
    (hInv : Function.Involutive A) (hReverse : A (d : Space3) = -(d : Space3))
    (hSymIn : A ⁻¹' inner = inner) (hSymOut : A ⁻¹' outer = outer)
    (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hInnerNe : inner.Nonempty) (hBounded : Bornology.IsBounded inner)
    (hNested : closure inner ⊆ outer)
    (hConnIn : IsPreconnected (closure inner)ᶜ) (hConnOut : IsPreconnected (closure outer)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessIn : frontier inner ⊆ closure (closure inner)ᶜ)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hInside : ∀ x ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ outer)
    (hL : IsOpen L) (hLConn : IsPreconnected L) (hLU : L ⊆ (closure inner)ᶜ)
    (hLeft : (L ∩ outer).Nonempty) (hRight : (L ∩ (closure outer)ᶜ).Nonempty)
    (hWall : HasWallTangents (L ∩ frontier outer) ν)
    (hu : SoundSoftPlaneWaveField k d inner u su a)
    (hv : SoundSoftPlaneWaveField k d outer v sv a) :
    ∃ q : Fin 4 → (L ∩ frontier outer : Set Space3) → ℝ,
      LinearIndependent ℝ q ∧ ∀ (i : Fin 4) (x : (L ∩ frontier outer : Set Space3)),
      HasOuterNormalTrace (standingShellComponent (mirrorEven A v) (mirrorOdd A v) i)
        x (ν x) (q i x) := by
  have hShell : (obstacleShell inner outer).Nonempty := by
    obtain ⟨x, hx⟩ := hLeft
    exact ⟨x, hx.2, hLU hx.1⟩
  have hModes := mirrorClassicalShellModes_of_same_farField hk hR A hInv hReverse
    hSymIn hSymOut hInner hOuter hInnerNe hBounded hNested hShell hConnIn hConnOut
    hTail hAccessIn hOutside hInside hu hv
  have hClosure : A ⁻¹' closure inner = closure inner := by
    simpa only [LinearIsometryEquiv.coe_toHomeomorph, hSymIn] using
      A.toHomeomorph.preimage_closure inner
  have hExt : A ⁻¹' (closure inner)ᶜ = (closure inner)ᶜ := by rw [preimage_compl, hClosure]
  exact exists_independent_mirrorShellWallNormalTraces hk hOuter hConnIn hL hLConn
    hLU hLeft hRight hWall (mirrorEven_solvesHelmholtzOn A hExt hu.equation)
    (mirrorOdd_solvesHelmholtzOn A hExt hu.equation) hModes

end InverseScattering
