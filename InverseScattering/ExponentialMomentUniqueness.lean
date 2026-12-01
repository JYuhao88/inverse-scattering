module

public import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.MeasureTheory.Function.AEEqOfLIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs

/-! # Exponential moments determine a finite real measure -/

public section

set_option autoImplicit false

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped ENNReal

namespace InverseScattering

private theorem expIntegrabilityInterior_of_exp_abs {μ : Measure ℝ} {a : ℝ}
    (hμ : Integrable (fun x : ℝ => Real.exp (a * |x|)) μ) :
    Ioo (-a) a ⊆ interior (integrableExpSet id μ) := by
  apply interior_maximal _ isOpen_Ioo
  intro t ht
  change Integrable (fun x : ℝ => Real.exp (t * x)) μ
  refine hμ.mono' (by fun_prop) (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _), Real.exp_le_exp]
  calc
    _ ≤ |t * x| := le_abs_self _
    _ = |t| * |x| := abs_mul _ _
    _ ≤ a * |x| := mul_le_mul_of_nonneg_right (abs_le.mpr ⟨ht.1.le, ht.2.le⟩) (abs_nonneg _)

/-- Two finite positive measures on the real line with a common exponential
moment agree if all of their power moments, including the masses, agree. -/
theorem measure_eq_of_exp_abs_and_power_moments
    {μ ν : Measure ℝ} [IsFiniteMeasure μ] [IsFiniteMeasure ν] {a : ℝ}
    (ha : 0 < a)
    (hμ : Integrable (fun x : ℝ => Real.exp (a * |x|)) μ)
    (hν : Integrable (fun x : ℝ => Real.exp (a * |x|)) ν)
    (hmom : ∀ n : ℕ, (∫ x : ℝ, x ^ n ∂μ) = ∫ x : ℝ, x ^ n ∂ν) : μ = ν := by
  let S : Set ℂ := {z | z.re ∈ Ioo (-a) a}
  have hμstrip := expIntegrabilityInterior_of_exp_abs hμ
  have hνstrip := expIntegrabilityInterior_of_exp_abs hν
  have hzero : (0 : ℂ) ∈ S := by simp [S, ha]
  have hμan : AnalyticOnNhd ℂ (complexMGF id μ) S :=
    fun z hz => analyticAt_complexMGF (hμstrip hz)
  have hνan : AnalyticOnNhd ℂ (complexMGF id ν) S :=
    fun z hz => analyticAt_complexMGF (hνstrip hz)
  have hjet (n : ℕ) : iteratedDeriv n (complexMGF id μ) 0 = iteratedDeriv n (complexMGF id ν) 0 := by
    rw [iteratedDeriv_complexMGF (hμstrip hzero), iteratedDeriv_complexMGF (hνstrip hzero)]
    simp only [id_eq, zero_mul, Complex.exp_zero, mul_one, ← Complex.ofReal_pow,
      integral_complex_ofReal, hmom n]
  have hcoeff : (fun n : ℕ => iteratedDeriv n (complexMGF id μ) 0 / (n.factorial : ℂ)) =
      (fun n : ℕ => iteratedDeriv n (complexMGF id ν) 0 / (n.factorial : ℂ)) :=
    funext fun n => by rw [hjet n]
  have hμseries := (hμan 0 hzero).hasFPowerSeriesAt
  have hνseries := (hνan 0 hzero).hasFPowerSeriesAt
  rw [← hcoeff] at hνseries
  have hgerm : complexMGF id μ =ᶠ[𝓝 (0 : ℂ)] complexMGF id ν := by
    filter_upwards [hμseries.eventually_hasSum, hνseries.eventually_hasSum] with z h1 h2
    simpa only [zero_add] using h1.unique h2
  have hconn : IsPreconnected S :=
    ((convex_Ioo (-a) a).linear_preimage Complex.reLm).isPreconnected
  have hEq := hμan.eqOn_of_preconnected_of_eventuallyEq hνan hconn hzero hgerm
  apply Measure.ext_of_charFun
  funext t
  rw [← complexMGF_id_mul_I, ← complexMGF_id_mul_I]
  apply hEq
  simp [S, ha, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im]

private theorem toReal_ofReal_eq_max (r : ℝ) : (ENNReal.ofReal r).toReal = max r 0 := by
  by_cases hr : 0 ≤ r
  · rw [ENNReal.toReal_ofReal hr, max_eq_left hr]
  · have hn : r ≤ 0 := le_of_not_ge hr
    rw [ENNReal.ofReal_eq_zero.mpr hn, ENNReal.toReal_zero, max_eq_right hn]

private theorem integrable_exp_abs_withDensity_ofReal {μ : Measure ℝ} {a : ℝ} {h : ℝ → ℝ}
    (hh : AEMeasurable h μ)
    (hexp : Integrable (fun x : ℝ => Real.exp (a * |x|) * |h x|) μ) :
    Integrable (fun x : ℝ => Real.exp (a * |x|)) (μ.withDensity fun x => ENNReal.ofReal (h x)) := by
  apply (integrable_withDensity_iff_integrable_smul₀' hh.ennreal_ofReal
    (ae_of_all _ fun _ => ENNReal.ofReal_lt_top)).2
  refine hexp.mono' (hh.ennreal_ofReal.ennreal_toReal.aestronglyMeasurable.smul (by fun_prop))
    (ae_of_all _ fun x => ?_)
  rw [smul_eq_mul, toReal_ofReal_eq_max, norm_mul, Real.norm_eq_abs, abs_of_nonneg (le_max_right _ _),
    Real.norm_eq_abs, abs_of_pos (Real.exp_pos _), mul_comm]
  exact mul_le_mul_of_nonneg_left (max_le (le_abs_self _) (abs_nonneg _)) (Real.exp_pos _).le

/-- A real density with an exponentially integrable absolute value vanishes
almost everywhere if it annihilates every real power. -/
theorem ae_eq_zero_of_weighted_exp_abs_and_power_moments_zero
    {μ : Measure ℝ} [IsFiniteMeasure μ] {a : ℝ} {h : ℝ → ℝ}
    (ha : 0 < a) (hh : AEMeasurable h μ)
    (hexp : Integrable (fun x : ℝ => Real.exp (a * |x|) * |h x|) μ)
    (hmom : ∀ n : ℕ, (∫ x : ℝ, x ^ n * h x ∂μ) = 0) :
    h =ᵐ[μ] 0 := by
  let f : ℝ → ℝ≥0∞ := fun x => ENNReal.ofReal (h x)
  let g : ℝ → ℝ≥0∞ := fun x => ENNReal.ofReal (-h x)
  have hf : AEMeasurable f μ := hh.ennreal_ofReal
  have hg : AEMeasurable g μ := hh.neg.ennreal_ofReal
  have hft : ∀ᵐ x ∂μ, f x < ∞ := ae_of_all _ fun _ => ENNReal.ofReal_lt_top
  have hgt : ∀ᵐ x ∂μ, g x < ∞ := ae_of_all _ fun _ => ENNReal.ofReal_lt_top
  have hi : Integrable h μ := by
    refine hexp.mono' hh.aestronglyMeasurable (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs]
    exact le_mul_of_one_le_left (abs_nonneg _) (Real.one_le_exp (mul_nonneg ha.le (abs_nonneg _)))
  let : IsFiniteMeasure (μ.withDensity f) := isFiniteMeasure_withDensity_ofReal hi.hasFiniteIntegral
  let : IsFiniteMeasure (μ.withDensity g) := isFiniteMeasure_withDensity_ofReal hi.neg.hasFiniteIntegral
  have hpos : Integrable (fun x : ℝ => Real.exp (a * |x|)) (μ.withDensity f) :=
    integrable_exp_abs_withDensity_ofReal hh hexp
  have hneg : Integrable (fun x : ℝ => Real.exp (a * |x|)) (μ.withDensity g) :=
    integrable_exp_abs_withDensity_ofReal hh.neg (by simpa only [abs_neg] using hexp)
  have hzero : (0 : ℝ) ∈ Ioo (-a) a := by simp [ha]
  have hmeasure : μ.withDensity f = μ.withDensity g := by
    apply measure_eq_of_exp_abs_and_power_moments ha hpos hneg
    intro n
    have hp := (integrable_withDensity_iff_integrable_smul₀' hf hft).1
      (integrable_pow_of_mem_interior_integrableExpSet
        (expIntegrabilityInterior_of_exp_abs hpos hzero) n)
    have hn := (integrable_withDensity_iff_integrable_smul₀' hg hgt).1
      (integrable_pow_of_mem_interior_integrableExpSet
        (expIntegrabilityInterior_of_exp_abs hneg hzero) n)
    rw [integral_withDensity_eq_integral_toReal_smul₀ hf hft,
      integral_withDensity_eq_integral_toReal_smul₀ hg hgt]
    apply sub_eq_zero.mp
    simp only [id_eq] at hp hn
    rw [← integral_sub hp hn]
    simpa only [Pi.sub_apply, smul_eq_mul, f, g, toReal_ofReal_eq_max, ← sub_mul,
      max_zero_sub_max_neg_zero_eq_self, mul_comm (h _)] using hmom n
  filter_upwards [(withDensity_eq_iff_of_sigmaFinite hf hg).mp hmeasure] with x hx
  have hre := congrArg ENNReal.toReal hx
  calc
    h x = max (h x) 0 - max (-h x) 0 := (max_zero_sub_max_neg_zero_eq_self _).symm
    _ = 0 := sub_eq_zero.mpr (by simpa only [f, g, toReal_ofReal_eq_max] using hre)

/-- Polynomials have trivial real `L²` annihilator for a finite measure on
the line with an exponential moment. -/
theorem ae_eq_zero_of_exp_abs_and_memLp_two_and_power_moments_zero
    {μ : Measure ℝ} [IsFiniteMeasure μ] {a : ℝ} {h : ℝ → ℝ}
    (ha : 0 < a) (hexp : Integrable (fun x : ℝ => Real.exp (a * |x|)) μ)
    (hh : MemLp h 2 μ) (hmom : ∀ n : ℕ, (∫ x : ℝ, x ^ n * h x ∂μ) = 0) :
    h =ᵐ[μ] 0 := by
  have hhalf : MemLp (fun x : ℝ => Real.exp (a / 2 * |x|)) 2 μ := by
    apply (memLp_two_iff_integrable_sq (by fun_prop)).2
    convert hexp using 1
    ext x
    rw [pow_two, ← Real.exp_add]
    congr 1
    ring
  have habs : MemLp (fun x : ℝ => |h x|) 2 μ := by
    simpa only [Real.norm_eq_abs] using hh.norm
  exact ae_eq_zero_of_weighted_exp_abs_and_power_moments_zero (half_pos ha) hh.aemeasurable
    (hhalf.integrable_mul habs) hmom

end InverseScattering
