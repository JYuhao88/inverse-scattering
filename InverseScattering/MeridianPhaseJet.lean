module

public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The leading quadratic change in a product with opposite phases -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- Evaluating the two factors at opposite ends of a pair of points,
then adding, cancels the zeroth and first order imaginary terms. -/
theorem imaginary_cross_phase_bracket (a b A B θ φ : ℝ) :
    (((a * B : ℝ) : ℂ) * Complex.exp (((θ - φ : ℝ) : ℂ) * Complex.I) +
      ((b * A : ℝ) : ℂ) * Complex.exp (((φ - θ : ℝ) : ℂ) * Complex.I)).im =
      (a * B - b * A) * Real.sin (θ - φ) := by
  simp only [Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, add_zero, Complex.exp_ofReal_mul_I_im]
  rw [show φ - θ = -(θ - φ) by ring, Real.sin_neg]
  ring

/-- The coefficient of the quadratic term is the product of the phase
derivative and the Wronskian of the two real amplitudes. -/
theorem phase_bracket_quadratic_limit {a b θ : ℝ → ℝ} {da db dθ : ℝ}
    (ha : HasDerivAt a da 0) (hb : HasDerivAt b db 0) (hθ : HasDerivAt θ dθ 0) :
    Tendsto (fun t => (a t * b 0 - b t * a 0) * Real.sin (θ t - θ 0) / t^2)
      (𝓝[≠] (0 : ℝ)) (𝓝 ((da * b 0 - db * a 0) * dθ)) := by
  have hA := ((ha.mul_const (b 0)).sub (hb.mul_const (a 0))).tendsto_slope_zero
  have hB := ((hθ.sub_const (θ 0)).sin).tendsto_slope_zero
  simp [smul_eq_mul, mul_comm (b 0) (a 0)] at hA hB
  apply (hA.mul hB).congr
  intro t
  simp only [div_eq_mul_inv, ← inv_pow]
  ring

/-- A nonzero logarithmic coefficient plus a bounded error cannot be the
normalized quadratic remainder of a Taylor expansion with finite second
coefficient. The bound is only needed near the puncture. -/
theorem no_finite_quadratic_coefficient_of_log
    {f : ℝ → ℝ} {c M : ℝ} (hc : c ≠ 0)
    (h : ∀ᶠ t in 𝓝[≠] (0 : ℝ), |f t / t^2 - c * Real.log t| ≤ M) :
    ¬ ∃ L : ℝ, Tendsto (fun t => f t / t^2) (𝓝[≠] (0 : ℝ)) (𝓝 L) := by
  rintro ⟨L, hL⟩
  have hNear := (Metric.tendsto_nhds.mp hL) 1 zero_lt_one
  have hLog := Real.tendsto_log_nhdsNE_zero.eventually
    (eventually_lt_atBot (-((|L| + 1 + |M| + 1) / |c|)))
  obtain ⟨t, ht, hdist, htLog⟩ := (h.and (hNear.and hLog)).exists
  rw [Real.dist_eq] at hdist
  have hcAbs := abs_pos.mpr hc
  have bound : |c * Real.log t| ≤ |L| + 1 + |M| := by
    calc
      _ = |(L + (f t / t^2 - L)) - (f t / t^2 - c * Real.log t)| := by congr 1; ring
      _ ≤ |L + (f t / t^2 - L)| + |f t / t^2 - c * Real.log t| := abs_sub _ _
      _ ≤ |L| + |f t / t^2 - L| + |f t / t^2 - c * Real.log t| := by
        gcongr
        exact abs_add_le _ _
      _ ≤ _ := by linarith [le_abs_self M]
  have hprod := (lt_div_iff₀ hcAbs).mp (show Real.log t < -(|L| + 1 + |M| + 1) / |c| by
    rwa [neg_div])
  rw [abs_mul] at bound
  nlinarith [mul_le_mul_of_nonneg_right (neg_le_abs (Real.log t)) hcAbs.le]

/-- A nonzero logarithmic term at quadratic scale precludes a twice
continuously differentiable extension across zero. -/
theorem no_contDiffAt_two_of_quadratic_log
    {f : ℝ → ℝ} {c M : ℝ} (hc : c ≠ 0)
    (h : ∀ᶠ t in 𝓝[≠] (0 : ℝ), |f t / t^2 - c * Real.log t| ≤ M) :
    ¬ ContDiffAt ℝ 2 f 0 := by
  intro hf
  have hid : Tendsto (fun t : ℝ => t) (𝓝[≠] (0 : ℝ)) (𝓝 0) :=
    tendsto_id.mono_left nhdsWithin_le_nhds
  have ht : ∀ᶠ t in 𝓝[≠] (0 : ℝ), t ≠ 0 := self_mem_nhdsWithin
  have hlog : Tendsto (fun t : ℝ => t * Real.log t) (𝓝[≠] (0 : ℝ)) (𝓝 0) := by
    simpa using (Real.continuous_mul_log.continuousAt (x := (0 : ℝ))).mono_left
      nhdsWithin_le_nhds
  have herr : Tendsto (fun t => (f t / t^2 - c * Real.log t) * t)
      (𝓝[≠] (0 : ℝ)) (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    apply squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) _
      (show Tendsto (fun t : ℝ => M * |t|) (𝓝[≠] (0 : ℝ)) (𝓝 0) by
        simpa using hid.abs.const_mul M)
    filter_upwards [h] with t ht
    rw [Real.norm_eq_abs, abs_mul]
    exact mul_le_mul_of_nonneg_right ht (abs_nonneg _)
  have hfirst : Tendsto (fun t => f t / t) (𝓝[≠] (0 : ℝ)) (𝓝 0) := by
    have hh := herr.add (hlog.const_mul c)
    simp only [mul_zero, add_zero] at hh
    refine hh.congr' ?_
    filter_upwards [ht] with t ht
    field_simp
    ring
  have hzero : f 0 = 0 := by
    have hh := hfirst.mul hid
    simp only [zero_mul] at hh
    apply tendsto_nhds_unique (hf.continuousAt.mono_left nhdsWithin_le_nhds) (hh.congr' ?_)
    filter_upwards [ht] with t ht
    exact div_mul_cancel₀ _ ht
  have hderiv : HasDerivAt f 0 0 := by
    apply hasDerivAt_iff_tendsto_slope_zero.mpr
    simpa [hzero, smul_eq_mul, div_eq_inv_mul] using hfirst
  obtain ⟨s, hs, hfs⟩ := hf.contDiffOn (m := 2) le_rfl (by simp)
  obtain ⟨r, hr, hrs⟩ := Metric.mem_nhds_iff.mp hs
  let B := Metric.ball (0 : ℝ) r
  have hB : B ∈ 𝓝 (0 : ℝ) := Metric.ball_mem_nhds 0 hr
  have hBall := hfs.mono hrs
  let L : ℝ := (2 : ℝ)⁻¹ * iteratedDerivWithin 2 f B 0
  have hpoly (t : ℝ) : taylorWithinEval f 2 B 0 t = t^2 * L := by
    rw [show (2 : ℕ) = 1 + 1 by rfl, taylorWithinEval_succ,
      show (1 : ℕ) = 0 + 1 by rfl, taylorWithinEval_succ,
      taylor_within_zero_eval, hzero]
    simp [L, iteratedDerivWithin_one, derivWithin_of_mem_nhds hB, hderiv.deriv,
      smul_eq_mul]
    ring
  have htaylor := Real.taylor_tendsto (convex_ball (0 : ℝ) r)
    (Metric.mem_ball_self hr) hBall
  rw [nhdsWithin_eq_nhds.mpr hB] at htaylor
  have htaylor' := htaylor.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
  apply no_finite_quadratic_coefficient_of_log hc h
  refine ⟨L, ?_⟩
  have hh := htaylor'.add_const L
  simp only [zero_add] at hh
  refine hh.congr' ?_
  filter_upwards [ht] with t ht
  rw [hpoly, sub_zero]
  field_simp
  ring

/-- The obstruction is independent of the chosen value at zero and of the
values outside the neighborhood in which the logarithmic asymptotic holds. -/
theorem no_local_C2_extension_of_quadratic_log
    {f : ℝ → ℝ} {c M : ℝ} (hc : c ≠ 0)
    (h : ∀ᶠ t in 𝓝[≠] (0 : ℝ), |f t / t^2 - c * Real.log t| ≤ M) :
    ¬ ∃ F : ℝ → ℝ, ContDiffAt ℝ 2 F 0 ∧ f =ᶠ[𝓝[≠] (0 : ℝ)] F := by
  rintro ⟨F, hF, heq⟩
  refine (no_contDiffAt_two_of_quadratic_log (f := F) (M := M) hc ?_) hF
  filter_upwards [h, heq] with t ht htEq
  simpa [← htEq] using ht

end InverseScattering
