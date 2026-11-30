module

public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Analysis.Calculus.ParametricIntegral
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Lp.MeasurableSpace
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.MeasureTheory.Measure.OpenPos
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass

/-! # Polynomial angular moments on a Euclidean sphere -/

public section

open Filter MeasureTheory Topology

set_option autoImplicit false

namespace InverseScattering

private theorem integrable_continuous_smul
    {S : Type*} [TopologicalSpace S] [CompactSpace S] [MeasurableSpace S] [BorelSpace S]
    {μ : Measure S} [IsFiniteMeasure μ] (p : C(S, ℝ)) (u : C(S, ℂ)) :
    Integrable (fun ω => p ω • u ω) μ :=
  (p.continuous.smul u.continuous).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

/-- A jointly continuous parameter derivative on an open set can be
integrated over a compact angular space. Compactness supplies the locally
uniform derivative bound required to differentiate under the integral. -/
theorem hasDerivAt_integral_of_compact_parameter
    {S F : Type*} [TopologicalSpace S] [CompactSpace S] [MeasurableSpace S] [BorelSpace S]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [SecondCountableTopologyEither S F]
    (μ : Measure S) [IsFiniteMeasure μ]
    {I : Set ℝ} (hI : IsOpen I) {t : ℝ} (ht : t ∈ I) {f df : ℝ → S → F}
    (hf : ∀ x ∈ I, Continuous (f x))
    (hdf : ContinuousOn (Function.uncurry df) (I ×ˢ Set.univ))
    (hd : ∀ x ∈ I, ∀ ω, HasDerivAt (fun y => f y ω) (df x ω) x) :
    HasDerivAt (fun x => ∫ ω, f x ω ∂μ) (∫ ω, df t ω ∂μ) t := by
  obtain ⟨ε, hε, hεI⟩ := Metric.mem_nhds_iff.mp (hI.mem_nhds ht)
  have hball : Metric.closedBall t (ε / 2) ⊆ I :=
    (Metric.closedBall_subset_ball (half_lt_self hε)).trans hεI
  have hcompact : IsCompact (Metric.closedBall t (ε / 2) ×ˢ (Set.univ : Set S)) :=
    (isCompact_closedBall _ _).prod isCompact_univ
  have hdcont : ContinuousOn (fun z : ℝ × S => ‖df z.1 z.2‖)
      (Metric.closedBall t (ε / 2) ×ˢ Set.univ) :=
    (hdf.norm).mono (Set.prod_mono hball subset_rfl)
  obtain ⟨C, hC⟩ := hcompact.bddAbove_image hdcont
  have hslice : Continuous (df t) :=
    hdf.comp_continuous (continuous_const.prodMk continuous_id) (fun _ => ⟨ht, trivial⟩)
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := μ) (F := f) (F' := df) (bound := fun _ => C)
    (Metric.closedBall_mem_nhds t (half_pos hε)) ?_ ?_ hslice.aestronglyMeasurable
    ?_ (integrable_const C) ?_).2
  · exact (hI.eventually_mem ht).mono fun x hx => (hf x hx).aestronglyMeasurable
  · exact (hf t ht).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  · exact Eventually.of_forall fun ω x hx => hC ⟨(x, ω), ⟨hx, trivial⟩, rfl⟩
  · exact Eventually.of_forall fun ω x hx => hd x (hball hx) ω

/-- Integration against a fixed continuous field is continuous in the uniform norm
on real test functions. -/
private noncomputable def angularMoment
    {S : Type*} [TopologicalSpace S] [CompactSpace S] [MeasurableSpace S] [BorelSpace S]
    (μ : Measure S) [IsFiniteMeasure μ] (u : C(S, ℂ)) :
    C(S, ℝ) →L[ℝ] ℂ :=
  let L : C(S, ℝ) →ₗ[ℝ] ℂ :=
    { toFun := fun p => ∫ ω, p ω • u ω ∂μ
      map_add' := fun p q => by
        simp only [ContinuousMap.add_apply, add_smul]
        exact integral_add (integrable_continuous_smul p u) (integrable_continuous_smul q u)
      map_smul' := fun c p => by
        simp only [ContinuousMap.smul_apply, smul_eq_mul, mul_smul, RingHom.id_apply]
        exact integral_smul c _ }
  L.mkContinuous (‖u‖ * μ.real Set.univ) fun p => by
    change ‖∫ ω, p ω • u ω ∂μ‖ ≤ _
    rw [mul_right_comm]
    exact norm_integral_le_of_norm_le_const (Filter.Eventually.of_forall fun ω => by
      rw [norm_smul, mul_comm ‖u‖ ‖p‖]
      exact mul_le_mul (p.norm_coe_le_norm ω) (u.norm_coe_le_norm ω)
        (norm_nonneg _) (norm_nonneg _))

/-- Vanishing against a real algebra that separates points implies pointwise
vanishing on a compact space with a finite, positive-on-opens measure. -/
theorem eq_zero_of_separating_angular_moments
    {S : Type*} [TopologicalSpace S] [CompactSpace S] [MeasurableSpace S] [BorelSpace S]
    (μ : Measure S) [IsFiniteMeasure μ] [μ.IsOpenPosMeasure]
    (A : Subalgebra ℝ C(S, ℝ)) (hA : A.SeparatesPoints) {u : S → ℂ}
    (hu : Continuous u) (h : ∀ p ∈ A, (∫ ω, p ω • u ω ∂μ) = 0) :
    u = 0 := by
  let U : C(S, ℂ) := ⟨u, hu⟩
  let L := angularMoment μ U
  have hclosed : IsClosed {p : C(S, ℝ) | L p = 0} :=
    isClosed_eq L.continuous continuous_const
  have hsubset : closure (A : Set C(S, ℝ)) ⊆ {p : C(S, ℝ) | L p = 0} :=
    hclosed.closure_subset_iff.mpr h
  have hall (p : C(S, ℝ)) : (∫ ω, p ω • u ω ∂μ) = 0 :=
    hsubset (ContinuousMap.continuousMap_mem_subalgebra_closure_of_separatesPoints A hA p)
  let re : C(S, ℝ) := ⟨fun ω => (u ω).re, Complex.continuous_re.comp hu⟩
  let im : C(S, ℝ) := ⟨fun ω => (u ω).im, Complex.continuous_im.comp hu⟩
  have hRe : (∫ ω, re ω ^ 2 ∂μ) = 0 := by
    simpa [re, U, Complex.smul_re, pow_two] using
      (integral_re (integrable_continuous_smul (μ := μ) re U)).trans
        (congrArg Complex.re (hall re))
  have hIm : (∫ ω, im ω ^ 2 ∂μ) = 0 := by
    simpa [im, U, Complex.smul_im, pow_two] using
      (integral_im (integrable_continuous_smul (μ := μ) im U)).trans
        (congrArg Complex.im (hall im))
  have eq_zero (p : C(S, ℝ)) (hp : (∫ ω, p ω ^ 2 ∂μ) = 0) (ω : S) : p ω = 0 := by
    have hc := p.continuous.pow 2
    have hi := hc.integrable_of_hasCompactSupport (μ := μ) (HasCompactSupport.of_compactSpace _)
    have hz := (integral_eq_zero_iff_of_nonneg (fun ω => sq_nonneg (p ω)) hi).mp hp
    have e := congrFun (Measure.eq_of_ae_eq hz hc continuous_const) ω
    exact (pow_eq_zero_iff (by decide : 2 ≠ 0)).mp e
  ext ω : 1
  exact Complex.ext (eq_zero re hRe ω) (eq_zero im hIm ω)

/-- Multivariate polynomials restricted to the Euclidean unit sphere. -/
noncomputable def unitSpherePolynomial {ι : Type*} [Fintype ι] :
    MvPolynomial ι ℝ →ₐ[ℝ] C(Metric.sphere (0 : EuclideanSpace ℝ ι) 1, ℝ) :=
  MvPolynomial.aeval fun i =>
    ⟨fun ω => (ω : EuclideanSpace ℝ ι) i,
      (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.comp continuous_subtype_val⟩

@[simp] theorem unitSpherePolynomial_apply {ι : Type*} [Fintype ι]
    (P : MvPolynomial ι ℝ) (ω : Metric.sphere (0 : EuclideanSpace ℝ ι) 1) :
    unitSpherePolynomial P ω = MvPolynomial.eval (fun i => (ω : EuclideanSpace ℝ ι) i) P := by
  change ContinuousMap.evalAlgHom ℝ ℝ ω (unitSpherePolynomial P) = _
  rw [unitSpherePolynomial, ← AlgHom.comp_apply, MvPolynomial.comp_aeval]
  rfl

theorem unitSpherePolynomial_separatesPoints {ι : Type*} [Fintype ι] :
    (unitSpherePolynomial (ι := ι)).range.SeparatesPoints := by
  intro ω τ h
  have hcoord : ∃ i : ι, (ω : EuclideanSpace ℝ ι) i ≠ (τ : EuclideanSpace ℝ ι) i := by
    by_contra! hall
    exact h (Subtype.ext (PiLp.ext fun i => hall i))
  obtain ⟨i, hi⟩ := hcoord
  refine ⟨unitSpherePolynomial (.X i), ⟨_, ⟨.X i, rfl⟩, rfl⟩, ?_⟩
  simpa using hi

/-- A continuous spherical field is determined by its moments against real
coordinate polynomials. -/
theorem eq_zero_of_unitSphere_polynomial_moments {ι : Type*} [Fintype ι]
    (μ : Measure (Metric.sphere (0 : EuclideanSpace ℝ ι) 1))
    [IsFiniteMeasure μ] [μ.IsOpenPosMeasure]
    {u : Metric.sphere (0 : EuclideanSpace ℝ ι) 1 → ℂ}
    (hu : Continuous u)
    (h : ∀ P : MvPolynomial ι ℝ, (∫ ω, unitSpherePolynomial P ω • u ω ∂μ) = 0) :
    u = 0 := by
  refine eq_zero_of_separating_angular_moments μ _
    unitSpherePolynomial_separatesPoints hu ?_
  rintro _ ⟨P, rfl⟩
  exact h P

/-- Coordinate monomials suffice to determine a continuous spherical field. -/
theorem eq_zero_of_unitSphere_monomial_moments {ι : Type*} [Fintype ι]
    (μ : Measure (Metric.sphere (0 : EuclideanSpace ℝ ι) 1))
    [IsFiniteMeasure μ] [μ.IsOpenPosMeasure]
    {u : Metric.sphere (0 : EuclideanSpace ℝ ι) 1 → ℂ}
    (hu : Continuous u)
    (h : ∀ d : ι →₀ ℕ,
      (∫ ω, unitSpherePolynomial (MvPolynomial.monomial d 1) ω • u ω ∂μ) = 0) :
    u = 0 := by
  apply eq_zero_of_unitSphere_polynomial_moments μ hu
  intro P
  let L := angularMoment μ (⟨u, hu⟩ : C(_, ℂ))
  change L (unitSpherePolynomial P) = 0
  have hL (d : ι →₀ ℕ) : L (unitSpherePolynomial (MvPolynomial.monomial d 1)) = 0 := h d
  induction P using MvPolynomial.induction_on' with
  | monomial d c =>
      have hmon : MvPolynomial.monomial d c = c • MvPolynomial.monomial d 1 := by
        rw [MvPolynomial.smul_monomial, smul_eq_mul, mul_one]
      rw [hmon, map_smul, map_smul, hL, smul_zero]
  | add P Q hP hQ =>
      rw [map_add, map_add, hP, hQ, add_zero]

end InverseScattering
