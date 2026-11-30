module

public import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
public import Mathlib.Analysis.Calculus.ParametricIntegral

/-! # Holomorphic integration of the outgoing kernel over compact sources -/

public section

open MeasureTheory Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- A jointly continuous family of complex derivatives on an open set is locally
bounded uniformly over compact sources. Differentiation under the finite-measure
integral therefore gives a holomorphic function. -/
theorem analyticOnNhd_integral_of_joint_continuity
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A] [OpensMeasurableSpace A]
    (μ : Measure A) [IsFiniteMeasure μ]
    {U : Set ℂ} (hU : IsOpen U) {F F' : ℂ × A → ℂ}
    (hF : ContinuousOn F (U ×ˢ univ)) (hF' : ContinuousOn F' (U ×ˢ univ))
    (hDeriv : ∀ z ∈ U, ∀ a, HasDerivAt (fun w => F (w, a)) (F' (z, a)) z) :
    AnalyticOnNhd ℂ (fun z => ∫ a, F (z, a) ∂μ) U := by
  rw [Complex.analyticOnNhd_iff_differentiableOn hU]
  intro z hz
  have hslice {G : ℂ × A → ℂ} (hG : ContinuousOn G (U ×ˢ univ)) {w : ℂ} (hw : w ∈ U) :
      Continuous (fun a : A => G (w, a)) := by
    rw [← continuousOn_univ]
    exact hG.comp (continuous_const.prodMk continuous_id).continuousOn
      (fun _ _ => ⟨hw, mem_univ _⟩)
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds hz)
  have hclosed : Metric.closedBall z (r / 2) ⊆ U :=
    (Metric.closedBall_subset_ball (half_lt_self hr)).trans hball
  have hcompact : IsCompact (Metric.closedBall z (r / 2) ×ˢ (univ : Set A)) :=
    (isCompact_closedBall _ _).prod isCompact_univ
  have hsub : Metric.closedBall z (r / 2) ×ˢ (univ : Set A) ⊆ U ×ˢ univ :=
    prod_mono_left hclosed
  obtain ⟨C, hC⟩ := hcompact.exists_bound_of_continuousOn (hF'.mono hsub)
  obtain ⟨B, hB⟩ := isCompact_univ.exists_bound_of_continuousOn (hslice hF hz).continuousOn
  have hInt : Integrable (fun a => F (z, a)) μ :=
    Integrable.of_bound (hslice hF hz).aestronglyMeasurable B (Filter.Eventually.of_forall
      (fun a => hB a (mem_univ _)))
  have hs : Metric.closedBall z (r / 2) ∈ 𝓝 z := Metric.closedBall_mem_nhds z (half_pos hr)
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := fun w a => F (w, a)) (F' := fun w a => F' (w, a)) (bound := fun _ => C)
    hs (Filter.Eventually.mono (hU.mem_nhds hz)
      fun _ hw => (hslice hF hw).aestronglyMeasurable)
    hInt (hslice hF' hz).aestronglyMeasurable ?_ (integrable_const C) ?_).2
      |>.differentiableAt.differentiableWithinAt
  · exact Filter.Eventually.of_forall (fun a w hw => hC (w, a) ⟨hw, mem_univ _⟩)
  · exact Filter.Eventually.of_forall (fun a w hw => hDeriv w (hclosed hw) a)

/-- The outgoing free-space kernel as a function of squared distance. Its usual
normalization by \(4\pi\) is a constant factor. -/
@[expose] noncomputable def outgoingKernelOfSquaredDistance (k : ℝ) (q : ℂ) : ℂ :=
  let w := q ^ ((1 : ℂ) / 2)
  Complex.exp ((k : ℂ) * w * Complex.I) / w

theorem analyticOnNhd_outgoingKernelOfSquaredDistance (k : ℝ) :
    AnalyticOnNhd ℂ (outgoingKernelOfSquaredDistance k) Complex.slitPlane := by
  intro q hq
  have hw : AnalyticAt ℂ (fun ζ : ℂ => ζ ^ ((1 : ℂ) / 2)) q :=
    analyticAt_id.cpow analyticAt_const hq
  have hwne : q ^ ((1 : ℂ) / 2) ≠ 0 :=
    Complex.cpow_ne_zero_iff.mpr (Or.inl (Complex.slitPlane_ne_zero hq))
  exact (((analyticAt_const.mul hw).mul analyticAt_const).cexp).div hw hwne

/-- The branch in the outgoing kernel squares to the argument and has positive
real part on the slit plane. These are the inputs to the complex kernel bounds. -/
theorem principalSqrt_sq_and_re_pos {q : ℂ} (hq : q ∈ Complex.slitPlane) :
    (q ^ ((1 : ℂ) / 2)) ^ (2 : ℕ) = q ∧ 0 < (q ^ ((1 : ℂ) / 2)).re := by
  constructor
  · simp [one_div]
  · have him : (Complex.log q * ((1 : ℂ) / 2)).im = q.arg / 2 := by
      have hhalf : ((1 : ℂ) / 2) = ((1 / 2 : ℝ) : ℂ) := by
        simpa only [Complex.ofReal_one, Complex.ofReal_ofNat] using (Complex.ofReal_div 1 2).symm
      rw [hhalf]
      simp [Complex.mul_im, Complex.log_im, div_eq_mul_inv]
    rw [Complex.cpow_def_of_ne_zero (Complex.slitPlane_ne_zero hq), Complex.exp_re, him]
    apply mul_pos (Real.exp_pos _)
    apply Real.cos_pos_of_mem_Ioo
    have hlo := Complex.neg_pi_lt_arg q
    have hhi := (Complex.arg_le_pi q).lt_of_ne (Complex.slitPlane_arg_ne_pi hq)
    exact ⟨by rw [← neg_div]; exact div_lt_div_of_pos_right hlo two_pos,
      div_lt_div_of_pos_right hhi two_pos⟩

/-- The complexified kernel recovers the usual outgoing kernel at positive
real distances. -/
theorem outgoingKernelOfSquaredDistance_real_sq (k : ℝ) {r : ℝ} (hr : 0 < r) :
    outgoingKernelOfSquaredDistance k ((r : ℂ) ^ (2 : ℕ)) =
      Complex.exp ((k : ℂ) * (r : ℂ) * Complex.I) / (r : ℂ) := by
  simp only [outgoingKernelOfSquaredDistance, one_div]
  rw [Complex.sq_cpow_two_inv (by simpa only [Complex.ofReal_re] using hr)]

/-- Holomorphic layer integral on any open parameter set where the squared
distance avoids the slit for every source. Joint continuity of the squared
distance and its parameter derivative suffices. -/
theorem analyticOnNhd_outgoingLayer
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A] [OpensMeasurableSpace A]
    (μ : Measure A) [IsFiniteMeasure μ] (k : ℝ)
    {g : A → ℂ} (hg : Continuous g)
    {U : Set ℂ} (hU : IsOpen U) {q q' : ℂ × A → ℂ}
    (hq : ContinuousOn q (U ×ˢ univ)) (hq' : ContinuousOn q' (U ×ˢ univ))
    (hAvoid : MapsTo q (U ×ˢ univ) Complex.slitPlane)
    (hDeriv : ∀ z ∈ U, ∀ a, HasDerivAt (fun w => q (w, a)) (q' (z, a)) z) :
    AnalyticOnNhd ℂ (fun z => ∫ a, outgoingKernelOfSquaredDistance k (q (z, a)) * g a ∂μ) U := by
  have hKernel := analyticOnNhd_outgoingKernelOfSquaredDistance k
  have hK := hKernel.continuousOn.comp hq hAvoid
  have hK' := hKernel.deriv.continuousOn.comp hq hAvoid
  change AnalyticOnNhd ℂ
    (fun z => ∫ a, (fun p : ℂ × A => outgoingKernelOfSquaredDistance k (q p) * g p.2)
      (z, a) ∂μ) U
  refine analyticOnNhd_integral_of_joint_continuity μ hU
    (hK.mul (hg.comp continuous_snd).continuousOn)
    ((hK'.mul hq').mul (hg.comp continuous_snd).continuousOn) ?_
  intro z hz a
  exact (((hKernel _ (hAvoid ⟨hz, mem_univ a⟩)).differentiableAt.hasDerivAt).comp z
    (hDeriv z hz a)).mul_const (g a)

/-- Compactness of the source space promotes pointwise slit avoidance at one
parameter to simultaneous slit avoidance on a parameter neighborhood. -/
theorem analyticAt_outgoingLayer
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A] [OpensMeasurableSpace A]
    (μ : Measure A) [IsFiniteMeasure μ] (k : ℝ)
    {g : A → ℂ} (hg : Continuous g)
    {U : Set ℂ} (hU : IsOpen U) {z : ℂ} (hz : z ∈ U) {q q' : ℂ × A → ℂ}
    (hq : ContinuousOn q (U ×ˢ univ)) (hq' : ContinuousOn q' (U ×ˢ univ))
    (hAvoid : ∀ a, q (z, a) ∈ Complex.slitPlane)
    (hDeriv : ∀ w ∈ U, ∀ a, HasDerivAt (fun v => q (v, a)) (q' (w, a)) w) :
    AnalyticAt ℂ (fun w => ∫ a, outgoingKernelOfSquaredDistance k (q (w, a)) * g a ∂μ) z := by
  have hOpen := hq.isOpen_inter_preimage (hU.prod isOpen_univ) Complex.isOpen_slitPlane
  have hStart : ({z} : Set ℂ) ×ˢ (univ : Set A) ⊆ (U ×ˢ univ) ∩ q ⁻¹' Complex.slitPlane := by
    rintro ⟨w, a⟩ ⟨hw, ha⟩
    have hwz : w = z := mem_singleton_iff.mp hw
    subst w
    exact ⟨⟨hz, ha⟩, hAvoid a⟩
  obtain ⟨V, W, hV, _, hzV, hW, hVW⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hOpen hStart
  have hBoth : V ×ˢ (univ : Set A) ⊆ (U ×ˢ univ) ∩ q ⁻¹' Complex.slitPlane :=
    Subset.trans (prod_mono_right hW) hVW
  have hSub : V ×ˢ (univ : Set A) ⊆ U ×ˢ univ := fun _ hp => (hBoth hp).1
  refine analyticOnNhd_outgoingLayer μ k hg hV (hq.mono hSub) (hq'.mono hSub)
    (fun _ hp => (hBoth hp).2) ?_ z (hzV (mem_singleton z))
  exact fun w hw a => hDeriv w (hSub (show (w, a) ∈ V ×ˢ univ from ⟨hw, mem_univ a⟩)).1 a

/-- The squared distance to a real source in complexified Cartesian coordinates. -/
@[expose] def squaredDistanceAlong
    {A ι : Type*} [Fintype ι] (γ : ι → ℂ → ℂ) (y : A → ι → ℝ) (p : ℂ × A) : ℂ :=
  ∑ j, (γ j p.1 - (y p.2 j : ℂ)) ^ 2

/-- The outgoing layer along a complex analytic path. Only pointwise avoidance
at the parameter of interest is needed. The derivative bound follows from
compactness and the explicit squared-distance formula. -/
theorem analyticAt_outgoingLayer_along
    {A ι : Type*} [Fintype ι]
    [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A] [OpensMeasurableSpace A]
    (μ : Measure A) [IsFiniteMeasure μ] (k : ℝ)
    {g : A → ℂ} (hg : Continuous g)
    {U : Set ℂ} (hU : IsOpen U) {z : ℂ} (hz : z ∈ U)
    {γ : ι → ℂ → ℂ} (hγ : ∀ j, AnalyticOnNhd ℂ (γ j) U)
    {y : A → ι → ℝ} (hy : ∀ j, Continuous (fun a => y a j))
    (hAvoid : ∀ a, squaredDistanceAlong γ y (z, a) ∈ Complex.slitPlane) :
    AnalyticAt ℂ (fun w => ∫ a,
      outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (w, a)) * g a ∂μ) z := by
  let q' (p : ℂ × A) : ℂ :=
    ∑ j, 2 * (γ j p.1 - (y p.2 j : ℂ)) * deriv (γ j) p.1
  have hFst : MapsTo (Prod.fst : ℂ × A → ℂ) (U ×ˢ univ) U := fun _ hp => hp.1
  have hDiff j : ContinuousOn (fun p : ℂ × A => γ j p.1 - (y p.2 j : ℂ)) (U ×ˢ univ) :=
    ((hγ j).continuousOn.comp continuous_fst.continuousOn hFst).sub
      ((Complex.continuous_ofReal.comp ((hy j).comp continuous_snd)).continuousOn)
  have hq : ContinuousOn (squaredDistanceAlong γ y) (U ×ˢ univ) :=
    continuousOn_finsetSum Finset.univ (fun j _ => (hDiff j).pow 2)
  have hq' : ContinuousOn q' (U ×ˢ univ) :=
    continuousOn_finsetSum Finset.univ (fun j _ => (continuousOn_const.mul (hDiff j)).mul
      ((hγ j).deriv.continuousOn.comp continuous_fst.continuousOn hFst))
  apply analyticAt_outgoingLayer μ k hg hU hz hq hq' hAvoid
  intro w hw a
  apply HasDerivAt.fun_sum
  intro j _
  simpa only [Nat.cast_ofNat, Nat.reduceSub, pow_one] using
    (((hγ j w hw).differentiableAt.hasDerivAt).sub_const (y a j : ℂ)).fun_pow 2

end InverseScattering
