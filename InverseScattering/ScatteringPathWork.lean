module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # The integrated speed and work of a scattering path -/

public section

open MeasureTheory Set
open Filter

set_option autoImplicit false

namespace InverseScattering

/-- An integrable nonnegative work and an integrable nonnegative operator bound
control the integrated speed whenever their product bounds the squared speed.
No quotient by the work is needed, so stalled times are included. -/
theorem scatteringPath_integral_speed_sq_le {T H : Type*} [MeasurableSpace T]
    [NormedAddCommGroup H] {μ : Measure T} {velocity : T → H} {work bound : T → ℝ}
    (hv : AEStronglyMeasurable velocity μ) (hw : Integrable work μ)
    (hb : Integrable bound μ) (hw₀ : ∀ᵐ t ∂μ, 0 ≤ work t)
    (hb₀ : ∀ᵐ t ∂μ, 0 ≤ bound t)
    (hpoint : ∀ᵐ t ∂μ, ‖velocity t‖ ^ 2 ≤ work t * bound t) :
    (∫ t, ‖velocity t‖ ∂μ) ^ 2 ≤ (∫ t, work t ∂μ) * (∫ t, bound t ∂μ) := by
  have hsqrt (f : T → ℝ) (hf : Integrable f μ) (hf₀ : ∀ᵐ t ∂μ, 0 ≤ f t) :
      MemLp (fun t => Real.sqrt (f t)) 2 μ := by
    apply (memLp_two_iff_integrable_sq
      (Real.continuous_sqrt.comp_aestronglyMeasurable hf.aestronglyMeasurable)).2
    apply hf.congr
    filter_upwards [hf₀] with t ht using (Real.sq_sqrt ht).symm
  have hroot_sq (f : T → ℝ) (hf₀ : ∀ᵐ t ∂μ, 0 ≤ f t) :
      (∫ t, Real.sqrt (f t) ^ (2 : ℝ) ∂μ) = ∫ t, f t ∂μ := by
    apply integral_congr_ae
    filter_upwards [hf₀] with t ht using by rw [Real.rpow_two, Real.sq_sqrt ht]
  have hholder : (2 : ℝ).HolderConjugate 2 := by
    exact Real.holderConjugate_iff.mpr ⟨by norm_num, by norm_num⟩
  have hcs := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ) hholder
    (Eventually.of_forall fun t => Real.sqrt_nonneg (work t))
    (Eventually.of_forall fun t => Real.sqrt_nonneg (bound t))
    (by simpa using hsqrt work hw hw₀) (by simpa using hsqrt bound hb hb₀)
  rw [hroot_sq work hw₀, hroot_sq bound hb₀] at hcs
  simp only [← Real.sqrt_eq_rpow] at hcs
  have hprod : Integrable (fun t => Real.sqrt (work t) * Real.sqrt (bound t)) μ := by
    refine ((hw.add hb).const_mul (1 / 2 : ℝ)).mono' ?_ ?_
    · exact (Real.continuous_sqrt.comp_aestronglyMeasurable hw.aestronglyMeasurable).mul
        (Real.continuous_sqrt.comp_aestronglyMeasurable hb.aestronglyMeasurable)
    · filter_upwards [hw₀, hb₀] with t hwt hbt
      rw [Real.norm_of_nonneg (mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))]
      change _ ≤ (1 / 2 : ℝ) * (work t + bound t)
      nlinarith [sq_nonneg (Real.sqrt (work t) - Real.sqrt (bound t)),
        Real.sq_sqrt hwt, Real.sq_sqrt hbt]
  have hle : ∀ᵐ t ∂μ, ‖velocity t‖ ≤ Real.sqrt (work t) * Real.sqrt (bound t) := by
    filter_upwards [hw₀, hb₀, hpoint] with t hwt hbt ht
    rw [← Real.sqrt_mul hwt]
    exact (le_of_sq_le_sq (by rwa [Real.sq_sqrt (mul_nonneg hwt hbt)])
      (Real.sqrt_nonneg _))
  have hvint : Integrable (fun t => ‖velocity t‖) μ :=
    hprod.mono' hv.norm (by simpa using hle)
  have hL := (integral_mono_ae hvint hprod hle).trans hcs
  have hL₀ : 0 ≤ ∫ t, ‖velocity t‖ ∂μ := integral_nonneg fun _ => norm_nonneg _
  have hW₀ := integral_nonneg_of_ae hw₀
  have hB₀ := integral_nonneg_of_ae hb₀
  calc
    (∫ t, ‖velocity t‖ ∂μ) ^ 2 ≤
        (Real.sqrt (∫ t, work t ∂μ) * Real.sqrt (∫ t, bound t ∂μ)) ^ 2 :=
      pow_le_pow_left₀ hL₀ hL 2
    _ = (∫ t, work t ∂μ) * (∫ t, bound t ∂μ) := by
      rw [mul_pow, Real.sq_sqrt hW₀, Real.sq_sqrt hB₀]

section

variable {H K : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]

/-- The work of the velocity \(-iBB^*s\) is the squared norm of \(B^*s\).
The inner-product argument order follows Mathlib's second-slot linear convention. -/
theorem scatteringPath_factor_work (B : K →L[ℂ] H) (s v : H)
    (hv : v = (-Complex.I) • B (B.adjoint s)) :
    (inner ℂ s (Complex.I • v)).re = ‖B.adjoint s‖ ^ 2 := by
  rw [hv, smul_smul]
  simp only [mul_neg, Complex.I_mul_I, neg_neg, one_smul]
  simpa only [ContinuousLinearMap.adjoint_adjoint, ContinuousLinearMap.comp_apply,
    RCLike.re_to_complex] using
    (B.adjoint.apply_norm_sq_eq_inner_adjoint_right s).symm

/-- An arbitrary source vector yields the same pointwise speed bound. This
also applies when the angular input is a measure and only its factored source
belongs to a Hilbert space. -/
theorem scatteringPath_source_speed_sq_le (B : K →L[ℂ] H) (source : K) (velocity : H)
    (hv : velocity = (-Complex.I) • B source) :
    ‖velocity‖ ^ 2 ≤ ‖source‖ ^ 2 * ‖B ∘L B.adjoint‖ := by
  rw [hv, norm_smul]
  simp only [norm_neg, Complex.norm_I, one_mul]
  calc
    ‖B source‖ ^ 2 ≤ (‖B‖ * ‖source‖) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) (B.le_opNorm _) 2
    _ = ‖source‖ ^ 2 * ‖B ∘L B.adjoint‖ := by
      have h := B.adjoint.norm_adjoint_comp_self
      rw [ContinuousLinearMap.adjoint_adjoint] at h
      rw [h, mul_pow]
      have hnorm : ‖B.adjoint‖ = ‖B‖ := LinearIsometryEquiv.norm_map _ _
      rw [hnorm]
      ring

/-- Squared speed for the positive generator is bounded by its norm times
the work. -/
theorem scatteringPath_factor_speed_sq_le (B : K →L[ℂ] H) (s v : H)
    (hv : v = (-Complex.I) • B (B.adjoint s)) :
    ‖v‖ ^ 2 ≤ ‖B.adjoint s‖ ^ 2 * ‖B ∘L B.adjoint‖ :=
  scatteringPath_source_speed_sq_le B (B.adjoint s) v hv

/-- Path length is bounded by the integrated work and generator norm for
a measurable velocity with an almost-everywhere positive factorization. -/
theorem scatteringPath_integral_factor_speed_sq_le {T : Type*} [MeasurableSpace T]
    {μ : Measure T} {B : T → K →L[ℂ] H} {s velocity : T → H}
    (hv : AEStronglyMeasurable velocity μ)
    (hw : Integrable (fun t => ‖(B t).adjoint (s t)‖ ^ 2) μ)
    (hb : Integrable (fun t => ‖B t ∘L (B t).adjoint‖) μ)
    (hfactor : ∀ᵐ t ∂μ, velocity t = (-Complex.I) • B t ((B t).adjoint (s t))) :
    (∫ t, ‖velocity t‖ ∂μ) ^ 2 ≤
      (∫ t, ‖(B t).adjoint (s t)‖ ^ 2 ∂μ) * (∫ t, ‖B t ∘L (B t).adjoint‖ ∂μ) :=
  scatteringPath_integral_speed_sq_le hv hw hb
    (.of_forall fun _ => sq_nonneg _) (.of_forall fun _ => norm_nonneg _) <|
    hfactor.mono fun t ht => scatteringPath_factor_speed_sq_le (B t) (s t) (velocity t) ht

end

section

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- The contribution to signed area of a fixed reference vector is an
endpoint pairing, so it is zero for a returning trajectory. -/
theorem scatteringPath_reference_work {a b : ℝ} {s velocity : ℝ → H} (reference : H)
    (hs : ∀ t ∈ uIcc a b, HasDerivAt s (velocity t) t)
    (hv : IntervalIntegrable velocity volume a b) :
    (∫ t in a..b, (inner ℂ reference (Complex.I • velocity t)).re) =
      (inner ℂ reference (Complex.I • (s b - s a))).re := by
  let L : H →L[ℂ] ℂ := Complex.I • innerSL ℂ reference
  have hL : ∀ u : H, L u = inner ℂ reference (Complex.I • u) := fun u => by
    simp [L, innerSL_apply_apply, inner_smul_right]
  have hli : IntervalIntegrable (fun t => L (velocity t)) volume a b := ⟨L.integrable_comp hv.1, L.integrable_comp hv.2⟩
  simp_rw [← hL]
  change (∫ t in a..b, Complex.reCLM (L (velocity t))) = Complex.reCLM (L (s b - s a))
  rw [Complex.reCLM.intervalIntegral_comp_comm hli,
    L.intervalIntegral_comp_comm hv, intervalIntegral.integral_eq_sub_of_hasDerivAt hs hv]

/-- At a return, integrated work measured against the trajectory is unchanged
by subtracting any fixed reference point from that trajectory. -/
theorem scatteringPath_work_eq_centered_of_return {a b : ℝ} {s velocity : ℝ → H}
    (reference : H) (hs : ∀ t ∈ uIcc a b, HasDerivAt s (velocity t) t)
    (hv : ContinuousOn velocity (uIcc a b)) (hreturn : s b = s a) :
    (∫ t in a..b, (inner ℂ (s t) (Complex.I • velocity t)).re) =
      ∫ t in a..b, (inner ℂ (s t - reference) (Complex.I • velocity t)).re := by
  have hscont := HasDerivAt.continuousOn hs
  have hiv := ((continuous_const_smul Complex.I).comp_continuousOn hv)
  have hleft : IntervalIntegrable (fun t => (inner ℂ (s t) (Complex.I • velocity t)).re)
      volume a b :=
    (Complex.continuous_re.comp_continuousOn (hscont.inner hiv)).intervalIntegrable
  have href : IntervalIntegrable (fun t => (inner ℂ reference (Complex.I • velocity t)).re)
      volume a b :=
    (Complex.continuous_re.comp_continuousOn (continuousOn_const.inner hiv)).intervalIntegrable
  simp only [inner_sub_left, Complex.sub_re]
  rw [intervalIntegral.integral_sub hleft href, scatteringPath_reference_work reference hs
    hv.intervalIntegrable, hreturn]
  simp

omit [CompleteSpace H] in
/-- Closing a path from its displacement to the origin along the straight
chord makes zero contribution to the centered signed area. -/
theorem scatteringPath_radial_chord_work_zero (displacement : H) :
    (∫ t in (0 : ℝ)..1,
      (inner ℂ (((1 - t : ℝ) : ℂ) • displacement)
        (Complex.I • -displacement)).re) = 0 := by
  have hz (t : ℝ) :
      (inner ℂ (((1 - t : ℝ) : ℂ) • displacement)
        (Complex.I • -displacement)).re = 0 := by
    rw [inner_smul_left, inner_smul_right, inner_neg_right, inner_self_eq_norm_sq_to_K]
    simp [pow_two, Complex.mul_re, Complex.mul_im]
  simp_rw [hz]
  simp

end

end InverseScattering
