module

public import InverseScattering.Radiation
public import Mathlib.MeasureTheory.Constructions.HaarToSphere
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Function.LpSpace.Indicator

/-! # From uniform angular decay to surface-integral decay -/

public section

open Filter Topology MeasureTheory Set
open scoped ENNReal

set_option autoImplicit false

namespace InverseScattering

/-- On any finite measure space, uniformly small slices have small squared
L² norm. Slice measurability and uniform bounds also give eventual square
integrability, so the limit does not rely on the integral's default value for
nonintegrable functions. -/
theorem squaredIntegral_tendsto_zero_of_uniform {S : Type*} [MeasurableSpace S]
    (μ : Measure S) [IsFiniteMeasure μ] {f : ℝ × S → ℂ}
    (hf : Tendsto f (atTop ×ˢ (⊤ : Filter S)) (𝓝 0))
    (hm : ∀ᶠ r in (atTop : Filter ℝ), AEStronglyMeasurable (fun ω => f (r, ω)) μ) :
    (∀ᶠ r in (atTop : Filter ℝ), Integrable (fun ω => ‖f (r, ω)‖ ^ 2) μ) ∧
      Tendsto (fun r : ℝ => ∫ ω, ‖f (r, ω)‖ ^ 2 ∂μ) atTop (𝓝 0) := by
  have hUniform := tendsto_zero_uniform_iff.mp hf
  have hBound (δ : ℝ) (hδ : 0 < δ) :
      ∀ᶠ r in (atTop : Filter ℝ), ∀ ω : S, ‖f (r, ω)‖ ^ 2 ≤ δ ^ 2 := by
    obtain ⟨R, hR⟩ := hUniform δ hδ
    filter_upwards [eventually_ge_atTop R] with r hr ω
    exact pow_le_pow_left₀ (norm_nonneg _) (hR r hr ω).le 2
  have hIntegrable :
      ∀ᶠ r in (atTop : Filter ℝ), Integrable (fun ω => ‖f (r, ω)‖ ^ 2) μ := by
    filter_upwards [hm, hBound 1 one_pos] with r hr hb
    apply Integrable.of_bound (hr.norm.pow 2) 1
    refine ae_of_all _ (fun ω => ?_)
    change ‖(‖f (r, ω)‖ ^ 2 : ℝ)‖ ≤ 1
    rw [Real.norm_of_nonneg (sq_nonneg _)]
    simpa only [one_pow] using hb ω
  refine ⟨hIntegrable, ?_⟩
  rw [Metric.tendsto_nhds]
  intro ε hε
  let M := μ.real Set.univ
  have hM : 0 ≤ M := ENNReal.toReal_nonneg
  have hMpos : 0 < M + 1 := add_pos_of_nonneg_of_pos hM zero_lt_one
  let δ := min 1 (ε / (M + 1))
  have hδ : 0 < δ := lt_min one_pos (div_pos hε hMpos)
  have hδle : δ ≤ 1 := min_le_left _ _
  have hδε : δ * (M + 1) ≤ ε := (le_div_iff₀ hMpos).mp (min_le_right _ _)
  have hδSq : δ ^ 2 ≤ δ := calc
    δ ^ 2 = δ * δ := pow_two _
    _ ≤ δ * 1 := mul_le_mul_of_nonneg_left hδle hδ.le
    _ = δ := mul_one _
  have hSmall : M * δ ^ 2 < ε := calc
    M * δ ^ 2 ≤ M * δ := mul_le_mul_of_nonneg_left hδSq hM
    _ < δ * (M + 1) := by
      rw [mul_add, mul_one, mul_comm M δ]
      exact lt_add_of_pos_right _ hδ
    _ ≤ ε := hδε
  filter_upwards [hIntegrable, hBound δ hδ] with r hi hb
  rw [dist_zero_right, Real.norm_eq_abs, abs_of_nonneg (integral_nonneg fun _ => sq_nonneg _)]
  calc
    (∫ ω, ‖f (r, ω)‖ ^ 2 ∂μ) ≤ ∫ _ : S, δ ^ 2 ∂μ :=
      integral_mono hi (integrable_const _) hb
    _ = M * δ ^ 2 := by rw [integral_const, smul_eq_mul]
    _ < ε := hSmall

/-- The Euclidean physical space for the three-dimensional scattering problem. -/
abbrev Space3 := EuclideanSpace ℝ (Fin 3)

/-- Directions are represented by the unit sphere centered at the origin. -/
abbrev UnitSphere3 := Metric.sphere (0 : Space3) 1

/-- Radial parametrization of a sphere is continuous in the direction. -/
theorem continuous_radialPoint (r : ℝ) :
    Continuous (fun ω : UnitSphere3 => r • (ω : Space3)) :=
  (continuous_const_smul (T := Space3) r).comp continuous_subtype_val

/-- The radial parametrization sends a unit direction to a point of radius
`r` when `r` is nonnegative. -/
theorem norm_radialPoint (r : ℝ) (hr : 0 ≤ r) (ω : UnitSphere3) :
    ‖r • (ω : Space3)‖ = r := by
  have hω : ‖(ω : Space3)‖ = 1 := by
    simpa only [Metric.mem_sphere, dist_zero_right] using ω.property
  rw [norm_smul_of_nonneg hr, hω, mul_one]

/-- The area measure of a sphere of radius `r > 0`, considered on ambient
Euclidean space. The factor `r²` scales Mathlib's polar-coordinate unit sphere
measure under the dilation `ω ↦ r • ω`. -/
noncomputable def sphereAreaMeasure (r : ℝ) : Measure Space3 :=
  ENNReal.ofReal (r ^ 2) •
    Measure.map (fun ω : UnitSphere3 => r • (ω : Space3))
      (volume : Measure Space3).toSphere

/-- The explicit surface measure is concentrated on the geometric sphere at
every nonnegative radius. -/
theorem sphereAreaMeasure_compl (r : ℝ) (hr : 0 ≤ r) :
    sphereAreaMeasure r (Metric.sphere (0 : Space3) r)ᶜ = 0 := by
  have hp : Measurable (fun ω : UnitSphere3 => r • (ω : Space3)) :=
    (continuous_radialPoint r).measurable
  have hs : MeasurableSet (Metric.sphere (0 : Space3) r)ᶜ :=
    Metric.isClosed_sphere.measurableSet.compl
  rw [sphereAreaMeasure, Measure.smul_apply, Measure.map_apply hp hs]
  have he : (fun ω : UnitSphere3 => r • (ω : Space3)) ⁻¹' (Metric.sphere 0 r)ᶜ = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro ω hω
    apply hω
    simpa only [Metric.mem_sphere, dist_zero_right] using norm_radialPoint r hr ω
  rw [he, measure_empty, smul_zero]

/-- The radius-weighted field on the unit sphere gives the actual squared
surface integral on the sphere of radius `r`. -/
theorem sphereIntegral_norm_sq (r : ℝ) {u : Space3 → ℂ} (hu : Measurable u) :
    (∫ x, ‖u x‖ ^ 2 ∂sphereAreaMeasure r) =
      ∫ ω : UnitSphere3, ‖(r : ℂ) * u (r • (ω : Space3))‖ ^ 2
        ∂(volume : Measure Space3).toSphere := by
  have hp : Measurable (fun ω : UnitSphere3 => r • (ω : Space3)) :=
    (continuous_radialPoint r).measurable
  rw [sphereAreaMeasure, integral_smul_measure, integral_map hp.aemeasurable
    (hu.norm.pow_const 2).aestronglyMeasurable, ENNReal.toReal_ofReal (sq_nonneg _), smul_eq_mul]
  rw [← integral_const_mul]
  congr 1
  funext ω
  rw [norm_mul, mul_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]

/-- The expanding-sphere integrals eventually ignore every value inside
the bounding ball, even for ambient representatives that are not measurable. -/
theorem sphereIntegral_eventually_eq_of_exterior_eqOn {R : ℝ} (hR : 0 ≤ R)
    {u v : Space3 → ℂ} (he : Set.EqOn u v {x | R < ‖x‖}) :
    (fun r => ∫ x, ‖u x‖ ^ 2 ∂sphereAreaMeasure r) =ᶠ[atTop]
      (fun r => ∫ x, ‖v x‖ ^ 2 ∂sphereAreaMeasure r) := by
  filter_upwards [eventually_gt_atTop R] with r hr
  have hSphere : ∀ᵐ x ∂sphereAreaMeasure r, x ∈ Metric.sphere 0 r :=
    ae_iff.mpr (sphereAreaMeasure_compl r (hR.trans hr.le))
  apply integral_congr_ae
  filter_upwards [hSphere] with x hx
  have hnorm : ‖x‖ = r := by simpa only [Metric.mem_sphere, dist_zero_right] using hx
  rw [he (show x ∈ {y : Space3 | R < ‖y‖} by simpa only [Set.mem_ofPred_eq, hnorm] using hr)]

/-- Uniform three-dimensional weighted decay forces the squared surface
L² norm on expanding spheres to tend to zero. -/
theorem sphereIntegral_tendsto_zero_of_uniform_weighted_decay
    {u : Space3 → ℂ} (hu : Measurable u)
    (h : Tendsto (fun p : ℝ × UnitSphere3 => (p.1 : ℂ) * u (p.1 • (p.2 : Space3)))
      (atTop ×ˢ (⊤ : Filter UnitSphere3)) (𝓝 0)) :
    Tendsto (fun r => ∫ x, ‖u x‖ ^ 2 ∂sphereAreaMeasure r) atTop (𝓝 0) := by
  have hm (r : ℝ) : AEStronglyMeasurable
      (fun ω : UnitSphere3 => (r : ℂ) * u (r • (ω : Space3)))
      (volume : Measure Space3).toSphere :=
    ((hu.comp (continuous_radialPoint r).measurable).const_mul (r : ℂ)).aestronglyMeasurable
  exact (squaredIntegral_tendsto_zero_of_uniform _ h (Eventually.of_forall hm)).2.congr
    (fun r => (sphereIntegral_norm_sq r hu).symm)

/-- Exterior continuity suffices for the surface decay of a physical field.
The arbitrary values chosen inside the bounding ball play no role. -/
theorem sphereIntegral_tendsto_zero_of_exterior_uniform_weighted_decay {R : ℝ}
    (hR : 0 ≤ R) {u : Space3 → ℂ} (hu : ContinuousOn u {x | R < ‖x‖})
    (h : Tendsto (fun p : ℝ × UnitSphere3 => (p.1 : ℂ) * u (p.1 • (p.2 : Space3)))
      (atTop ×ˢ (⊤ : Filter UnitSphere3)) (𝓝 0)) :
    Tendsto (fun r => ∫ x, ‖u x‖ ^ 2 ∂sphereAreaMeasure r) atTop (𝓝 0) := by
  classical
  let V : Set Space3 := {x | R < ‖x‖}
  let w : Space3 → ℂ := V.piecewise u 0
  have hV : IsOpen V := isOpen_lt continuous_const continuous_norm
  have hEq : Set.EqOn w u V := fun _ hx => Set.piecewise_eq_of_mem V u 0 hx
  have hm : Measurable w :=
    hu.measurable_piecewise continuous_const.continuousOn hV.measurableSet
  apply (sphereIntegral_tendsto_zero_of_uniform_weighted_decay hm ?_).congr'
    (sphereIntegral_eventually_eq_of_exterior_eqOn hR hEq)
  apply h.congr'
  filter_upwards [tendsto_fst.eventually (eventually_gt_atTop R)] with p hp
  have hx : p.1 • (p.2 : Space3) ∈ V := by
    simpa only [V, Set.mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2] using hp
  rw [hEq hx]

/-- The L² norm itself tends to zero under uniform weighted decay on a
classical exterior. -/
theorem sphereL2_tendsto_zero_of_exterior_uniform_weighted_decay {R : ℝ}
    (hR : 0 ≤ R) {u : Space3 → ℂ} (hu : ContinuousOn u {x | R < ‖x‖})
    (h : Tendsto (fun p : ℝ × UnitSphere3 => (p.1 : ℂ) * u (p.1 • (p.2 : Space3)))
      (atTop ×ˢ (⊤ : Filter UnitSphere3)) (𝓝 0)) :
    Tendsto (fun r => Real.sqrt (∫ x, ‖u x‖ ^ 2 ∂sphereAreaMeasure r)) atTop (𝓝 0) := by
  simpa only [Real.sqrt_zero] using
    (sphereIntegral_tendsto_zero_of_exterior_uniform_weighted_decay hR hu h).sqrt

/-- Equal complete far fields give squared L² decay for the difference
over expanding spheres. -/
theorem sphereIntegral_tendsto_zero_of_same_farField {u v : Space3 → ℂ}
    {k : ℝ} {a : UnitSphere3 → ℂ} (hu : Measurable u) (hv : Measurable v)
    (huf : HasFarField (atTop ×ˢ (⊤ : Filter UnitSphere3)) Prod.fst k
      (fun p => u (p.1 • (p.2 : Space3))) (a ∘ Prod.snd))
    (hvf : HasFarField (atTop ×ˢ (⊤ : Filter UnitSphere3)) Prod.fst k
      (fun p => v (p.1 • (p.2 : Space3))) (a ∘ Prod.snd)) :
    Tendsto (fun r => ∫ x, ‖u x - v x‖ ^ 2 ∂sphereAreaMeasure r) atTop (𝓝 0) := by
  exact sphereIntegral_tendsto_zero_of_uniform_weighted_decay (hu.sub hv)
    (weighted_decay_sub_of_same_farField huf hvf)

/-- Cauchy–Schwarz passes the squared integral decay to the angular moments
against any fixed square-integrable test. -/
theorem projection_tendsto_zero_of_squaredIntegral {S : Type*} [MeasurableSpace S]
    (μ : Measure S) {f : ℝ → S → ℂ} {p : S → ℝ}
    (hp : MemLp (fun ω => (p ω : ℂ)) (ENNReal.ofReal 2) μ)
    (hf : ∀ᶠ r in (atTop : Filter ℝ), MemLp (f r) (ENNReal.ofReal 2) μ)
    (h : Tendsto (fun r => ∫ ω, ‖f r ω‖ ^ 2 ∂μ) atTop (𝓝 0)) :
    Tendsto (fun r => ∫ ω, p ω • f r ω ∂μ) atTop (𝓝 0) := by
  let C := Real.sqrt (∫ ω, ‖(p ω : ℂ)‖ ^ 2 ∂μ)
  have hUpper : Tendsto (fun r => C * Real.sqrt (∫ ω, ‖f r ω‖ ^ 2 ∂μ)) atTop (𝓝 0) := by
    have hs := (Real.continuous_sqrt.continuousAt (x := 0)).tendsto.comp h
    simpa only [Function.comp_def, Real.sqrt_zero, mul_zero] using hs.const_mul C
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hUpper
    (Eventually.of_forall (fun _ => norm_nonneg _)) ?_
  filter_upwards [hf] with r hr
  have hCS := integral_mul_norm_le_Lp_mul_Lq Real.HolderConjugate.two_two hp hr
  simp only [Real.rpow_two, ← Real.sqrt_eq_rpow] at hCS
  calc
    ‖∫ ω, p ω • f r ω ∂μ‖ ≤ ∫ ω, ‖p ω • f r ω‖ ∂μ := norm_integral_le_integral_norm _
    _ = ∫ ω, ‖(p ω : ℂ)‖ * ‖f r ω‖ ∂μ := by
      simp only [Complex.real_smul, norm_mul]
    _ ≤ C * Real.sqrt (∫ ω, ‖f r ω‖ ^ 2 ∂μ) := hCS

/-- A continuous angular test has a vanishing normalized moment if the
surface energy tends to zero and the field slices are eventually continuous. -/
theorem sphericalProjection_tendsto_zero_of_sphereIntegral
    {u : Space3 → ℂ} {p : UnitSphere3 → ℝ}
    (hu : Measurable u) (hp : Continuous p)
    (hc : ∀ᶠ r in (atTop : Filter ℝ),
      Continuous (fun ω : UnitSphere3 => u (r • (ω : Space3))))
    (h : Tendsto (fun r => ∫ x, ‖u x‖ ^ 2 ∂sphereAreaMeasure r) atTop (𝓝 0)) :
    Tendsto (fun r : ℝ => ∫ ω : UnitSphere3, p ω • ((r : ℂ) * u (r • (ω : Space3)))
      ∂(volume : Measure Space3).toSphere) atTop (𝓝 0) := by
  refine projection_tendsto_zero_of_squaredIntegral _ ?_ ?_
    (h.congr (fun r => sphereIntegral_norm_sq r hu))
  · exact (Complex.continuous_ofReal.comp hp).memLp_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  · filter_upwards [hc] with r hr
    exact (continuous_const.mul hr).memLp_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

end InverseScattering
