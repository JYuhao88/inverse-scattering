module

public import InverseScattering.MirrorShellModes
public import InverseScattering.VariationalShellMatching

/-! # Four mirror shell modes as actual L² and Dirichlet energy classes -/

public noncomputable section

open Set Filter MeasureTheory Topology
open scoped ContDiff Laplacian NNReal

set_option autoImplicit false

namespace InverseScattering

/-- On an open shell, an almost-everywhere relation between continuous
representatives is a relation at every point of the shell. -/
theorem linearIndependent_shellL2_of_ae_eq
    {𝕜 F ι : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup F]
    [NormedSpace 𝕜 F] [Fintype ι] {Ω : Set Space3}
    {u : ι → Space3 → F} {U : ι → Lp F 2 (volume.restrict Ω)}
    (hOpen : IsOpen Ω) (hCont : ∀ i, ContinuousOn (u i) Ω)
    (hRep : ∀ i, (U i : Space3 → F) =ᵐ[volume.restrict Ω] u i)
    (hLI : LinearIndependent 𝕜 (fun i => fun x : Ω => u i x)) :
    LinearIndependent 𝕜 U := by
  classical
  rw [Fintype.linearIndependent_iff] at hLI ⊢
  intro c hSum
  have hRepSum : ((∑ i, c i • U i : Lp F 2 (volume.restrict Ω)) : Space3 → F) =ᵐ[
      volume.restrict Ω] (∑ i, c i • u i) :=
    (Lp.coeFn_finsetSum _ _).trans <| eventuallyEq_sum fun i _ =>
      (Lp.coeFn_smul _ _).trans ((hRep i).mono fun x hx => by simp [hx])
  have hZero := hRepSum.symm.trans (hSum ▸ Lp.coeFn_zero F 2 (volume.restrict Ω))
  have hContSum : ContinuousOn (∑ i, c i • u i) Ω := by
    rw [show (∑ i, c i • u i) = (fun x => ∑ i, c i • u i x) from
      funext fun x => by simp]
    exact continuousOn_finsetSum _ fun i _ => continuousOn_const.smul (hCont i)
  have hEq := Measure.eqOn_open_of_ae_eq hZero hOpen hContSum continuousOn_const
  apply hLI c
  funext x
  simpa using hEq x.property

/-- The four independent classical real modes give four independent classes
in the actual restricted real (L^2) space. -/
theorem MirrorClassicalShellModes.independent_realL2
    {k : ℝ} {Ω Γ : Set Space3} {ν : Space3 → Space3} {ei oi eo oo : Space3 → ℂ}
    (h : MirrorClassicalShellModes k Ω Γ ν ei oi eo oo)
    (hOpen : IsOpen Ω) (hb : Bornology.IsBounded Ω) :
    ∃ U : Fin 4 → Lp ℝ 2 (volume.restrict Ω),
      (∀ i, (U i : Space3 → ℝ) =ᵐ[volume.restrict Ω] standingShellComponent ei oi i) ∧
        LinearIndependent ℝ U := by
  let : IsFiniteMeasure (volume.restrict Ω) :=
    isFiniteMeasure_restrict.mpr hb.measure_lt_top.ne
  have hIn : ∀ᵐ x ∂volume.restrict Ω, x ∈ Ω := self_mem_ae_restrict hOpen.measurableSet
  have hMem (i : Fin 4) :
      MemLp (standingShellComponent ei oi i) 2 (volume.restrict Ω) := by
    have hc := (h.matched i).mode.continuousUpTo
    obtain ⟨C, hC⟩ := hb.isCompact_closure.exists_bound_of_continuousOn hc
    exact MemLp.of_bound ((hc.mono subset_closure).aestronglyMeasurable hOpen.measurableSet) C
      (hIn.mono fun x hx => hC x (subset_closure hx))
  let U (i : Fin 4) : Lp ℝ 2 (volume.restrict Ω) := (hMem i).toLp _
  have hRep (i : Fin 4) :
      (U i : Space3 → ℝ) =ᵐ[volume.restrict Ω] standingShellComponent ei oi i :=
    (hMem i).coeFn_toLp
  exact ⟨U, hRep, linearIndependent_shellL2_of_ae_eq hOpen
    (fun i => (h.matched i).mode.continuousUpTo.mono subset_closure) hRep h.independent⟩

/-- The embedding of a real classical field in the complex field space
preserves the equation and the Dirichlet boundary data. -/
theorem RealClassicalDirichletMode.complexify {k : ℝ}
    {Ω : Set Space3} {f : Space3 → ℝ} (hf : RealClassicalDirichletMode k Ω f) :
    ClassicalDirichletMode k Ω (Complex.ofRealCLM ∘ f) := by
  refine ⟨?_, Complex.ofRealCLM.continuous.comp_continuousOn hf.continuousUpTo, ?_, ?_⟩
  · intro x hx
    obtain ⟨hDiff, hEq⟩ := hf.equation x hx
    refine ⟨Complex.ofRealCLM.contDiff.contDiffAt.comp x hDiff, ?_⟩
    rw [hDiff.laplacian_CLM_comp_left]
    simpa only [Function.comp_apply, Complex.ofRealCLM_apply, Complex.ofReal_add,
      Complex.ofReal_mul, Complex.ofReal_pow, Complex.ofReal_zero] using
      congrArg (fun r : ℝ => (r : ℂ)) hEq
  · intro x hx
    simp [hf.zeroBoundary hx]
  · obtain ⟨x, hx, hNe⟩ := hf.nontrivial
    exact ⟨x, hx, fun hEq => hNe (Complex.ofReal_injective (hEq.trans Complex.ofReal_zero.symm))⟩

/-- A real-valued independent family stays independent over complex scalars
after embedding, by separating real and imaginary coefficients. -/
theorem linearIndependent_complexify_of_real {ι X : Type*} [Fintype ι] {f : ι → X → ℝ}
    (hf : LinearIndependent ℝ f) :
    LinearIndependent ℂ (fun i => Complex.ofRealCLM ∘ f i) := by
  rw [Fintype.linearIndependent_iff] at hf ⊢
  intro c hSum i
  have hRe : ∑ j, (c j).re • f j = 0 := by
    funext x
    simpa [Complex.mul_re] using congrArg Complex.re (congrFun hSum x)
  have hIm : ∑ j, (c j).im • f j = 0 := by
    funext x
    simpa [Complex.mul_im] using congrArg Complex.im (congrFun hSum x)
  exact Complex.ext (hf _ hRe i) (hf _ hIm i)

/-- Four variational Dirichlet eigenfunctions at (k^2) with independent
mass classes, represented by the original real mirror components. -/
theorem MirrorClassicalShellModes.variational_modes
    {k : ℝ} {Ω Γ : Set Space3} {ν : Space3 → Space3} {ei oi eo oo : Space3 → ℂ}
    {ρ : Space3 → ℝ} {G : ℝ≥0} (h : MirrorClassicalShellModes k Ω Γ ν ei oi eo oo)
    (hb : Bornology.IsBounded Ω) (hρ : ContDiff ℝ ∞ ρ) (hpos : Ω = {x | 0 < ρ x})
    (hreg : ∀ x ∈ frontier Ω, fderiv ℝ ρ x ≠ 0)
    (hgrad : ∀ i : Fin 4, ∀ x ∈ Ω, ‖fderiv ℝ (standingShellComponent ei oi i) x‖ ≤ (G : ℝ)) :
    ∃ U : Fin 4 → ShellEnergyData Ω,
      (∀ i, RepresentsShellEnergy (U i) (Complex.ofRealCLM ∘ standingShellComponent ei oi i) ∧
        VariationalShellMode k Ω (U i)) ∧
      LinearIndependent ℂ (fun i => (U i).1) := by
  have hOpen : IsOpen Ω := by rw [hpos]; exact isOpen_lt continuous_const hρ.continuous
  let f (i : Fin 4) := standingShellComponent ei oi i
  let g (i : Fin 4) := Complex.ofRealCLM ∘ f i
  have hClassical (i : Fin 4) : ClassicalDirichletMode k Ω (g i) :=
    (h.matched i).mode.complexify
  have hBound (i : Fin 4) (x : Space3) (hx : x ∈ Ω) : ‖fderiv ℝ (g i) x‖ ≤ (G : ℝ) := by
    have hd := ((h.matched i).mode.equation x hx).1.differentiableAt (by decide)
    rw [show g i = Complex.ofRealCLM ∘ f i from rfl,
      (Complex.ofRealCLM.hasFDerivAt.comp x hd.hasFDerivAt).fderiv]
    have hNorm : ‖Complex.ofRealCLM.comp (fderiv ℝ (f i) x)‖ ≤ ‖fderiv ℝ (f i) x‖ := by
      apply ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
      intro v
      simpa only [ContinuousLinearMap.comp_apply, Complex.ofRealCLM_apply, Complex.norm_real]
        using (fderiv ℝ (f i) x).le_opNorm v
    exact hNorm.trans (hgrad i x hx)
  choose U hU hUVar using fun i =>
    (hClassical i).variational_of_regularDefiningFunction hb hρ hpos hreg (hBound i)
  exact ⟨U, fun i => ⟨hU i, hUVar i⟩,
    linearIndependent_shellL2_of_ae_eq hOpen
      (fun i => (hClassical i).continuousUpTo.mono subset_closure)
      (fun i => (hU i).value) (linearIndependent_complexify_of_real h.independent)⟩

set_option maxHeartbeats 400000 in
/-- Isometric reflection, the normalized standing combinations, and real or
imaginary projection preserve a common bound for the total field derivative. -/
theorem norm_fderiv_standingShellComponent_le
    {Ω : Set Space3} {u : Space3 → ℂ} {G : ℝ≥0}
    (A : Space3 ≃ₗᵢ[ℝ] Space3) (hMaps : MapsTo A Ω Ω)
    (hu : ∀ x ∈ Ω, DifferentiableAt ℝ u x)
    (hGrad : ∀ x ∈ Ω, ‖fderiv ℝ u x‖ ≤ (G : ℝ)) :
    ∀ i : Fin 4, ∀ x ∈ Ω,
      ‖fderiv ℝ (standingShellComponent (mirrorEven A u) (mirrorOdd A u) i) x‖ ≤ (G : ℝ) := by
  intro i x hx
  let L := A.toContinuousLinearEquiv.toContinuousLinearMap
  let D := fderiv ℝ u x
  let DA := (fderiv ℝ u (A x)).comp L
  have hd : HasFDerivAt u D x := (hu x hx).hasFDerivAt
  have hdA : HasFDerivAt (u ∘ A) DA x :=
    (hu (A x) (hMaps hx)).hasFDerivAt.comp x L.hasFDerivAt
  have hDA (w : Space3) : ‖DA w‖ ≤ (G : ℝ) * ‖w‖ :=
    ((fderiv ℝ u (A x)).le_opNorm (A w)).trans
      (by simpa using mul_le_mul_of_nonneg_right (hGrad (A x) (hMaps hx)) (norm_nonneg w))
  have hD (w : Space3) : ‖D w‖ ≤ (G : ℝ) * ‖w‖ :=
    (D.le_opNorm w).trans (mul_le_mul_of_nonneg_right (hGrad x hx) (norm_nonneg w))
  have hEven : HasFDerivAt (mirrorEven A u) ((2 : ℂ)⁻¹ • (D + DA)) x :=
    (hd.add hdA).const_smul _
  have hOdd : HasFDerivAt (mirrorOdd A u) ((-Complex.I * (2 : ℂ)⁻¹) • (D - DA)) x :=
    (hd.sub hdA).const_smul _
  have hEvenNorm : ‖(2 : ℂ)⁻¹ • (D + DA)‖ ≤ (G : ℝ) := by
    apply ContinuousLinearMap.opNorm_le_bound _ G.coe_nonneg
    intro w
    simp only [smul_apply, add_apply, norm_smul,
      norm_inv, Complex.norm_two]
    calc
      (2 : ℝ)⁻¹ * ‖D w + DA w‖ ≤
          2⁻¹ * ((G : ℝ) * ‖w‖ + (G : ℝ) * ‖w‖) :=
        mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (add_le_add (hD w) (hDA w))) (by positivity)
      _ = (G : ℝ) * ‖w‖ := by ring
  have hOddNorm : ‖(-Complex.I * (2 : ℂ)⁻¹) • (D - DA)‖ ≤ (G : ℝ) := by
    apply ContinuousLinearMap.opNorm_le_bound _ G.coe_nonneg
    intro w
    simp only [smul_apply, sub_apply, norm_smul,
      norm_mul, norm_neg, Complex.norm_I, norm_inv, Complex.norm_two, one_mul]
    calc
      (2 : ℝ)⁻¹ * ‖D w - DA w‖ ≤
          2⁻¹ * ((G : ℝ) * ‖w‖ + (G : ℝ) * ‖w‖) :=
        mul_le_mul_of_nonneg_left ((norm_sub_le _ _).trans (add_le_add (hD w) (hDA w))) (by positivity)
      _ = (G : ℝ) * ‖w‖ := by ring
  have hProject {f : Space3 → ℂ} {J : Space3 →L[ℝ] ℂ}
      (hJ : HasFDerivAt f J x) (hNorm : ‖J‖ ≤ (G : ℝ))
      (P : ℂ →L[ℝ] ℝ) (hP : ∀ z, ‖P z‖ ≤ ‖z‖) :
      ‖fderiv ℝ (P ∘ f) x‖ ≤ (G : ℝ) := by
    rw [(P.hasFDerivAt.comp x hJ).fderiv]
    apply ContinuousLinearMap.opNorm_le_bound _ G.coe_nonneg
    intro w
    exact (hP (J w)).trans ((J.le_opNorm w).trans
      (mul_le_mul_of_nonneg_right hNorm (norm_nonneg w)))
  have hre (z : ℂ) : ‖Complex.reCLM z‖ ≤ ‖z‖ := Complex.abs_re_le_norm z
  have him (z : ℂ) : ‖Complex.imCLM z‖ ≤ ‖z‖ := Complex.abs_im_le_norm z
  fin_cases i
  · change ‖fderiv ℝ (Complex.reCLM ∘ mirrorEven A u) x‖ ≤ (G : ℝ)
    exact hProject hEven hEvenNorm Complex.reCLM hre
  · change ‖fderiv ℝ (Complex.imCLM ∘ mirrorEven A u) x‖ ≤ (G : ℝ)
    exact hProject hEven hEvenNorm Complex.imCLM him
  · change ‖fderiv ℝ (Complex.reCLM ∘ mirrorOdd A u) x‖ ≤ (G : ℝ)
    exact hProject hOdd hOddNorm Complex.reCLM hre
  · change ‖fderiv ℝ (Complex.imCLM ∘ mirrorOdd A u) x‖ ≤ (G : ℝ)
    exact hProject hOdd hOddNorm Complex.imCLM him

/-- The same measured far field forces four variational shell eigenfunctions
and the classical one-sided trace matches on the outer wall. A single
derivative bound on the inner total field suffices for all four modes. -/
theorem mirrorVariationalShellModes_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {u v su sv : Space3 → ℂ} {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    {ρ : Space3 → ℝ} {G : ℝ≥0}
    (hk : 0 < k) (hR : 0 ≤ R) (A : Space3 ≃ₗᵢ[ℝ] Space3)
    (hInv : Function.Involutive A) (hReverse : A (d : Space3) = -(d : Space3))
    (hSymIn : A ⁻¹' inner = inner) (hSymOut : A ⁻¹' outer = outer)
    (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hInnerNe : inner.Nonempty) (hBoundedOuter : Bornology.IsBounded outer)
    (hNested : closure inner ⊆ outer) (hShell : (obstacleShell inner outer).Nonempty)
    (hConnIn : IsPreconnected (closure inner)ᶜ) (hConnOut : IsPreconnected (closure outer)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessIn : frontier inner ⊆ closure (closure inner)ᶜ)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hInside : ∀ x ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ outer)
    (hu : SoundSoftPlaneWaveField k d inner u su a)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hρ : ContDiff ℝ ∞ ρ) (hpos : obstacleShell inner outer = {x | 0 < ρ x})
    (hreg : ∀ x ∈ frontier (obstacleShell inner outer), fderiv ℝ ρ x ≠ 0)
    (hGrad : ∀ x ∈ obstacleShell inner outer, ‖fderiv ℝ u x‖ ≤ (G : ℝ)) :
    MirrorClassicalShellModes k (obstacleShell inner outer) (frontier outer) ν
      (mirrorEven A u) (mirrorOdd A u) (mirrorEven A v) (mirrorOdd A v) ∧
    ∃ U : Fin 4 → ShellEnergyData (obstacleShell inner outer),
      (∀ i, RepresentsShellEnergy (U i)
          (Complex.ofRealCLM ∘ standingShellComponent (mirrorEven A u) (mirrorOdd A u) i) ∧
        VariationalShellMode k (obstacleShell inner outer) (U i)) ∧
      LinearIndependent ℂ (fun i => (U i).1) := by
  have hBoundedInner := hBoundedOuter.subset (subset_closure.trans hNested)
  have hClassical := mirrorClassicalShellModes_of_same_farField hk hR A hInv hReverse
    hSymIn hSymOut hInner hOuter hInnerNe hBoundedInner hNested hShell hConnIn hConnOut hTail
    hAccessIn hOutside hInside hu hv
  have hClosure : A ⁻¹' closure inner = closure inner :=
    (A.toHomeomorph.preimage_closure inner).trans (congrArg closure hSymIn)
  have hMaps : MapsTo A (obstacleShell inner outer) (obstacleShell inner outer) := by
    intro x hx
    refine ⟨?_, ?_⟩
    · change x ∈ A ⁻¹' outer
      rw [hSymOut]
      exact hx.1
    · intro hxA
      apply hx.2
      change x ∈ A ⁻¹' closure inner at hxA
      rwa [hClosure] at hxA
  exact ⟨hClassical, hClassical.variational_modes (hBoundedOuter.subset inter_subset_left)
    hρ hpos hreg (norm_fderiv_standingShellComponent_le A hMaps
      (fun x hx => (hu.equation x hx.2).1.differentiableAt (by decide)) hGrad)⟩

end InverseScattering
