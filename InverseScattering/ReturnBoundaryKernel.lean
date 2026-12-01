module

public import Mathlib.MeasureTheory.Integral.Layercake
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Layer-cake bounds for boundary kernels with quadratic area growth -/

public section

open MeasureTheory Set Filter

set_option autoImplicit false

namespace InverseScattering

private theorem integral_tail_inv_sq (L : ℝ) {T : ℝ} (hT : 0 < T) :
    (∫ t in Ioi T, L / t ^ 2) = L / T := by
  calc
    (∫ t in Ioi T, L / t ^ 2) = ∫ t in Ioi T, L * t ^ (-2 : ℝ) := by
      apply setIntegral_congr_fun measurableSet_Ioi
      intro t ht
      change L / t ^ 2 = L * t ^ (-2 : ℝ)
      rw [Real.rpow_neg (hT.trans ht).le, Real.rpow_two, div_eq_mul_inv]
    _ = L / T := by
      rw [integral_const_mul, integral_Ioi_rpow_of_lt (by norm_num) hT]
      norm_num [Real.rpow_neg hT.le, div_eq_mul_inv]

private theorem tailIntegral_le {α : Type*} [MeasurableSpace α]
    {μ : Measure α} [IsFiniteMeasure μ] {f : α → ℝ} {L T : ℝ} (hT : 0 < T)
    (htail : ∀ t : ℝ, 0 < t → μ.real {x | t < f x} ≤ L / t ^ 2) :
    IntegrableOn (fun t : ℝ ↦ μ.real {x | t < f x}) (Ioi 0) ∧
      (∫ t in Ioi 0, μ.real {x | t < f x}) ≤ μ.real univ * T + L / T := by
  let tail : ℝ → ℝ := fun t ↦ μ.real {x | t < f x}
  have hmeas : Measurable tail :=
    (show Antitone tail from fun _ _ h ↦ measureReal_mono fun _ hx ↦ h.trans_lt hx).measurable
  have hsmallBound : IntegrableOn (fun _ : ℝ ↦ μ.real univ) (Ioc 0 T) :=
    integrableOn_const (by rw [Real.volume_Ioc]; exact ENNReal.ofReal_ne_top)
  have hlargeBound : IntegrableOn (fun t : ℝ ↦ L / t ^ 2) (Ioi T) := by
    have hpow : IntegrableOn (fun t : ℝ ↦ L * t ^ (-2 : ℝ)) (Ioi T) :=
      (integrableOn_Ioi_rpow_of_lt (a := -2) (by norm_num) hT).const_mul L
    refine hpow.congr_fun ?_ measurableSet_Ioi
    intro t ht
    change L * t ^ (-2 : ℝ) = L / t ^ 2
    rw [Real.rpow_neg (hT.trans ht).le, Real.rpow_two, div_eq_mul_inv]
  have hsmall : IntegrableOn tail (Ioc 0 T) := hsmallBound.mono' hmeas.aestronglyMeasurable
    ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t _ ↦ by
      rw [Real.norm_of_nonneg (measureReal_nonneg)]
      exact measureReal_mono (subset_univ _)))
  have hlarge : IntegrableOn tail (Ioi T) := hlargeBound.mono' hmeas.aestronglyMeasurable
    ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun t ht ↦ by
      rw [Real.norm_of_nonneg (measureReal_nonneg)]
      exact htail t (hT.trans ht)))
  refine ⟨?_, ?_⟩
  · rw [← Ioc_union_Ioi_eq_Ioi hT.le]
    exact hsmall.union hlarge
  · change (∫ t in Ioi 0, tail t) ≤ _
    rw [← Ioc_union_Ioi_eq_Ioi hT.le,
      setIntegral_union Ioc_disjoint_Ioi_same measurableSet_Ioi hsmall hlarge]
    calc
      _ ≤ (∫ _ : ℝ in Ioc 0 T, μ.real univ) + (∫ t in Ioi T, L / t ^ 2) := by
        apply add_le_add
        · exact setIntegral_mono_on hsmall hsmallBound measurableSet_Ioc
            (fun _ _ ↦ measureReal_mono (subset_univ _))
        · exact setIntegral_mono_on hlarge hlargeBound measurableSet_Ioi
            (fun t ht ↦ htail t (hT.trans ht))
      _ = _ := by
        rw [setIntegral_const, Real.volume_real_Ioc_of_le hT.le, sub_zero, smul_eq_mul,
          integral_tail_inv_sq L hT, mul_comm T]

/-- Quadratic tail control on a finite measure space implies integrability. -/
theorem integrable_of_quadratic_tail {α : Type*} [MeasurableSpace α] {μ : Measure α}
    [IsFiniteMeasure μ] {f : α → ℝ} (hf : AEStronglyMeasurable f μ)
    (hnonneg : 0 ≤ᵐ[μ] f) {L : ℝ}
    (htail : ∀ t : ℝ, 0 < t → μ.real {x | t < f x} ≤ L / t ^ 2) :
    Integrable f μ := by
  apply (lintegral_ofReal_ne_top_iff_integrable hf hnonneg).mp
  rw [lintegral_eq_lintegral_meas_lt μ hnonneg hf.aemeasurable]
  have htailint := (tailIntegral_le zero_lt_one htail).1
  have hEq : (∫⁻ t in Ioi 0, μ {x | t < f x}) =
      ∫⁻ t in Ioi 0, ENNReal.ofReal (μ.real {x | t < f x}) := by
    apply lintegral_congr
    intro t
    exact (ENNReal.ofReal_toReal (measure_ne_top μ _)).symm
  rw [hEq]
  exact htailint.lintegral_lt_top.ne

/-- Split the layer-cake integral at a positive threshold, using total area on the lower
interval and a weak square tail on the upper interval. -/
theorem integral_le_area_mul_add_tail_div {α : Type*} [MeasurableSpace α]
    {μ : Measure α} [IsFiniteMeasure μ] {f : α → ℝ} (hf : Integrable f μ)
    (hnonneg : 0 ≤ᵐ[μ] f) {L T : ℝ} (hT : 0 < T)
    (htail : ∀ t : ℝ, 0 < t → μ.real {x | t < f x} ≤ L / t ^ 2) :
    (∫ x, f x ∂μ) ≤ μ.real univ * T + L / T := by
  rw [hf.integral_eq_integral_meas_lt hnonneg]
  exact (tailIntegral_le hT htail).2

/-- Optimized weak square-tail estimate for positive total area and positive tail constant. -/
theorem integral_le_two_sqrt_area_mul_tail {α : Type*} [MeasurableSpace α]
    {μ : Measure α} [IsFiniteMeasure μ] {f : α → ℝ} (hf : Integrable f μ)
    (hnonneg : 0 ≤ᵐ[μ] f) {L : ℝ} (hL : 0 < L) (harea : 0 < μ.real univ)
    (htail : ∀ t : ℝ, 0 < t → μ.real {x | t < f x} ≤ L / t ^ 2) :
    (∫ x, f x ∂μ) ≤ 2 * Real.sqrt (μ.real univ * L) := by
  let A := μ.real univ
  let s := Real.sqrt (A * L)
  have hs : 0 < s := Real.sqrt_pos.2 (mul_pos harea hL)
  have hs_sq : s ^ 2 = A * L := Real.sq_sqrt (mul_nonneg harea.le hL.le)
  have hT : 0 < s / A := div_pos hs harea
  have hA : A ≠ 0 := harea.ne'
  have h₁ : A * (s / A) = s := by field_simp [hA]
  have h₂ : L / (s / A) = s := by
    apply (div_eq_iff hT.ne').2
    rw [← mul_div_assoc, ← pow_two, hs_sq]
    field_simp [hA]
  calc
    _ ≤ A * (s / A) + L / (s / A) :=
      integral_le_area_mul_add_tail_div hf hnonneg hT htail
    _ = 2 * s := by rw [h₁, h₂, two_mul]

/-- Inverse-distance kernels on surfaces with a quadratic ball-area bound. -/
theorem integral_inv_dist_le_two_sqrt_area_mul_growth {α : Type*}
    [PseudoMetricSpace α] [MeasurableSpace α] {μ : Measure α} [IsFiniteMeasure μ]
    (center : α) (hcar : AEMeasurable (fun x ↦ dist x center) μ)
    {L : ℝ} (hL : 0 < L) (harea : 0 < μ.real univ)
    (hball : ∀ r : ℝ, 0 < r → μ.real (Metric.ball center r) ≤ L * r ^ 2) :
    (∫ x, (dist x center)⁻¹ ∂μ) ≤ 2 * Real.sqrt (μ.real univ * L) := by
  have hnonneg : 0 ≤ᵐ[μ] (fun x ↦ (dist x center)⁻¹) :=
    Eventually.of_forall fun _ ↦ inv_nonneg.mpr dist_nonneg
  have htail : ∀ t : ℝ, 0 < t → μ.real {x | t < (dist x center)⁻¹} ≤ L / t ^ 2 := by
    intro t ht
    refine (measureReal_mono (s₂ := Metric.ball center t⁻¹) ?_).trans ?_
    · intro x hx
      change t < (dist x center)⁻¹ at hx
      exact (lt_inv_comm₀ ht (inv_pos.mp (ht.trans hx))).mp hx
    · simpa only [inv_pow, div_eq_mul_inv] using hball t⁻¹ (inv_pos.mpr ht)
  exact integral_le_two_sqrt_area_mul_tail
    (integrable_of_quadratic_tail hcar.inv.aestronglyMeasurable hnonneg htail)
    hnonneg hL harea htail

end InverseScattering
