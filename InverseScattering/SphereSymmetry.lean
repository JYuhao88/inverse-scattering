module

public import InverseScattering.SphericalModes
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.Normed.Algebra.Exponential
public import Mathlib.MeasureTheory.Constructions.HaarToSphere
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Calculus.Deriv.Comp

/-! # Orthogonal symmetries of polar sphere measure -/

public section

open Set MeasureTheory NormedSpace
open scoped Topology
open scoped Pointwise

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

local notation "Sphere" => Metric.sphere (0 : E) 1

/-- Restrict an orthogonal transformation to the unit sphere. -/
@[expose] def sphereIsometry (A : E ≃ₗᵢ[ℝ] E) (ω : Metric.sphere (0 : E) 1) :
    Metric.sphere (0 : E) 1 :=
  ⟨A ω, by simpa only [Metric.mem_sphere, dist_zero_right, LinearIsometryEquiv.norm_map]
    using ω.property⟩

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
@[simp]
theorem coe_sphereIsometry (A : E ≃ₗᵢ[ℝ] E) (ω : Metric.sphere (0 : E) 1) :
    (sphereIsometry A ω : E) = A (ω : E) := rfl

/-- The polar surface measure is invariant under orthogonal transformations.
Use the cone formula and invariance of ambient Euclidean volume. -/
theorem measurePreserving_sphereIsometry (A : E ≃ₗᵢ[ℝ] E) :
    MeasurePreserving (sphereIsometry A) (volume : Measure E).toSphere
      (volume : Measure E).toSphere := by
  have hA : MeasurePreserving A := A.measurePreserving
  have hS : Measurable (sphereIsometry A) :=
    (A.continuous.comp continuous_subtype_val).measurable.subtype_mk
  refine ⟨hS, Measure.ext fun s hs => ?_⟩
  rw [Measure.map_apply hS hs, Measure.toSphere_apply' _ (hS hs),
    Measure.toSphere_apply' _ hs]
  have hCone :
      Ioo (0 : ℝ) 1 • (Subtype.val '' (sphereIsometry A ⁻¹' s)) =
        A ⁻¹' (Ioo (0 : ℝ) 1 • (Subtype.val '' s)) := by
    ext x
    constructor
    · rintro ⟨r, hr, _, ⟨ω, hω, rfl⟩, rfl⟩
      exact ⟨r, hr, A ω, ⟨sphereIsometry A ω, hω, rfl⟩, (A.map_smul r ω).symm⟩
    · rintro ⟨r, hr, _, ⟨ω, hω, rfl⟩, hEq⟩
      have hinv : sphereIsometry A (sphereIsometry A.symm ω) = ω :=
        Subtype.ext (A.apply_symm_apply (ω : E))
      refine ⟨r, hr, A.symm ω, ⟨sphereIsometry A.symm ω, ?_, rfl⟩, ?_⟩
      · exact show sphereIsometry A (sphereIsometry A.symm ω) ∈ s from hinv.symm ▸ hω
      · apply A.injective
        rw [A.map_smul, A.apply_symm_apply]
        exact hEq
  rw [hCone]
  congr 1
  exact hA.measure_preimage_emb A.toMeasurableEquiv.measurableEmbedding _

/-- The integral of a sphere function after an orthogonal transformation is
the original integral. This is the change of variables used for angular
integration by parts. -/
theorem integral_comp_sphereIsometry {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] (A : E ≃ₗᵢ[ℝ] E) (p : Metric.sphere (0 : E) 1 → F)
    (hp : AEStronglyMeasurable p (volume : Measure E).toSphere) :
    (∫ ω, p (sphereIsometry A ω) ∂(volume : Measure E).toSphere) =
      ∫ ω, p ω ∂(volume : Measure E).toSphere := by
  let h := measurePreserving_sphereIsometry A
  rw [← h.map_eq] at hp
  rw [← integral_map h.measurable.aemeasurable hp, h.map_eq]

/-- The integral of the infinitesimal change along a smooth family of
orthogonal transformations is zero. The derivative is taken before
integration, using compactness of the sphere. -/
theorem integral_derivative_sphereIsometry_eq_zero
    (A : ℝ → E ≃ₗᵢ[ℝ] E) {p : Sphere → ℂ} (hp : Continuous p)
    {I : Set ℝ} (hI : IsOpen I) {t : ℝ} (ht : t ∈ I) {dp : ℝ → Sphere → ℂ}
    (hdp : ContinuousOn (Function.uncurry dp) (I ×ˢ Set.univ))
    (hDerivative : ∀ s ∈ I, ∀ ω, HasDerivAt (fun z => p (sphereIsometry (A z) ω)) (dp s ω) s) :
    ∫ ω, dp t ω ∂(volume : Measure E).toSphere = 0 := by
  have h := hasDerivAt_integral_of_compact_parameter (volume : Measure E).toSphere hI ht
    (f := fun z ω => p (sphereIsometry (A z) ω))
    (fun z _ => hp.comp (((A z).continuous.comp continuous_subtype_val).subtype_mk
      (fun ω => (sphereIsometry (A z) ω).property)))
    hdp hDerivative
  have hconst : (fun z => ∫ ω, p (sphereIsometry (A z) ω) ∂(volume : Measure E).toSphere) =
      fun _ : ℝ => ∫ ω, p ω ∂(volume : Measure E).toSphere :=
    funext fun z => integral_comp_sphereIsometry (A z) p hp.aestronglyMeasurable
  rw [hconst] at h
  exact h.unique (hasDerivAt_const t _)

/-- Exponentiating a skew-adjoint real linear operator gives an orthogonal
one-parameter family. -/
noncomputable def skewAdjointFlow (J : E →L[ℝ] E) (hJ : J ∈ skewAdjoint (E →L[ℝ] E))
    (t : ℝ) : E ≃ₗᵢ[ℝ] E :=
  letI := NormedAlgebra.restrictScalars ℚ ℝ (E →L[ℝ] E)
  Unitary.linearIsometryEquiv ⟨exp (t • J), exp_mem_unitary_of_mem_skewAdjoint
    (by rw [skewAdjoint.mem_iff, star_smul, star_trivial, skewAdjoint.mem_iff.mp hJ, smul_neg])⟩

omit [MeasurableSpace E] [BorelSpace E] in
theorem skewAdjointFlow_apply (J : E →L[ℝ] E)
    (hJ : J ∈ skewAdjoint (E →L[ℝ] E)) (t : ℝ) (x : E) :
    skewAdjointFlow J hJ t x = exp (t • J) x := by
  unfold skewAdjointFlow
  rfl

/-- A skew-adjoint vector field has zero integrated directional derivative
on the unit sphere. Apply the derivative of rotational invariance to the
restriction of a continuously differentiable spatial field. -/
theorem integral_fderiv_skewAdjoint_eq_zero (J : E →L[ℝ] E)
    (hJ : J ∈ skewAdjoint (E →L[ℝ] E)) {f : E → ℂ}
    (hf : ∀ x ∈ Sphere, ContDiffAt ℝ 1 f x) :
    ∫ ω : Sphere, fderiv ℝ f (ω : E) (J ω) ∂(volume : Measure E).toSphere = 0 := by
  let : NormedAlgebra ℚ (E →L[ℝ] E) := NormedAlgebra.restrictScalars ℚ ℝ (E →L[ℝ] E)
  let A := skewAdjointFlow J hJ
  let p : Sphere → ℂ := fun ω => f ω
  let dp : ℝ → Sphere → ℂ := fun t ω =>
    fderiv ℝ f (A t ω) (J (A t ω))
  have hp : Continuous p := continuous_iff_continuousAt.mpr fun ω =>
    (hf ω ω.property).continuousAt.comp continuous_subtype_val.continuousAt
  have hA : Continuous (fun z : ℝ × Sphere => A z.1 z.2) := by
    simp only [A, skewAdjointFlow_apply]
    exact (exp_continuous.comp (continuous_fst.smul continuous_const)).clm_apply
      (continuous_subtype_val.comp continuous_snd)
  have hdp : ContinuousOn (Function.uncurry dp) ((univ : Set ℝ) ×ˢ univ) := by
    have hf' : ContinuousOn (fderiv ℝ f) (Sphere : Set E) := fun x hx =>
      ((hf x hx).continuousAt_fderiv (by decide)).continuousWithinAt
    have hc := hf'.comp_continuous hA fun z => (sphereIsometry (A z.1) z.2).property
    exact (hc.clm_apply (J.continuous.comp hA)).continuousOn
  have hd (t : ℝ) (_ : t ∈ (univ : Set ℝ)) (ω : Sphere) :
      HasDerivAt (fun z => p (sphereIsometry (A z) ω)) (dp t ω) t := by
    have hbase : HasDerivAt (fun s => A s ω) (J (A t ω)) t := by
      have hl := (ContinuousLinearMap.apply ℝ E (ω : E)).hasFDerivAt.comp_hasDerivAt t
        (hasDerivAt_exp_smul_const' J t)
      simpa only [Function.comp_def, ContinuousLinearMap.apply_apply,
        mul_apply_eq_comp, A, skewAdjointFlow_apply] using hl
    exact (hf (A t ω) (sphereIsometry (A t) ω).property).differentiableAt_one.hasFDerivAt
      |>.comp_hasDerivAt t hbase
  have h := integral_derivative_sphereIsometry_eq_zero A hp isOpen_univ (mem_univ (0 : ℝ)) hdp hd
  simpa only [dp, A, skewAdjointFlow_apply, zero_smul, exp_zero,
    one_apply_eq_self] using h

/-- Differentiate a field in the ambient direction generated by a linear
operator. For a skew-adjoint operator the direction is tangent to the sphere. -/
@[expose] noncomputable def angularDirectionalDerivative {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] (J : E →L[ℝ] E) (f : E → F) (x : E) : F :=
  fderiv ℝ f x (J x)

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
theorem angularDirectionalDerivative_contDiffAt {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] (J : E →L[ℝ] E) {f : E → F} {x : E}
    (hf : ContDiffAt ℝ 2 f x) : ContDiffAt ℝ 1 (angularDirectionalDerivative J f) x :=
  (hf.fderiv_right (by decide)).clm_apply J.contDiff.contDiffAt

/-- Angular integration by parts on the unit sphere for a real test and a
complex field. -/
theorem integral_angularDirectionalDerivative_smul (J : E →L[ℝ] E)
    (hJ : J ∈ skewAdjoint (E →L[ℝ] E)) {p : E → ℝ} {u : E → ℂ}
    (hp : ∀ x ∈ Sphere, ContDiffAt ℝ 1 p x)
    (hu : ∀ x ∈ Sphere, ContDiffAt ℝ 1 u x) :
    (∫ ω : Sphere, p ω • angularDirectionalDerivative J u ω ∂(volume : Measure E).toSphere) =
      -(∫ ω : Sphere, angularDirectionalDerivative J p ω • u ω ∂(volume : Measure E).toSphere) := by
  have hzero := integral_fderiv_skewAdjoint_eq_zero J hJ
    (f := fun x => p x • u x) (fun x hx => (hp x hx).smul (hu x hx))
  let f : Sphere → ℂ := fun ω => p ω • angularDirectionalDerivative J u ω
  let g : Sphere → ℂ := fun ω => angularDirectionalDerivative J p ω • u ω
  have hfg (ω : Sphere) : fderiv ℝ (fun x => p x • u x) (ω : E) (J ω) = f ω + g ω := by
    rw [fderiv_fun_smul (hp ω ω.property).differentiableAt_one
      (hu ω ω.property).differentiableAt_one]
    rfl
  have hcont {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
      {v : E → F} (hv : ∀ x ∈ Sphere, ContDiffAt ℝ 1 v x) :
      Continuous (fun ω : Sphere => angularDirectionalDerivative J v ω) := by
    apply continuous_iff_continuousAt.mpr
    intro ω
    have hω : ContinuousAt (angularDirectionalDerivative J v) (ω : E) :=
      ((hv ω ω.property).continuousAt_fderiv (by decide)).clm_apply J.continuous.continuousAt
    exact hω.comp continuous_subtype_val.continuousAt
  have hpc : Continuous (fun ω : Sphere => p ω) := continuous_iff_continuousAt.mpr fun ω =>
    (hp ω ω.property).continuousAt.comp continuous_subtype_val.continuousAt
  have huc : Continuous (fun ω : Sphere => u ω) := continuous_iff_continuousAt.mpr fun ω =>
    (hu ω ω.property).continuousAt.comp continuous_subtype_val.continuousAt
  have hfCont : Continuous f := hpc.smul (hcont (v := u) hu)
  have hgCont : Continuous g := (hcont (v := p) hp).smul huc
  have hf : Integrable f (volume : Measure E).toSphere :=
    hfCont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hg : Integrable g (volume : Measure E).toSphere :=
    hgCont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have h := (integral_congr_ae (Filter.Eventually.of_forall hfg)).symm.trans hzero
  rw [integral_add hf hg] at h
  exact eq_neg_of_add_eq_zero_left h

/-- The square of a generator is symmetric under integration on the sphere. -/
theorem integral_angularDirectionalDerivative_sq_smul (J : E →L[ℝ] E)
    (hJ : J ∈ skewAdjoint (E →L[ℝ] E)) {p : E → ℝ} {u : E → ℂ}
    (hp : ∀ x ∈ Sphere, ContDiffAt ℝ 2 p x)
    (hu : ∀ x ∈ Sphere, ContDiffAt ℝ 2 u x) :
    (∫ ω : Sphere, p ω • angularDirectionalDerivative J (angularDirectionalDerivative J u) ω
      ∂(volume : Measure E).toSphere) =
      ∫ ω : Sphere, angularDirectionalDerivative J (angularDirectionalDerivative J p) ω • u ω
        ∂(volume : Measure E).toSphere := by
  rw [integral_angularDirectionalDerivative_smul J hJ (fun x hx => (hp x hx).of_le (by decide))
    (fun x hx => angularDirectionalDerivative_contDiffAt J (hu x hx)),
    integral_angularDirectionalDerivative_smul J hJ
      (fun x hx => angularDirectionalDerivative_contDiffAt J (hp x hx))
      (fun x hx => (hu x hx).of_le (by decide)), neg_neg]

end InverseScattering
