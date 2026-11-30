module

public import Mathlib.Analysis.InnerProductSpace.Projection.Basic
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.Analysis.SpecialFunctions.Integrability.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # Local ring trace observations

The azimuthal average of the free Green singularity has logarithmic
growth in meridian distance. Here we prove the square-integrability
and the resulting residual estimate for a given integral observation.
-/

public section

open MeasureTheory Set
open scoped ENNReal InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- Integrating the inverse distance in one angular variable has at most
logarithmic growth in the remaining positive transverse distance. -/
theorem ring_angular_kernel_integral_le {s a L : ℝ}
    (hs : 0 < s) (ha : 0 < a) (hL : s ≤ L) :
    (∫ θ in (0 : ℝ)..L, (Real.sqrt (s ^ 2 + (a * θ) ^ 2))⁻¹) ≤
      1 + a⁻¹ * Real.log (L / s) := by
  let f : ℝ → ℝ := fun θ => (Real.sqrt (s ^ 2 + (a * θ) ^ 2))⁻¹
  have hpos (θ : ℝ) : 0 < Real.sqrt (s ^ 2 + (a * θ) ^ 2) :=
    Real.sqrt_pos_of_pos (by positivity)
  have hcont : Continuous f :=
    ((continuous_const.add ((continuous_const.mul continuous_id).pow 2)).sqrt).inv₀
      (fun θ => (hpos θ).ne')
  have hfirst : (∫ θ in (0 : ℝ)..s, f θ) ≤ 1 := by
    have h := intervalIntegral.integral_mono_on (μ := volume) hs.le (hcont.intervalIntegrable 0 s)
      intervalIntegrable_const (g := fun _ : ℝ => s⁻¹)
      (fun θ _ => inv_anti₀ hs (Real.le_sqrt_of_sq_le (le_add_of_nonneg_right (sq_nonneg (a * θ)))))
    simpa only [intervalIntegral.integral_const, sub_zero, smul_eq_mul,
      mul_inv_cancel₀ hs.ne'] using h
  have htail : ContinuousOn (fun θ : ℝ => a⁻¹ * θ⁻¹) (uIcc s L) := by
    rw [uIcc_of_le hL]
    apply continuousOn_const.mul
    exact continuousOn_id.inv₀ (fun θ hθ => (hs.trans_le hθ.1).ne')
  have hsecond : (∫ θ in s..L, f θ) ≤ a⁻¹ * Real.log (L / s) := by
    have h := intervalIntegral.integral_mono_on (μ := volume) hL (hcont.intervalIntegrable s L)
      htail.intervalIntegrable (fun θ hθ => by
        have hle : a * θ ≤ Real.sqrt (s ^ 2 + (a * θ) ^ 2) :=
          Real.le_sqrt_of_sq_le (le_add_of_nonneg_left (sq_nonneg s))
        have hθpos : 0 < θ := hs.trans_le hθ.1
        simpa only [mul_inv] using inv_anti₀ (mul_pos ha hθpos) hle)
    simpa only [intervalIntegral.integral_const_mul,
      integral_inv_of_pos hs (hs.trans_le hL)] using h
  change (∫ θ in (0 : ℝ)..L, f θ) ≤ _
  rw [← intervalIntegral.integral_add_adjacent_intervals
    (hcont.intervalIntegrable 0 s) (hcont.intervalIntegrable s L)]
  exact add_le_add hfirst hsecond

/-- The sine half-angle kernel from the actual squared azimuthal distance
has the same logarithmic upper bound on a half period. -/
theorem ring_sine_kernel_integral_le {s a : ℝ}
    (hs : 0 < s) (ha : 0 < a) (hπ : s ≤ Real.pi) :
    (∫ θ in (0 : ℝ)..Real.pi,
      (Real.sqrt (s ^ 2 + (a * Real.sin (θ / 2)) ^ 2))⁻¹) ≤
      1 + (a / Real.pi)⁻¹ * Real.log (Real.pi / s) := by
  let f : ℝ → ℝ := fun θ => (Real.sqrt (s ^ 2 + (a * Real.sin (θ / 2)) ^ 2))⁻¹
  let g : ℝ → ℝ := fun θ => (Real.sqrt (s ^ 2 + ((a / Real.pi) * θ) ^ 2))⁻¹
  have hpos (z : ℝ) : 0 < Real.sqrt (s ^ 2 + z ^ 2) :=
    Real.sqrt_pos_of_pos (add_pos_of_pos_of_nonneg (sq_pos_of_pos hs) (sq_nonneg z))
  have hf : Continuous f :=
    ((continuous_const.add
      ((continuous_const.mul (Real.continuous_sin.comp (continuous_id.div_const 2))).pow 2)).sqrt).inv₀
      (fun θ => (hpos (a * Real.sin (θ / 2))).ne')
  have hg : Continuous g :=
    ((continuous_const.add ((continuous_const.mul continuous_id).pow 2)).sqrt).inv₀
      (fun θ => (hpos ((a / Real.pi) * θ)).ne')
  have hfg : ∀ θ ∈ Icc (0 : ℝ) Real.pi, f θ ≤ g θ := by
    intro θ hθ
    have hlower : θ / Real.pi ≤ Real.sin (θ / 2) := by
      calc
        _ = 2 / Real.pi * (θ / 2) := by ring
        _ ≤ _ := Real.mul_le_sin (by linarith [hθ.1]) (by linarith [hθ.2])
    have hmul : (a / Real.pi) * θ ≤ a * Real.sin (θ / 2) := by
      rw [show (a / Real.pi) * θ = a * (θ / Real.pi) by ring]
      exact mul_le_mul_of_nonneg_left hlower ha.le
    apply inv_anti₀ (hpos ((a / Real.pi) * θ))
    apply Real.sqrt_le_sqrt
    exact add_le_add_right
      (pow_le_pow_left₀ (mul_nonneg (div_nonneg ha.le Real.pi_pos.le) hθ.1) hmul 2) _
  have h := intervalIntegral.integral_mono_on (μ := volume) Real.pi_pos.le
    (hf.intervalIntegrable 0 Real.pi) (hg.intervalIntegrable 0 Real.pi) hfg
  exact h.trans (ring_angular_kernel_integral_le hs (div_pos ha Real.pi_pos) hπ)

private theorem log_sq_le_small_rpow {x : ℝ} (hx : 0 < x) (hx₁ : x ≤ 1) :
    Real.log x ^ 2 ≤ 16 * x ^ (-(1 / 2 : ℝ)) := by
  have hy := Real.rpow_pos_of_pos hx (-(1 / 4 : ℝ))
  have h := (Real.log_le_sub_one_of_pos hy).trans (sub_le_self _ zero_le_one)
  rw [Real.log_rpow hx] at h
  have hlog : 0 ≤ -Real.log x :=
    neg_nonneg.mpr (Real.log_nonpos hx.le hx₁)
  have hbound : -Real.log x ≤ 4 * x ^ (-(1 / 4 : ℝ)) := by linarith
  calc
    Real.log x ^ 2 = (-Real.log x) ^ 2 := by ring
    _ ≤ (4 * x ^ (-(1 / 4 : ℝ))) ^ 2 := by gcongr
    _ = 16 * x ^ (-(1 / 2 : ℝ)) := by
      rw [mul_pow, ← Real.rpow_mul_natCast hx.le]
      norm_num

private theorem intervalIntegrable_log_sq_nonneg {r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x : ℝ => Real.log x ^ 2) volume 0 r := by
  have hsmall {b : ℝ} (hb : 0 < b) (hb₁ : b ≤ 1) :
      IntervalIntegrable (fun x : ℝ => Real.log x ^ 2) volume 0 b := by
    rw [intervalIntegrable_iff_integrableOn_Ioo_of_le hb.le]
    have hpower : IntegrableOn (fun x : ℝ => x ^ (-(1 / 2 : ℝ))) (Ioo 0 b) :=
      (intervalIntegral.integrableOn_Ioo_rpow_iff hb).2 (by norm_num)
    refine (hpower.const_mul 16).mono' (Real.measurable_log.pow_const 2).aestronglyMeasurable ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    exact log_sq_le_small_rpow hx.1 (hx.2.le.trans hb₁)
  rcases hr.eq_or_lt with rfl | hr
  · exact IntervalIntegrable.refl
  by_cases hr₁ : r ≤ 1
  · exact hsmall hr hr₁
  have htail : ContinuousOn (fun x : ℝ => Real.log x ^ 2) (uIcc 1 r) := by
    rw [uIcc_of_le (le_of_not_ge hr₁)]
    exact (Real.continuousOn_log.mono (fun _ hx => ne_of_gt (zero_lt_one.trans_le hx.1))).pow 2
  exact (hsmall zero_lt_one le_rfl).trans htail.intervalIntegrable

private theorem intervalIntegrable_log_sq_zero (r : ℝ) :
    IntervalIntegrable (fun x : ℝ => Real.log x ^ 2) volume 0 r := by
  by_cases hr : 0 ≤ r
  · exact intervalIntegrable_log_sq_nonneg hr
  have h := (IntervalIntegrable.iff_comp_neg).mp
    (intervalIntegrable_log_sq_nonneg (by linarith : 0 ≤ -r))
  simpa only [neg_zero, neg_neg, Real.log_neg_eq_log] using h

/-- The square of a shifted logarithm is integrable on any finite interval,
including when the source is on or inside the interval. -/
theorem ring_log_sq_integrableOn_Icc {a b : ℝ} (hab : a ≤ b) (c : ℝ) :
    IntegrableOn (fun x : ℝ => Real.log (x - c) ^ 2) (Icc a b) := by
  rw [← intervalIntegrable_iff_integrableOn_Icc_of_le hab]
  have h := ((intervalIntegrable_log_sq_zero (a - c)).symm.trans
    (intervalIntegrable_log_sq_zero (b - c))).comp_sub_right c
  simpa only [sub_add_cancel] using h

/-- The logarithmic meridian kernel belongs to Lebesgue \(L^2\). -/
theorem ring_log_memLp_Icc {a b : ℝ} (hab : a ≤ b) (c : ℝ) :
    MemLp (fun x : ℝ => Real.log (x - c)) 2 (volume.restrict (Icc a b)) :=
  (memLp_two_iff_integrable_sq
    (Real.measurable_log.comp (measurable_id.sub_const c)).aestronglyMeasurable).2
      (ring_log_sq_integrableOn_Icc hab c)

/-- A measurable meridian kernel bounded by a constant times
\(1+|\log|x-c||\) determines an \(L^2\) observation. -/
theorem ring_kernel_memLp_of_log_bound {a b c C : ℝ} (hab : a ≤ b) {K : ℝ → ℂ}
    (hK : AEStronglyMeasurable K (volume.restrict (Icc a b)))
    (hbound : ∀ᵐ x ∂(volume.restrict (Icc a b)),
      ‖K x‖ ≤ C * (1 + |Real.log (x - c)|)) :
    MemLp K 2 (volume.restrict (Icc a b)) := by
  have hmajor :=
    ((memLp_const (1 : ℝ)).add (ring_log_memLp_Icc hab c).norm).const_smul C
  apply hmajor.mono' hK
  filter_upwards [hbound] with x hx
  simpa only [Pi.smul_apply, Pi.add_apply, smul_eq_mul, Real.norm_eq_abs] using hx

/-- The same kernel remains square-integrable for a physical meridian measure
with bounded density relative to the interval measure. -/
theorem ring_kernel_memLp_of_log_bound_weighted {a b c C : ℝ} (hab : a ≤ b)
    {K : ℝ → ℂ} {ν : Measure ℝ} (M : NNReal)
    (hν : ν ≤ (M : ENNReal) • volume.restrict (Icc a b))
    (hK : AEStronglyMeasurable K (volume.restrict (Icc a b)))
    (hbound : ∀ᵐ x ∂(volume.restrict (Icc a b)),
      ‖K x‖ ≤ C * (1 + |Real.log (x - c)|)) :
    MemLp K 2 ν :=
  ((ring_kernel_memLp_of_log_bound hab hK hbound).smul_measure_nnreal (c := M)).mono_measure hν

/-- A fixed observation of every residual bounds the distance to an
arbitrary (possibly nonclosed) trace submodule. -/
theorem ring_observation_div_le_infDist
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (T : Submodule ℂ H) (g K : H) (A : ℂ) (hK : 0 < ‖K‖)
    (hobs : ∀ t ∈ T, ⟪K, g - t⟫_ℂ = A) :
    ‖A‖ / ‖K‖ ≤ Metric.infDist g T := by
  refine (Metric.le_infDist ⟨0, T.zero_mem⟩).2 ?_
  intro t ht
  rw [div_le_iff₀ hK, dist_eq_norm, mul_comm]
  rw [← hobs t ht]
  exact norm_inner_le_norm (𝕜 := ℂ) _ _

/-- Applied to complex \(L^2\), use the conjugate of the physical Green
kernel as the Hilbert vector to recover the bilinear Green observation. -/
theorem ring_integral_observation_div_le_infDist
    {X : Type*} [MeasurableSpace X] {μ : Measure X}
    (T : Submodule ℂ (Lp ℂ 2 μ)) (g K : Lp ℂ 2 μ) (A : ℂ) (hK : 0 < ‖K‖)
    (hobs : ∀ t ∈ T, (∫ x, star (K x) * (g - t) x ∂μ) = A) :
    ‖A‖ / ‖K‖ ≤ Metric.infDist g T := by
  refine ring_observation_div_le_infDist T g K A hK ?_
  intro t ht
  rw [L2.inner_def]
  simp only [RCLike.inner_apply']
  exact hobs t ht

end InverseScattering
