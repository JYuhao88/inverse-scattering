module

public import InverseScattering.DirichletEnergySpace
import Mathlib.MeasureTheory.Function.LpSeminorm.Indicator
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts

/-! # Zero extension of Dirichlet shell energy graphs -/

public noncomputable section

open Set MeasureTheory Filter

namespace InverseScattering

private theorem indicator_memLp {Ω : Set Space3} (hΩ : MeasurableSet Ω) (f : ShellL2 Ω) :
    MemLp (Ω.indicator (f : Space3 → ℂ)) 2 (volume.restrict (Set.univ : Set Space3)) := by
  rw [Measure.restrict_univ, memLp_indicator_iff_restrict hΩ.nullMeasurableSet]
  exact Lp.memLp f

/-- Isometric extension of a restricted volume class by zero. -/
def shellL2ZeroExtend {Ω : Set Space3} (hΩ : MeasurableSet Ω) (f : ShellL2 Ω) :
    ShellL2 univ := (indicator_memLp hΩ f).toLp _

theorem coe_shellL2ZeroExtend {Ω : Set Space3} (hΩ : MeasurableSet Ω) (f : ShellL2 Ω) :
    (shellL2ZeroExtend hΩ f : Space3 → ℂ) =ᵐ[volume.restrict (Set.univ : Set Space3)] Ω.indicator (f : Space3 → ℂ) :=
  (indicator_memLp hΩ f).coeFn_toLp

theorem shellL2ZeroExtend_isometry {Ω : Set Space3} (hΩ : MeasurableSet Ω) :
    Isometry (shellL2ZeroExtend hΩ) := by
  intro f g
  rw [Lp.edist_def, Lp.edist_def]
  have hEq : (⇑(shellL2ZeroExtend hΩ f) - ⇑(shellL2ZeroExtend hΩ g)) =ᵐ[volume.restrict (Set.univ : Set Space3)]
      Ω.indicator (⇑f - ⇑g) := by
    filter_upwards [coe_shellL2ZeroExtend hΩ f, coe_shellL2ZeroExtend hΩ g] with x hf hg
    by_cases hx : x ∈ Ω <;> simp [Pi.sub_apply, hf, hg, hx]
  have hμ : ((volume : Measure Space3).restrict univ).restrict Ω =
      volume.restrict Ω := by rw [Measure.restrict_univ]
  rw [eLpNorm_congr_ae hEq, eLpNorm_indicator_eq_eLpNorm_restrict hΩ.nullMeasurableSet, hμ]

/-- Extend the value and all derivative components by zero. -/
def shellEnergyZeroExtend {Ω : Set Space3} (hΩ : MeasurableSet Ω) (V : ShellEnergyData Ω) :
    ShellEnergyData univ :=
  (shellL2ZeroExtend hΩ V.1, fun i => shellL2ZeroExtend hΩ (V.2 i))

theorem continuous_shellEnergyZeroExtend {Ω : Set Space3} (hΩ : MeasurableSet Ω) :
    Continuous (shellEnergyZeroExtend hΩ) :=
  (shellL2ZeroExtend_isometry hΩ).continuous.comp continuous_fst |>.prodMk
    (continuous_pi fun i => (shellL2ZeroExtend_isometry hΩ).continuous.comp
      ((continuous_apply i).comp continuous_snd))

private theorem ae_shellL2ZeroExtend_of_support {Ω : Set Space3} (hΩ : MeasurableSet Ω)
    {f : ShellL2 Ω} {φ : Space3 → ℂ} (hf : (f : Space3 → ℂ) =ᵐ[volume.restrict Ω] φ)
    (hφ : Function.support φ ⊆ Ω) :
    (shellL2ZeroExtend hΩ f : Space3 → ℂ) =ᵐ[volume.restrict (Set.univ : Set Space3)] φ := by
  have hcongr :
      ∀ᵐ x ∂volume.restrict (Set.univ : Set Space3), x ∈ Ω → f x = φ x := by
    rw [Measure.restrict_univ]
    exact (ae_restrict_iff' hΩ).mp hf
  filter_upwards [coe_shellL2ZeroExtend hΩ f, hcongr] with x hx h
  by_cases hxΩ : x ∈ Ω
  · simp only [hx, indicator_of_mem hxΩ, h hxΩ]
  · have hzero : φ x = 0 := by
      by_contra hh
      exact hxΩ (hφ hh)
    simp [hx, hxΩ, hzero]

/-- The bundled extension carries compact core test graphs to actual
compact tests on the whole space. -/
theorem shellEnergyZeroExtend_mem_testGraphs {Ω : Set Space3} (hΩ : MeasurableSet Ω)
    {V : ShellEnergyData Ω} (hV : V ∈ dirichletTestGraphs Ω) :
    shellEnergyZeroExtend hΩ V ∈ dirichletTestGraphs univ := by
  obtain ⟨φ, hφ, hc, hs, hV⟩ := mem_dirichletTestGraphs_iff.mp hV
  apply mem_dirichletTestGraphs_iff.mpr
  refine ⟨φ, hφ, hc, subset_univ _, ?_⟩
  refine ⟨ae_shellL2ZeroExtend_of_support hΩ hV.value (subset_closure.trans hs), ?_⟩
  intro i
  exact ae_shellL2ZeroExtend_of_support hΩ (hV.partial i)
    (subset_closure.trans ((tsupport_fderiv_apply_subset ℝ _).trans hs))

/-- Zero extension is legitimate on an arbitrary measurable shell, including
one formed by smooth walls that touch. The compact-test closure is preserved. -/
theorem shellEnergyZeroExtend_mem_energyGraphs {Ω : Set Space3} (hΩ : MeasurableSet Ω)
    {V : ShellEnergyData Ω} (hV : V ∈ dirichletEnergyGraphs Ω) :
    shellEnergyZeroExtend hΩ V ∈ dirichletEnergyGraphs univ := by
  rw [dirichletEnergyGraphs] at hV ⊢
  refine closure_mono (s := shellEnergyZeroExtend hΩ '' dirichletTestGraphs Ω) ?_
    (mem_closure_image (continuous_shellEnergyZeroExtend hΩ).continuousAt hV)
  rintro _ ⟨_, hx, rfl⟩
  exact shellEnergyZeroExtend_mem_testGraphs hΩ hx

/-- The derivative data in the whole-space closure satisfy the distributional
first derivative identity, tested against conjugates of compact C¹ functions. -/
theorem shellEnergyGraphUniv_weakDerivative {U : ShellEnergyData univ}
    (hU : U ∈ dirichletEnergyGraphs univ) (i : Fin 3) {φ : Space3 → ℂ}
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    (∫ x in (Set.univ : Set Space3), (U.2 i : Space3 → ℂ) x * star (φ x)) =
      -(∫ x in (Set.univ : Set Space3), (U.1 : Space3 → ℂ) x *
        star (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i))) := by
  let b := EuclideanSpace.basisFun (Fin 3) ℝ i
  let ν : Measure Space3 := volume.restrict univ
  let dφ (x : Space3) := fderiv ℝ φ x b
  have hdφ : Continuous dφ := (hφ.continuous_fderiv one_ne_zero).clm_apply continuous_const
  have hdφc : HasCompactSupport dφ := hc.fderiv_apply ℝ b
  have hφLp : MemLp φ 2 ν := hφ.continuous.memLp_of_hasCompactSupport hc
  have hdφLp : MemLp dφ 2 ν := hdφ.memLp_of_hasCompactSupport hdφc
  let F (V : ShellEnergyData univ) := inner ℂ (hφLp.toLp φ) (V.2 i)
  let G (V : ShellEnergyData univ) := -inner ℂ (hdφLp.toLp dφ) V.1
  have hF : Continuous F := continuous_const.inner ((continuous_apply i).comp continuous_snd)
  have hG : Continuous G := (continuous_const.inner continuous_fst).neg
  have hinner (f g : ShellL2 univ) {ψ : Space3 → ℂ}
      (hψ : (f : Space3 → ℂ) =ᵐ[ν] ψ) :
      inner ℂ f g = ∫ x, (g : Space3 → ℂ) x * star (ψ x) ∂ν := by
    rw [L2.inner_def]
    apply integral_congr_ae
    filter_upwards [hψ] with x hx
    simp only [RCLike.inner_apply, hx]
    rfl
  suffices heq : F U = G U by
    unfold F G at heq
    rw [hinner _ _ hφLp.coeFn_toLp, hinner _ _ hdφLp.coeFn_toLp] at heq
    exact heq
  apply Set.EqOn.closure (f := F) (g := G) ?_ hF hG hU
  intro V hTest
  obtain ⟨ψ, hψ, hψc, _, hV⟩ := mem_dirichletTestGraphs_iff.mp hTest
  unfold F G
  rw [hinner _ _ hφLp.coeFn_toLp, hinner _ _ hdφLp.coeFn_toLp]
  have hL :
      (∫ x, (V.2 i : Space3 → ℂ) x * star (φ x) ∂ν) =
        ∫ x, fderiv ℝ ψ x b * star (φ x) ∂ν :=
    integral_congr_ae ((hV.partial i).mono fun x hx => congrArg (fun z : ℂ => z * star (φ x)) hx)
  have hR :
      (∫ x, (V.1 : Space3 → ℂ) x * star (dφ x) ∂ν) =
        ∫ x, ψ x * star (dφ x) ∂ν :=
    integral_congr_ae (hV.value.mono fun x hx => congrArg (fun z : ℂ => z * star (dφ x)) hx)
  rw [hL, hR]
  have hν : ν = volume := Measure.restrict_univ
  simp only [hν]
  let C : ℂ →L[ℝ] ℂ := Complex.conjCLE
  let φc : Space3 → ℂ := C ∘ φ
  have hφc : ContDiff ℝ 1 φc := C.contDiff.comp hφ
  have hφcc : HasCompactSupport φc :=
    hc.mono' (fun x hx => subset_closure (fun he => hx (by simp [φc, he])))
  have he (x : Space3) : fderiv ℝ φc x b = star (dφ x) := by
    change _ = C (fderiv ℝ φ x b)
    rw [(C.hasFDerivAt.comp x (hφ.differentiable one_ne_zero x).hasFDerivAt).fderiv,
      ContinuousLinearMap.comp_apply]
  have hψ₁ : ContDiff ℝ 1 ψ := hψ.of_le (by simp)
  have hA : Integrable (fun x => fderiv ℝ ψ x b * φc x) :=
    ((hψ₁.continuous_fderiv one_ne_zero).clm_apply continuous_const).mul hφc.continuous
      |>.integrable_of_hasCompactSupport
        (hφcc.mono' ((Function.support_mul_subset_right _ _).trans subset_closure))
  have hB : Integrable (fun x => ψ x * fderiv ℝ φc x b) :=
    (hψ.continuous.mul ((hφc.continuous_fderiv one_ne_zero).clm_apply continuous_const))
      |>.integrable_of_hasCompactSupport
        (hψc.mono' ((Function.support_mul_subset_left _ _).trans subset_closure))
  have hAB : Integrable (fun x => ψ x * φc x) :=
    (hψ.continuous.mul hφc.continuous).integrable_of_hasCompactSupport
      (hψc.mono' ((Function.support_mul_subset_left _ _).trans subset_closure))
  have hi : (∫ x, ψ x * fderiv ℝ φc x b ∂volume) =
      -(∫ x, fderiv ℝ ψ x b * φc x ∂volume) :=
    integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable hA hB hAB
      (fun x _ => hψ₁.differentiable one_ne_zero x) (fun x _ => hφc.differentiable one_ne_zero x)
  simp_rw [he] at hi
  simpa only [φc, C, Function.comp_apply, ContinuousLinearEquiv.coe_coe,
    Complex.conjCLE_apply, Complex.star_def, neg_neg] using (congrArg Neg.neg hi).symm

end InverseScattering
