module

public import InverseScattering.DirichletCollarEnergy
public import InverseScattering.WeakShellEquation
import InverseScattering.StandingModes
public import Mathlib.Analysis.SpecialFunctions.SmoothTransition
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A bounded nodal chamber tested by smooth positive-part truncations -/

public noncomputable section

open Filter MeasureTheory Set Topology
open scoped Interval NNReal Laplacian

set_option autoImplicit false

namespace InverseScattering

@[expose] def nodalPositiveSlope (ε x : ℝ) : ℝ :=
  Real.smoothTransition ((x - ε) / ε)

@[expose] def nodalPositiveTruncation (ε x : ℝ) : ℝ :=
  ∫ t in (0 : ℝ)..x, nodalPositiveSlope ε t

private theorem continuous_nodalPositiveSlope (ε : ℝ) : Continuous (nodalPositiveSlope ε) := by
  unfold nodalPositiveSlope
  fun_prop

theorem hasDerivAt_nodalPositiveTruncation (ε x : ℝ) :
    HasDerivAt (nodalPositiveTruncation ε) (nodalPositiveSlope ε x) x :=
  intervalIntegral.integral_hasDerivAt_right
    ((continuous_nodalPositiveSlope ε).intervalIntegrable _ _)
    ((continuous_nodalPositiveSlope ε).aestronglyMeasurable.stronglyMeasurableAtFilter)
    (continuous_nodalPositiveSlope ε).continuousAt

theorem contDiff_nodalPositiveTruncation (ε : ℝ) :
    ContDiff ℝ 1 (nodalPositiveTruncation ε) := by
  apply contDiff_one_iff_deriv.mpr
  have hd (x : ℝ) := hasDerivAt_nodalPositiveTruncation ε x
  exact ⟨fun x => (hd x).differentiableAt,
    (continuous_nodalPositiveSlope ε).congr (fun x => (hd x).deriv.symm)⟩

private theorem nodalPositiveSlope_range (ε x : ℝ) :
    nodalPositiveSlope ε x ∈ Icc (0 : ℝ) 1 :=
  ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩

/-- The truncation is identically zero below the positive cutoff height. -/
theorem nodalPositiveTruncation_zero {ε x : ℝ} (hε : 0 < ε) (hx : x ≤ ε) :
    nodalPositiveTruncation ε x = 0 := by
  unfold nodalPositiveTruncation
  calc
    _ = ∫ _ in (0 : ℝ)..x, (0 : ℝ) := by
      apply intervalIntegral.integral_congr
      intro t ht
      have hUpper : t ≤ max 0 x := (show t ∈ Icc (min 0 x) (max 0 x) from ht).2
      exact Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg
        (sub_nonpos.mpr (hUpper.trans (max_le hε.le hx))) hε.le)
    _ = 0 := by simp

theorem nodalPositiveTruncation_bounds {ε x : ℝ} (hε : 0 < ε) :
    0 ≤ nodalPositiveTruncation ε x ∧
    max x 0 - 2 * ε ≤ nodalPositiveTruncation ε x ∧
    nodalPositiveTruncation ε x ≤ max x 0 := by
  by_cases hx : x ≤ 0
  · rw [nodalPositiveTruncation_zero hε (hx.trans hε.le), max_eq_right hx]
    exact ⟨le_rfl, by linarith only [hε], le_rfl⟩
  · have hx₀ : 0 ≤ x := (lt_of_not_ge hx).le
    have hi : IntervalIntegrable (nodalPositiveSlope ε) volume 0 x :=
      (continuous_nodalPositiveSlope ε).intervalIntegrable _ _
    have hLo : 0 ≤ nodalPositiveTruncation ε x := intervalIntegral.integral_nonneg hx₀
      fun t _ => (nodalPositiveSlope_range ε t).1
    have hHi : nodalPositiveTruncation ε x ≤ x := by
      unfold nodalPositiveTruncation
      calc
        _ ≤ ∫ _ in (0 : ℝ)..x, (1 : ℝ) :=
          intervalIntegral.integral_mono_on hx₀ hi (intervalIntegrable_const (μ := volume))
            (fun t _ => (nodalPositiveSlope_range ε t).2)
        _ = x := by simp
    rw [max_eq_left hx₀]
    refine ⟨hLo, ?_, hHi⟩
    by_cases hh : x ≤ 2 * ε
    · exact (sub_nonpos.mpr hh).trans hLo
    · have ht : 2 * ε ≤ x := (lt_of_not_ge hh).le
      have hOne : ∫ t in (2 * ε)..x, nodalPositiveSlope ε t = x - 2 * ε := by
        calc
          _ = ∫ _ in (2 * ε)..x, (1 : ℝ) := by
            apply intervalIntegral.integral_congr
            rw [uIcc_of_le ht]
            intro t hmem
            exact Real.smoothTransition.one_of_one_le ((le_div_iff₀ hε).2 (by linarith only [hmem.1]))
          _ = _ := by simp
      have hAdd := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
        ((continuous_nodalPositiveSlope ε).intervalIntegrable (0 : ℝ) (2 * ε))
        ((continuous_nodalPositiveSlope ε).intervalIntegrable (2 * ε) x)
      rw [hOne] at hAdd
      have hLo' : 0 ≤ nodalPositiveTruncation ε (2 * ε) :=
        intervalIntegral.integral_nonneg (by positivity)
          fun t _ => (nodalPositiveSlope_range ε t).1
      change nodalPositiveTruncation ε (2 * ε) + (x - 2 * ε) =
        nodalPositiveTruncation ε x at hAdd
      linarith only [hAdd, hLo']

/-- A nonzero real mode on an arbitrary open nodal chamber fails a strict
Dirichlet gap on any fixed containing collar. This statement uses the real
compact-test weak equation only, and has no Sobolev graph membership or
regularity assumption on the chamber wall. -/
theorem not_positive_nodalChamber_of_weak_energy_gap
    {Ω S : Set Space3} (hΩ : IsOpen Ω)
    (hCompact : IsCompact (closure Ω))
    (hS : MeasurableSet S) (hSub : Ω ⊆ S) {f : Space3 → ℝ}
    (hCont : ContinuousOn f (closure Ω)) (hf : ∀ x ∈ Ω, ContDiffAt ℝ 1 f x)
    (hz : EqOn f 0 (frontier Ω))
    {lam gap : ℝ} (hlam : lam < gap)
    (hWeak : ∀ φ : Space3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ Ω →
      (∫ x in Ω, ∑ i : Fin 3, fderiv ℝ f x (EuclideanSpace.basisFun (Fin 3) ℝ i) *
           fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) =
      lam * ∫ x in Ω, f x * φ x)
    (hGap : ∀ φ : Space3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ S →
      gap * (∫ x in S, φ x ^ 2) ≤
        ∫ x in S, ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2)
    (hPositive : ∃ x ∈ Ω, 0 < f x) : False := by
  classical
  let ν : Measure Space3 := volume.restrict Ω
  let e := EuclideanSpace.basisFun (Fin 3) ℝ
  let ε (n : ℕ) := dirichletCollarWidth n
  let φ (n : ℕ) := Ω.indicator (fun x => nodalPositiveTruncation (ε n) (f x))
  have hMass : Integrable (fun x => f x ^ 2) ν :=
    ((hCont.pow 2).integrableOn_compact hCompact).mono_set subset_closure
  have hε (n : ℕ) : 0 < ε n := by unfold ε dirichletCollarWidth; positivity
  have hεlim : Tendsto ε atTop (𝓝 0) := by
    unfold ε dirichletCollarWidth
    exact tendsto_one_div_add_atTop_nhds_zero_nat
  have hOut (n : ℕ) (x : Space3) (hx : x ∉ Ω) : φ n =ᶠ[𝓝 x] 0 := by
    by_cases hc : x ∈ closure Ω
    · have hz₀ := hz (hΩ.frontier_eq.symm ▸ (show x ∈ closure Ω \ Ω from ⟨hc, hx⟩))
      have hlt : f x < ε n := by simpa only [hz₀, Pi.zero_apply] using hε n
      have hNear : ∀ᶠ y in 𝓝[closure Ω] x, f y < ε n :=
        (hCont x hc).eventually (Iio_mem_nhds hlt)
      filter_upwards [eventually_nhdsWithin_iff.mp hNear] with y hy
      by_cases hyΩ : y ∈ Ω
      · change φ n y = 0
        simp only [φ, indicator_of_mem hyΩ, nodalPositiveTruncation_zero (hε n) (le_of_lt (hy (subset_closure hyΩ)))]
      · exact indicator_of_notMem hyΩ _
    · filter_upwards [isClosed_closure.isOpen_compl.eventually_mem hc] with y hy
      exact indicator_of_notMem (fun h => hy (subset_closure h)) _
  have hSupport (n : ℕ) : tsupport (φ n) ⊆ Ω := by
    intro x hx
    by_contra hxΩ
    exact (notMem_tsupport_iff_eventuallyEq.mpr (hOut n x hxΩ)) hx
  have hInside (n : ℕ) (x : Space3) (hx : x ∈ Ω) :
      φ n =ᶠ[𝓝 x] fun y => nodalPositiveTruncation (ε n) (f y) := by
    filter_upwards [hΩ.eventually_mem hx] with y hy
    exact indicator_of_mem hy _
  have hφ (n : ℕ) : ContDiff ℝ 1 (φ n) := by
    rw [contDiff_iff_contDiffAt]
    intro x
    by_cases hx : x ∈ Ω
    · exact ((contDiff_nodalPositiveTruncation (ε n)).contDiffAt.comp x
        (hf x hx)).congr_of_eventuallyEq (hInside n x hx)
    · exact contDiffAt_const.congr_of_eventuallyEq (hOut n x hx)
  have hφC (n : ℕ) : HasCompactSupport (φ n) :=
    hCompact.of_isClosed_subset isClosed_closure ((hSupport n).trans subset_closure)
  have hDeriv (n : ℕ) (x : Space3) (hx : x ∈ Ω) (i : Fin 3) :
      fderiv ℝ (φ n) x (e i) = nodalPositiveSlope (ε n) (f x) * fderiv ℝ f x (e i) := by
    have h := (hasDerivAt_nodalPositiveTruncation (ε n) (f x)).comp_hasFDerivAt x
      ((hf x hx).differentiableAt one_ne_zero).hasFDerivAt
    rw [(hInside n x hx).fderiv_eq]
    exact congrArg (fun L : Space3 →L[ℝ] ℝ => L (e i)) h.fderiv
  have hIntGrad (n : ℕ) : Integrable (fun x => ∑ i : Fin 3,
      fderiv ℝ f x (e i) * fderiv ℝ (φ n) x (e i)) ν := by
    apply Integrable.integrableOn
    apply Continuous.integrable_of_hasCompactSupport
    · rw [continuous_iff_continuousAt]
      intro x
      by_cases hx : x ∈ tsupport (φ n)
      · exact tendsto_finsetSum _ (fun i _ =>
          (((hf x (hSupport n hx)).continuousAt_fderiv one_ne_zero).clm_apply
            continuousAt_const).mul
           (((hφ n).continuous_fderiv one_ne_zero).continuousAt.clm_apply continuousAt_const))
      · apply ((continuousAt_const : ContinuousAt (fun _ : Space3 => (0 : ℝ)) x)).congr_of_eventuallyEq
        filter_upwards [(isClosed_closure : IsClosed (tsupport (φ n))).isOpen_compl.eventually_mem hx] with y hy
        simp [fderiv_of_notMem_tsupport ℝ hy]
    · apply (hφC n).mono'
      intro x hx
      by_contra hn
      exact hx (by simp [fderiv_of_notMem_tsupport ℝ hn])
  have hIntSqGrad (n : ℕ) : Integrable (fun x => ∑ i : Fin 3,
      (fderiv ℝ (φ n) x (e i)) ^ 2) ν := by
    apply Integrable.integrableOn
    apply Continuous.integrable_of_hasCompactSupport
    · exact continuous_finsetSum _ (fun i _ =>
        (((hφ n).continuous_fderiv one_ne_zero).clm_apply continuous_const).pow _)
    · apply (hφC n).mono'
      intro x hx
      by_contra hn
      exact hx (by simp [fderiv_of_notMem_tsupport ℝ hn])
  have hIneq (n : ℕ) : gap * (∫ x, (φ n x) ^ 2 ∂ν) ≤ lam * (∫ x, f x * φ n x ∂ν) := by
    have hMassEq : (∫ x in S, φ n x ^ 2) = ∫ x, φ n x ^ 2 ∂ν := by
      apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hS hSub
      intro x hx
      have hz : x ∉ tsupport (φ n) := fun hin => hx.2 (hSupport n hin)
      simp [image_eq_zero_of_notMem_tsupport hz]
    have hGradEq : (∫ x in S, ∑ i : Fin 3, (fderiv ℝ (φ n) x (e i)) ^ 2) =
        ∫ x, ∑ i : Fin 3, (fderiv ℝ (φ n) x (e i)) ^ 2 ∂ν := by
      apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hS hSub
      intro x hx
      have hz : x ∉ tsupport (φ n) := fun hin => hx.2 (hSupport n hin)
      simp [fderiv_of_notMem_tsupport ℝ hz]
    have hLocalGap := hGap (φ n) (hφ n) (hφC n) ((hSupport n).trans hSub)
    rw [hMassEq, hGradEq] at hLocalGap
    apply hLocalGap.trans
    rw [← hWeak (φ n) (hφ n) (hφC n) (hSupport n)]
    apply integral_mono_ae (hIntSqGrad n) (hIntGrad n)
    filter_upwards [ae_restrict_mem hΩ.measurableSet] with x hx
    apply Finset.sum_le_sum
    intro i _
    rw [hDeriv n x hx i]
    have hRange := nodalPositiveSlope_range (ε n) (f x)
    have hS := mul_nonneg (mul_nonneg hRange.1 (sub_nonneg.mpr hRange.2))
      (sq_nonneg (fderiv ℝ f x (e i)))
    nlinarith only [hS]
  have hVal (x : Space3) (hx : x ∈ Ω) :
      Tendsto (fun n => φ n x) atTop (𝓝 (max (f x) 0)) := by
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le
      (show Tendsto (fun n => max (f x) 0 - 2 * ε n) atTop (𝓝 (max (f x) 0)) from
        by simpa only [mul_zero, sub_zero] using (tendsto_const_nhds.sub
          (tendsto_const_nhds.mul hεlim) : Tendsto
            (fun n => max (f x) 0 - 2 * ε n) atTop (𝓝 (max (f x) 0 - 2 * 0))))
      tendsto_const_nhds
    · intro n
      simp only [φ, indicator_of_mem hx]
      exact (nodalPositiveTruncation_bounds (hε n)).2.1
    · intro n
      simp only [φ, indicator_of_mem hx]
      exact (nodalPositiveTruncation_bounds (hε n)).2.2
  have hMassLim : Tendsto (fun n => ∫ x, (φ n x) ^ 2 ∂ν) atTop
      (𝓝 (∫ x, (max (f x) 0) ^ 2 ∂ν)) := by
    apply tendsto_integral_of_dominated_convergence (fun x => f x ^ 2)
    · intro n
      exact ((hφ n).continuous.pow 2).aestronglyMeasurable
    · exact hMass
    · intro n
      filter_upwards [ae_restrict_mem hΩ.measurableSet] with x hx
      simp only [φ, indicator_of_mem hx]
      rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
      have h := nodalPositiveTruncation_bounds (x := f x) (hε n)
      exact (pow_le_pow_left₀ h.1 h.2.2 _).trans (by
        rcases le_total (f x) 0 with h | h <;> simp [max_eq_right h, max_eq_left h, sq_nonneg])
    · filter_upwards [ae_restrict_mem hΩ.measurableSet] with x hx
      exact (hVal x hx).pow 2
  have hWeakLim : Tendsto (fun n => ∫ x, f x * φ n x ∂ν) atTop
      (𝓝 (∫ x, (max (f x) 0) ^ 2 ∂ν)) := by
    apply tendsto_integral_of_dominated_convergence (fun x => f x ^ 2)
    · intro n
      have hm : ContinuousOn f Ω :=
        hCont.mono subset_closure
      exact (hm.aestronglyMeasurable hΩ.measurableSet).mul (hφ n).continuous.aestronglyMeasurable
    · exact hMass
    · intro n
      filter_upwards [ae_restrict_mem hΩ.measurableSet] with x hx
      simp only [φ, indicator_of_mem hx]
      by_cases hf₀ : f x ≤ 0
      · rw [nodalPositiveTruncation_zero (hε n) (hf₀.trans (hε n).le), mul_zero, norm_zero]
        exact sq_nonneg _
      · have hf₀' : 0 ≤ f x := (lt_of_not_ge hf₀).le
        have h := nodalPositiveTruncation_bounds (x := f x) (hε n)
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg hf₀' h.1), pow_two]
        exact mul_le_mul_of_nonneg_left (by simpa only [max_eq_left hf₀'] using h.2.2) hf₀'
    · filter_upwards [ae_restrict_mem hΩ.measurableSet] with x hx
      convert tendsto_const_nhds.mul (hVal x hx) using 1
      rcases le_total (f x) 0 with h | h
      · simp [max_eq_right h]
      · simp [max_eq_left h, pow_two]
  have hLim := le_of_tendsto_of_tendsto' (tendsto_const_nhds.mul hMassLim)
    (tendsto_const_nhds.mul hWeakLim) hIneq
  have hPosMass : 0 < ∫ x, (max (f x) 0) ^ 2 ∂ν := by
    have hfΩ : ContinuousOn f Ω := hCont.mono subset_closure
    have hPosCont : ContinuousOn (fun x => (max (f x) 0) ^ 2) Ω :=
      ((((continuous_id : Continuous (id : ℝ → ℝ)).max continuous_const).comp_continuousOn hfΩ).pow _)
    have hInt : Integrable (fun x => (max (f x) 0) ^ 2) ν := by
      apply hMass.mono' (hPosCont.aestronglyMeasurable hΩ.measurableSet)
      filter_upwards with x
      rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
      rcases le_total (f x) 0 with h | h <;> simp [max_eq_right h, max_eq_left h, sq_nonneg]
    apply (integral_pos_iff_support_of_nonneg (fun x => sq_nonneg _) hInt).mpr
    obtain ⟨x, hx, hfx⟩ := hPositive
    let Z := Ω ∩ {x | 0 < f x}
    have hZOpen : IsOpen Z := hfΩ.isOpen_inter_preimage hΩ (isOpen_Ioi : IsOpen (Ioi (0 : ℝ)))
    have hZSub : Z ⊆ Function.support (fun x => (max (f x) 0) ^ 2) := by
      intro y hy
      exact pow_ne_zero _ ((hy.2.trans_le (le_max_left _ _)).ne')
    have hMeasure : 0 < ν Z := by
      change 0 < (volume.restrict Ω) Z
      rw [Measure.restrict_apply hZOpen.measurableSet, inter_eq_left.mpr inter_subset_left]
      exact hZOpen.measure_pos _ ⟨x, hx, hfx⟩
    exact hMeasure.trans_le (measure_mono hZSub)
  exact (not_le_of_gt (mul_lt_mul_of_pos_right hlam hPosMass)) hLim

private theorem real_weak_energy_of_complex_cast
    {k : ℝ} {Ω : Set Space3} (hΩ : IsOpen Ω) {f φ : Space3 → ℝ}
    (hf : ∀ x ∈ Ω, ContDiffAt ℝ 1 f x)
    (hu : SolvesHelmholtzOn k (Complex.ofRealCLM ∘ f) Ω)
    (hφ : ContDiff ℝ 1 φ) (hφc : HasCompactSupport φ) (hφΩ : tsupport φ ⊆ Ω) :
    (∫ x in Ω, ∑ i : Fin 3, fderiv ℝ f x (EuclideanSpace.basisFun (Fin 3) ℝ i) *
         fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) =
    k ^ 2 * ∫ x in Ω, f x * φ x := by
  let C := Complex.ofRealCLM
  let ψ := C ∘ φ
  have hψ : ContDiff ℝ 1 ψ := C.contDiff.comp hφ
  have hSupports : Function.support ψ ⊆ Function.support φ := by
    intro x hx
    by_contra hn
    have hzero : φ x = 0 := by simpa only [Function.mem_support, not_not] using hn
    exact hx (by simp [ψ, hzero])
  have hDeriv {g : Space3 → ℝ} {x : Space3} (hg : DifferentiableAt ℝ g x) :
      fderiv ℝ (C ∘ g) x = C.comp (fderiv ℝ g x) :=
    (C.hasFDerivAt.comp x hg.hasFDerivAt).fderiv
  have h := hu.weak_energy hΩ hψ (hφc.mono' (hSupports.trans subset_closure))
    ((closure_mono hSupports).trans hφΩ)
  let e := EuclideanSpace.basisFun (Fin 3) ℝ
  have hLeft : (∫ x in Ω, ∑ i : Fin 3, fderiv ℝ (C ∘ f) x (e i) *
      fderiv ℝ ψ x (e i)) =
      ∫ x in Ω, ((∑ i : Fin 3, fderiv ℝ f x (e i) * fderiv ℝ φ x (e i) : ℝ) : ℂ) := by
    apply setIntegral_congr_fun hΩ.measurableSet
    intro x hx
    dsimp only
    rw [hDeriv ((hf x hx).differentiableAt one_ne_zero),
      show ψ = C ∘ φ from rfl, hDeriv (hφ.differentiable one_ne_zero x)]
    simp only [ContinuousLinearMap.comp_apply, C, Complex.ofRealCLM_apply,
      Complex.ofReal_sum, Complex.ofReal_mul]
  have hRight : (∫ x in Ω, (k : ℂ) ^ 2 * (C ∘ f) x * ψ x) =
      ∫ x in Ω, ((k ^ 2 * (f x * φ x) : ℝ) : ℂ) := by
    apply setIntegral_congr_fun hΩ.measurableSet
    intro x _
    simp only [Function.comp_apply, ψ, C, Complex.ofRealCLM_apply, Complex.ofReal_mul,
      Complex.ofReal_pow, mul_assoc]
  change (∫ x in Ω, ∑ i : Fin 3, fderiv ℝ (C ∘ f) x (e i) *
      fderiv ℝ ψ x (e i)) = (∫ x in Ω, (k : ℂ) ^ 2 * (C ∘ f) x * ψ x) at h
  rw [hLeft, hRight, integral_complex_ofReal, integral_complex_ofReal] at h
  simpa only [Complex.ofReal_re, integral_const_mul] using congrArg Complex.re h

/-- A chamber carrying an actual classical Helmholtz Dirichlet mode cannot fit
in a collar with a strictly larger compact-test Dirichlet energy gap. Only
continuity up to the chamber wall is required, even if the wall is irregular. -/
theorem ClassicalDirichletMode.not_of_nodalChamber_energy_gap
    {k gap : ℝ} {Ω S : Set Space3} {u : Space3 → ℂ}
    (hu : ClassicalDirichletMode k Ω u) (hΩ : IsOpen Ω) (hCompact : IsCompact (closure Ω))
    (hS : MeasurableSet S) (hSub : Ω ⊆ S) (hk : k ^ 2 < gap)
    (hGap : ∀ φ : Space3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ S →
      gap * (∫ x in S, φ x ^ 2) ≤
        ∫ x in S, ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2) :
    False := by
  obtain ⟨x, hx, hux⟩ := hu.nontrivial
  let a := (u x).re
  let b := (u x).im
  let L : ℂ →L[ℝ] ℝ := a • Complex.reCLM + b • Complex.imCLM
  let f := L ∘ u
  have hL (z : ℂ) : L z = a * z.re + b * z.im := by simp [L]
  have hf : ∀ y ∈ Ω, ContDiffAt ℝ 1 f y := fun y hy =>
    L.contDiff.contDiffAt.comp y ((hu.equation y hy).1.of_le (by decide))
  have hTrue : SolvesHelmholtzOn k (Complex.ofRealCLM ∘ f) Ω :=
    hu.equation.comp_realCLM (Complex.ofRealCLM.comp L)
  have hz : EqOn f 0 (frontier Ω) := by
    intro y hy
    change L (u y) = 0
    rw [show u y = 0 from hu.zeroBoundary hy, map_zero]
  apply not_positive_nodalChamber_of_weak_energy_gap hΩ hCompact hS hSub
    (L.continuous.comp_continuousOn hu.continuousUpTo) hf hz hk
    (fun φ hφ hφc hφΩ => real_weak_energy_of_complex_cast hΩ hf hTrue hφ hφc hφΩ) hGap
  refine ⟨x, hx, ?_⟩
  change 0 < L (u x)
  rw [hL, show (u x).re = a from rfl, show (u x).im = b from rfl]
  have hab : a ≠ 0 ∨ b ≠ 0 := by
    by_contra hh
    push Not at hh
    exact hux (Complex.ext (by simpa [a] using hh.1) (by simpa [b] using hh.2))
  rcases hab with ha | hb
  · exact add_pos_of_pos_of_nonneg (mul_self_pos.mpr ha) (mul_self_nonneg b)
  · exact add_pos_of_nonneg_of_pos (mul_self_nonneg a) (mul_self_pos.mpr hb)

end InverseScattering
