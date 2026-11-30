module

public import InverseScattering.SphericalDecay
public import Mathlib.MeasureTheory.VectorMeasure.Integral
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-! # Atomic limits of normalized Herglotz angular integrals -/

public noncomputable section

open Set Filter Topology MeasureTheory
open scoped InnerProductSpace Pointwise

set_option autoImplicit false

namespace InverseScattering

private theorem exp_neg_mul_le_one {k t v : ℝ} (hk : 0 ≤ k) (ht : 0 ≤ t) (hv : 0 ≤ v) :
    ‖Real.exp (-k * t * v)‖ ≤ 1 := by
  rw [Real.norm_of_nonneg (Real.exp_pos _).le, ← Real.exp_zero]
  exact Real.exp_le_exp.mpr (mul_nonpos_of_nonpos_of_nonneg
    (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hk) ht) hv)

/-- If the phase is nonnegative, exponential damping leaves exactly its
zero-set mass in a finite positive measure. -/
theorem tendsto_integral_exp_neg_mul_phase
    {S T : Type*} [MeasurableSpace S] (μ : Measure S) [IsFiniteMeasure μ]
    {l : Filter T} [l.IsCountablyGenerated] {τ : T → ℝ} (hτ : Tendsto τ l atTop)
    {f : S → ℝ} (hf : Measurable f) (hnonneg : ∀ s, 0 ≤ f s)
    {k : ℝ} (hk : 0 < k) :
    Tendsto (fun t => ∫ s, Real.exp (-k * τ t * f s) ∂μ) l
      (𝓝 (μ.real {s | f s = 0})) := by
  let Z : Set S := {s | f s = 0}
  have hZ : MeasurableSet Z := hf (measurableSet_singleton 0)
  rw [← integral_indicator_one hZ]
  apply tendsto_integral_filter_of_dominated_convergence (fun _ => 1)
  · exact Eventually.of_forall fun t => (Real.measurable_exp.comp (measurable_const.mul hf)).aestronglyMeasurable
  · filter_upwards [hτ.eventually (eventually_ge_atTop (0 : ℝ))] with t ht
    exact Eventually.of_forall fun s => exp_neg_mul_le_one hk.le ht (hnonneg s)
  · exact integrable_const _
  · refine Eventually.of_forall fun s => ?_
    by_cases hs : f s = 0
    · simpa [Z, hs] using (tendsto_const_nhds (x := (1 : ℝ)) (f := l))
    · have hneg : -k * f s < 0 := mul_neg_of_neg_of_pos (neg_lt_zero.mpr hk)
        (lt_of_le_of_ne (hnonneg s) (Ne.symm hs))
      have hExp := Real.tendsto_exp_atBot.comp
        ((tendsto_id.const_mul_atTop_of_neg hneg).comp hτ)
      simpa [Z, hs, Function.comp_def, mul_right_comm] using hExp

/-- A complex oscillatory integral under exponential damping vanishes if its
finite total variation gives the zero phase set zero mass. The oscillatory
part can vary with the parameter without any phase convergence assumption. -/
theorem tendsto_vectorIntegral_zero_of_exp_phase_bound
    {S T : Type*} [MeasurableSpace S] (μ : VectorMeasure S ℂ)
    [IsFiniteMeasure μ.variation] (B : ℂ →L[ℝ] ℂ →L[ℝ] ℂ)
    {l : Filter T} [l.IsCountablyGenerated] {τ : T → ℝ} (hτ : Tendsto τ l atTop)
    {f : S → ℝ} (hf : Measurable f) (hnonneg : ∀ s, 0 ≤ f s)
    {k : ℝ} (hk : 0 < k) (hNull : μ.variation {s | f s = 0} = 0)
    {A : T → S → ℂ} (hMeas : ∀ᶠ t in l, AEStronglyMeasurable (A t) μ.variation)
    (hBound : ∀ᶠ t in l, ∀ᵐ s ∂μ.variation, ‖A t s‖ ≤ Real.exp (-k * τ t * f s)) :
    Tendsto (fun t => μ.integral (A t) B) l (𝓝 0) := by
  have hLimit := tendsto_integral_exp_neg_mul_phase μ.variation hτ hf hnonneg hk
  rw [Measure.real_def, hNull, ENNReal.toReal_zero] at hLimit
  have hUpper := hLimit.const_mul ‖B‖
  rw [mul_zero] at hUpper
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hUpper
  filter_upwards [hMeas, hBound, hτ.eventually (eventually_ge_atTop (0 : ℝ))] with t hM hB ht
  have hExpInt : Integrable (fun s => Real.exp (-k * τ t * f s)) μ.variation := by
    exact Integrable.of_bound
      (Real.measurable_exp.comp (measurable_const.mul hf)).aestronglyMeasurable 1
      (Eventually.of_forall fun s => exp_neg_mul_le_one hk.le ht (hnonneg s))
  have hAInt : Integrable (A t) μ.variation := hExpInt.mono' hM hB
  apply (VectorMeasure.norm_integral_le_integral_norm (B := B)).trans
  exact mul_le_mul_of_nonneg_left (integral_mono_ae hAInt.norm hExpInt hB) B.opNorm_nonneg

/-- The transverse real phase leaves the modulus unchanged along a complex
path. Only the imaginary part of the longitudinal coefficient contributes. -/
theorem norm_normalized_herglotz_planeWave (k a f : ℝ) (ζ : ℂ) :
    ‖Complex.exp (Complex.I * (k : ℂ) * ((a : ℂ) + ζ * (f : ℂ)))‖ =
      Real.exp (-k * ζ.im * f) := by
  rw [Complex.norm_exp]
  simp [Complex.mul_re, Complex.mul_im, Complex.add_im]
  ring

/-- The normalized complex Herglotz integral along a complex path tends to
zero when its limiting direction carries no total-variation mass. -/
theorem tendsto_vectorIntegral_complex_exp_phase
    {S T : Type*} [MeasurableSpace S] (μ : VectorMeasure S ℂ)
    [IsFiniteMeasure μ.variation] {l : Filter T} [l.IsCountablyGenerated]
    {ζ : T → ℂ} (hζ : Tendsto (fun t => (ζ t).im) l atTop)
    {a : T → S → ℝ} (ha : ∀ᶠ t in l, Measurable (a t))
    {f : S → ℝ} (hf : Measurable f) (hnonneg : ∀ s, 0 ≤ f s)
    {k : ℝ} (hk : 0 < k) (hNull : μ.variation {s | f s = 0} = 0) :
    Tendsto (fun t => ∫ᵛ s, Complex.exp (Complex.I * (k : ℂ) * ((a t s : ℂ) + ζ t * (f s : ℂ)))
      ∂[ContinuousLinearMap.mul ℝ ℂ; μ]) l (𝓝 0) := by
  apply tendsto_vectorIntegral_zero_of_exp_phase_bound μ _ hζ hf hnonneg hk hNull
  · filter_upwards [ha] with t ht
    have hComplex : Measurable fun s => ((a t s : ℂ) + ζ t * (f s : ℂ)) :=
      (Complex.continuous_ofReal.measurable.comp ht).add
        (measurable_const.mul (Complex.continuous_ofReal.measurable.comp hf))
    exact (Complex.continuous_exp.measurable.comp
      (measurable_const.mul hComplex)).aestronglyMeasurable
  · exact Eventually.of_forall fun t => Eventually.of_forall fun s =>
      (norm_normalized_herglotz_planeWave k (a t s) (f s) (ζ t)).le

private theorem unitSphere_norm (d : UnitSphere3) : ‖(d : Space3)‖ = 1 := by
  simpa only [Metric.mem_sphere, dist_zero_right] using d.property

/-- The direction antipodal to the given unit direction. -/
@[expose] def unitSphereAntipode (d : UnitSphere3) : UnitSphere3 :=
  ⟨-(d : Space3), by
    simpa only [Metric.mem_sphere, dist_zero_right, norm_neg] using unitSphere_norm d⟩

/-- The angular surface measure cannot charge a singleton, since its radial
cone is contained in a proper Euclidean line. -/
theorem unitSphere_toSphere_singleton_null (d : UnitSphere3) :
    (volume : Measure Space3).toSphere {d} = 0 := by
  let L := Submodule.span ℝ ({(d : Space3)} : Set Space3)
  have hd : (d : Space3) ≠ 0 := by
    intro h
    simpa [h] using unitSphere_norm d
  have hL : L ≠ ⊤ := by
    have hDim : Module.finrank ℝ L = 1 := finrank_span_singleton hd
    intro h
    rw [h, finrank_top, finrank_euclideanSpace_fin] at hDim
    omega
  rw [Measure.toSphere_apply' _ (measurableSet_singleton d), Set.image_singleton]
  have hSub : (Ioo (0 : ℝ) 1 • ({(d : Space3)} : Set Space3)) ⊆ (L : Set Space3) := by
    rintro _ ⟨r, -, y, hy, rfl⟩
    have hy' : y ∈ L := Submodule.subset_span hy
    exact L.smul_mem r hy'
  rw [measure_mono_null hSub (Measure.addHaar_submodule volume L hL), mul_zero]

/-- The forward endpoint is the only direction with zero forward damping. -/
theorem unitSphere_forward_phase_zero (d : UnitSphere3) :
    {ω : UnitSphere3 | 1 - ⟪(d : Space3), (ω : Space3)⟫_ℝ = 0} = {d} := by
  ext ω
  rw [Set.mem_ofPred_eq, Set.mem_singleton_iff, sub_eq_zero, eq_comm,
    inner_eq_one_iff_of_norm_eq_one (unitSphere_norm d) (unitSphere_norm ω)]
  exact eq_comm.trans Subtype.coe_inj

private theorem continuous_unitSphere_forward_phase (d : UnitSphere3) :
    Continuous (fun ω : UnitSphere3 => 1 - ⟪(d : Space3), (ω : Space3)⟫_ℝ) :=
  continuous_const.sub (continuous_const.inner continuous_subtype_val)

private theorem unitSphere_forward_phase_nonneg (d ω : UnitSphere3) :
    0 ≤ 1 - ⟪(d : Space3), (ω : Space3)⟫_ℝ :=
  sub_nonneg.mpr (real_inner_le_one_of_norm_eq_one (unitSphere_norm d) (unitSphere_norm ω))

/-- On the sphere the nonnegative forward damping integral limits to the
forward atom. In particular it vanishes whenever the forward atom is absent. -/
theorem tendsto_unitSphere_forward_damping
    (μ : Measure UnitSphere3) [IsFiniteMeasure μ] {d : UnitSphere3}
    {T : Type*} {l : Filter T} [l.IsCountablyGenerated] {τ : T → ℝ}
    (hτ : Tendsto τ l atTop) {k : ℝ} (hk : 0 < k) :
    Tendsto (fun t => ∫ ω : UnitSphere3,
        Real.exp (-k * τ t * (1 - ⟪(d : Space3), (ω : Space3)⟫_ℝ)) ∂μ)
      l (𝓝 (μ.real {d})) := by
  simpa only [unitSphere_forward_phase_zero] using
    tendsto_integral_exp_neg_mul_phase μ hτ (continuous_unitSphere_forward_phase d).measurable
      (unitSphere_forward_phase_nonneg d) hk

/-- The same limit for the sign `1 + d · ω` leaves the backward atom. -/
theorem tendsto_unitSphere_backward_damping
    (μ : Measure UnitSphere3) [IsFiniteMeasure μ] {d : UnitSphere3}
    {T : Type*} {l : Filter T} [l.IsCountablyGenerated] {τ : T → ℝ}
    (hτ : Tendsto τ l atTop) {k : ℝ} (hk : 0 < k) :
    Tendsto (fun t => ∫ ω : UnitSphere3,
        Real.exp (-k * τ t * (1 + ⟪(d : Space3), (ω : Space3)⟫_ℝ)) ∂μ)
      l (𝓝 (μ.real {unitSphereAntipode d})) := by
  simpa [unitSphereAntipode, inner_neg_left, sub_neg_eq_add] using
    tendsto_unitSphere_forward_damping (d := unitSphereAntipode d) μ hτ hk

/-- A Herglotz field divided by the incident wave along the complex path
`t e + ζ(t) d` tends to zero as `Im ζ` tends to minus infinity, provided its
angular measure has no forward atom. The transverse term `a` can in
particular be `t * ⟪e, ω⟫_ℝ` with `e` perpendicular to `d`. -/
theorem tendsto_unitSphere_herglotz_div_incident
    (μ : VectorMeasure UnitSphere3 ℂ) [IsFiniteMeasure μ.variation] {d : UnitSphere3}
    {T : Type*} {l : Filter T} [l.IsCountablyGenerated] {ζ : T → ℂ}
    (hζ : Tendsto (fun t => (ζ t).im) l atBot) {a : T → UnitSphere3 → ℝ}
    (ha : ∀ᶠ t in l, Measurable (a t))
    {k : ℝ} (hk : 0 < k) (hNull : μ.variation {d} = 0) :
    Tendsto (fun t => ∫ᵛ ω, Complex.exp (Complex.I * (k : ℂ) * ((a t ω : ℂ) +
        ζ t * ((⟪(d : Space3), (ω : Space3)⟫_ℝ - 1 : ℝ) : ℂ)))
      ∂[ContinuousLinearMap.mul ℝ ℂ; μ]) l (𝓝 0) := by
  have hN : Tendsto (fun t => (-ζ t).im) l atTop := by
    simpa only [Complex.neg_im, Function.comp_def] using tendsto_neg_atBot_atTop.comp hζ
  have h := tendsto_vectorIntegral_complex_exp_phase μ (ζ := fun t => -ζ t) hN ha
    (continuous_unitSphere_forward_phase d).measurable (unitSphere_forward_phase_nonneg d) hk
    (by rwa [unitSphere_forward_phase_zero])
  refine h.congr fun t => ?_
  congr 1
  funext ω
  rw [neg_mul, ← mul_neg, ← Complex.ofReal_neg, neg_sub]

end InverseScattering
