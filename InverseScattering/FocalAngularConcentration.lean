module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Concentration of the exponential cosine weight on a full period -/

public noncomputable section

open Set Filter Topology MeasureTheory

set_option autoImplicit false

namespace InverseScattering

local notation "σ" => Measure.restrict (volume : Measure ℝ) (Icc (-Real.pi) Real.pi)
local notation "Mσ" => Measure.real σ univ

local instance : IsFiniteMeasure σ := isFiniteMeasure_restrict.mpr measure_Icc_lt_top.ne

/-- The real exponential weight integrated on one period. -/
@[expose] def focalCosMass (x : ℝ) : ℝ := ∫ θ, Real.exp (x * Real.cos θ) ∂σ

/-- The complex angular integral after removing the phase at the maximum of cosine. -/
@[expose] def focalCosRotated (x y : ℝ) : ℂ :=
  ∫ θ, (Real.exp (x * Real.cos θ) : ℂ) *
    Complex.exp (Complex.I * ((y * (Real.cos θ - 1) : ℝ) : ℂ)) ∂σ

private theorem integrable_period_of_continuous {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] {f : ℝ → E} (hf : Continuous f) : Integrable f σ :=
  hf.continuousOn.integrableOn_compact isCompact_Icc

private theorem continuous_focalCos_weight (x : ℝ) : Continuous (fun θ => Real.exp (x * Real.cos θ)) :=
  Real.continuous_exp.comp (continuous_const.mul Real.continuous_cos)

private theorem continuous_focalCos_phase (y : ℝ) :
    Continuous (fun θ => Complex.exp (Complex.I * ((y * (Real.cos θ - 1) : ℝ) : ℂ))) :=
  Complex.continuous_exp.comp (continuous_const.mul (Complex.continuous_ofReal.comp
    (continuous_const.mul (Real.continuous_cos.sub continuous_const))))

/-- A cap around the maximum gives an explicit positive exponential mass. -/
theorem focalCosMass_ge {x δ : ℝ} (hx : 0 ≤ x) (hδ : 0 < δ) :
    (2 * min Real.pi (δ / 2)) * Real.exp (x * (1 - δ / 2)) ≤ focalCosMass x := by
  let η := min Real.pi (δ / 2)
  have hη : 0 < η := lt_min Real.pi_pos (half_pos hδ)
  let : IsFiniteMeasure ((volume : Measure ℝ).restrict (Metric.ball (0 : ℝ) η)) :=
    isFiniteMeasure_restrict.mpr measure_ball_lt_top.ne
  have hSub : Metric.ball (0 : ℝ) η ⊆ Icc (-Real.pi) Real.pi := by
    intro θ hθ
    have hAbs : |θ| < η := by
      simpa only [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs] using hθ
    exact ⟨(abs_lt.mp (hAbs.trans_le (min_le_left _ _))).1.le,
      (abs_lt.mp (hAbs.trans_le (min_le_left _ _))).2.le⟩
  have hW : IntegrableOn (fun θ => Real.exp (x * Real.cos θ)) (Icc (-Real.pi) Real.pi) volume :=
    integrable_period_of_continuous (continuous_focalCos_weight x)
  have hOn (θ : ℝ) (hθ : θ ∈ Metric.ball (0 : ℝ) η) :
      Real.exp (x * (1 - δ / 2)) ≤ Real.exp (x * Real.cos θ) := by
    have hAbs : |θ| < η := by
      simpa only [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs] using hθ
    have hd : |Real.cos θ - 1| ≤ |θ| := by simpa using Real.abs_cos_sub_cos_le θ 0
    apply Real.exp_le_exp.mpr
    apply mul_le_mul_of_nonneg_left _ hx
    linarith [neg_abs_le (Real.cos θ - 1), hAbs.trans_le (min_le_right Real.pi (δ / 2))]
  calc
    _ = ∫ _ in Metric.ball (0 : ℝ) η, Real.exp (x * (1 - δ / 2)) ∂volume := by
      rw [setIntegral_const, Real.volume_real_ball hη.le, smul_eq_mul]
    _ ≤ ∫ θ in Metric.ball (0 : ℝ) η, Real.exp (x * Real.cos θ) ∂volume :=
      integral_mono_ae (integrable_const _) (hW.mono_set hSub)
        ((ae_restrict_mem Metric.isOpen_ball.measurableSet).mono hOn)
    _ ≤ focalCosMass x :=
      setIntegral_mono_set hW (Eventually.of_forall fun θ => (Real.exp_pos _).le)
        hSub.eventuallySubset

private theorem focalCos_error_le {x y B δ : ℝ} (hx : 0 ≤ x) (hB : 0 ≤ B)
    (hy : |y| ≤ B) (hδ : 0 < δ) :
    ‖focalCosRotated x y - (focalCosMass x : ℂ)‖ ≤
      (B * δ) * focalCosMass x + Mσ * (2 * Real.exp (x * (1 - δ))) := by
  let w (θ : ℝ) := Real.exp (x * Real.cos θ)
  let p (θ : ℝ) := Complex.exp (Complex.I * ((y * (Real.cos θ - 1) : ℝ) : ℂ))
  have hw := continuous_focalCos_weight x
  have hp := continuous_focalCos_phase y
  have hI₁ : Integrable (fun θ => (w θ : ℂ) * p θ) σ :=
    integrable_period_of_continuous ((Complex.continuous_ofReal.comp hw).mul hp)
  have hI₂ : Integrable (fun θ => (w θ : ℂ)) σ :=
    integrable_period_of_continuous (Complex.continuous_ofReal.comp hw)
  have hI₃ : Integrable (fun θ => (B * δ) * w θ + 2 * Real.exp (x * (1 - δ))) σ :=
    integrable_period_of_continuous ((continuous_const.mul hw).add continuous_const)
  unfold focalCosRotated focalCosMass
  change ‖(∫ θ, (w θ : ℂ) * p θ ∂σ) - Complex.ofReal (∫ θ, w θ ∂σ)‖ ≤ _
  rw [← integral_complex_ofReal, ← integral_sub hI₁ hI₂]
  refine (norm_integral_le_integral_norm _).trans ?_
  calc
    _ ≤ ∫ θ, (B * δ) * w θ + 2 * Real.exp (x * (1 - δ)) ∂σ := by
      apply integral_mono ((hI₁.sub hI₂).norm) hI₃
      intro θ
      change ‖(w θ : ℂ) * p θ - (w θ : ℂ)‖ ≤ _
      rw [show (w θ : ℂ) * p θ - (w θ : ℂ) = (w θ : ℂ) * (p θ - 1) by ring,
        norm_mul, Complex.norm_real,
        Real.norm_of_nonneg (Real.exp_pos _).le]
      by_cases hc : 1 - Real.cos θ ≤ δ
      · have hPhase : ‖p θ - 1‖ ≤ B * δ := by
          apply Real.norm_exp_I_mul_ofReal_sub_one_le.trans
          rw [Real.norm_eq_abs, abs_mul, abs_of_nonpos (sub_nonpos.mpr (Real.cos_le_one θ)),
            neg_sub]
          exact mul_le_mul hy hc (sub_nonneg.mpr (Real.cos_le_one θ)) hB
        linarith [mul_le_mul_of_nonneg_left hPhase (Real.exp_pos (x * Real.cos θ)).le,
          Real.exp_pos (x * (1 - δ))]
      · have hPhase : ‖p θ - 1‖ ≤ 2 := by
          have hpNorm : ‖p θ‖ = 1 := Complex.norm_exp_I_mul_ofReal _
          have hh := norm_sub_le (p θ) (1 : ℂ)
          rw [hpNorm, norm_one] at hh
          exact hh.trans_eq (by norm_num)
        have hExp : w θ ≤ Real.exp (x * (1 - δ)) :=
          Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (by linarith) hx)
        have hTail := mul_le_mul hExp hPhase (norm_nonneg _) (Real.exp_pos _).le
        linarith [mul_nonneg (mul_nonneg hB hδ.le) (Real.exp_pos (x * Real.cos θ)).le]
    _ = _ := by
      have hFirst : Integrable (fun θ => (B * δ) * w θ) σ :=
        integrable_period_of_continuous (continuous_const.mul hw)
      have hSecond : Integrable (fun _ : ℝ => 2 * Real.exp (x * (1 - δ))) σ :=
        integrable_const _
      rw [integral_add hFirst hSecond, integral_const_mul, integral_const, smul_eq_mul]

/-- The actual weighted complex average tends to one, uniformly while the
imaginary coefficient stays in any fixed bounded interval. -/
theorem tendsto_focalCosRotated_div_mass
    {J : Type*} {l : Filter J} {x y : J → ℝ} {B : ℝ}
    (hx : Tendsto x l atTop) (hB : 0 ≤ B) (hy : ∀ᶠ j in l, |y j| ≤ B) :
    Tendsto (fun j => focalCosRotated (x j) (y j) / (focalCosMass (x j) : ℂ)) l (𝓝 1) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  let δ := ε / (2 * (B + 1))
  have hδ : 0 < δ := by dsimp [δ]; positivity
  have hBδ : B * δ < ε / 2 := by
    dsimp [δ]
    have h : 0 < 2 * (B + 1) := by positivity
    rw [← mul_div_assoc, div_lt_iff₀ h]
    nlinarith
  let m := 2 * min Real.pi (δ / 2)
  have hm : 0 < m := mul_pos two_pos (lt_min Real.pi_pos (half_pos hδ))
  let C := Mσ * 2 / m
  have hC : 0 ≤ C := by dsimp [C]; exact div_nonneg (mul_nonneg ENNReal.toReal_nonneg zero_le_two) hm.le
  have hExp := Real.tendsto_exp_atBot.comp (hx.const_mul_atTop_of_neg (neg_lt_zero.mpr (half_pos hδ)))
  have hTail : Tendsto (fun j => C * Real.exp (-(δ / 2) * x j)) l (𝓝 0) := by
    simpa only [Function.comp_def, mul_zero] using hExp.const_mul C
  filter_upwards [hy, hx.eventually (eventually_ge_atTop (0 : ℝ)),
    hTail.eventually (eventually_lt_nhds (half_pos hε))] with j hj hjx hsmall
  have hMass := focalCosMass_ge hjx hδ
  have hW : 0 < focalCosMass (x j) := (mul_pos hm (Real.exp_pos _)).trans_le hMass
  rw [dist_eq_norm, div_sub_one (Complex.ofReal_ne_zero.mpr hW.ne'), norm_div,
    Complex.norm_real, Real.norm_of_nonneg hW.le]
  have hTailBound : Mσ * (2 * Real.exp (x j * (1 - δ))) ≤
      (C * Real.exp (-(δ / 2) * x j)) * focalCosMass (x j) := by
    calc
      _ = (C * Real.exp (-(δ / 2) * x j)) * (m * Real.exp (x j * (1 - δ / 2))) := by
        have hE : Real.exp (-(δ / 2) * x j) * Real.exp (x j * (1 - δ / 2)) =
            Real.exp (x j * (1 - δ)) := by
          rw [← Real.exp_add]
          congr 1
          ring
        rw [← hE]
        dsimp only [C]
        field_simp [hm.ne']
      _ ≤ _ := mul_le_mul_of_nonneg_left hMass (mul_nonneg hC (Real.exp_pos _).le)
  apply (div_lt_iff₀ hW).mpr
  have hError := focalCos_error_le hjx hB hj hδ
  exact hError.trans_lt (by
    have hn := mul_lt_mul_of_pos_right (add_lt_add hBδ hsmall) hW
    nlinarith only [hTailBound, hn])

/-- The removed endpoint phase has modulus one. -/
theorem focalCosIntegral_eq_phase_mul (x y : ℝ) :
    (∫ θ, Complex.exp (((x : ℂ) + (y : ℂ) * Complex.I) * (Real.cos θ : ℂ)) ∂σ) =
      Complex.exp (Complex.I * (y : ℂ)) * focalCosRotated x y := by
  unfold focalCosRotated
  rw [← integral_const_mul]
  apply integral_congr_ae
  refine Eventually.of_forall fun θ => ?_
  simp only [Complex.ofReal_exp, Complex.ofReal_mul, Complex.ofReal_sub, Complex.ofReal_one,
    ← Complex.exp_add]
  congr 1
  ring

/-- For a bounded imaginary part, the unrotated integral has a uniform
exponential lower bound on the tail. The filter may include both arguments. -/
theorem eventually_focalCosIntegral_norm_ge_exp_half
    {J : Type*} {l : Filter J} {x y : J → ℝ} {B : ℝ}
    (hx : Tendsto x l atTop) (hB : 0 ≤ B) (hy : ∀ᶠ j in l, |y j| ≤ B) :
    ∀ᶠ j in l, min Real.pi (1 / 2) * Real.exp (x j / 2) ≤
      ‖∫ θ, Complex.exp (((x j : ℂ) + (y j : ℂ) * Complex.I) * (Real.cos θ : ℂ)) ∂σ‖ := by
  have hT := tendsto_focalCosRotated_div_mass hx hB hy
  have hClose := Metric.tendsto_nhds.mp hT (1 / 2) (by norm_num)
  filter_upwards [hClose, hx.eventually (eventually_ge_atTop (0 : ℝ))] with j hj hxj
  have hm := focalCosMass_ge hxj zero_lt_one
  have hm' : 2 * min Real.pi (1 / 2) * Real.exp (x j / 2) ≤ focalCosMass (x j) := by
    rwa [show x j * (1 - 1 / 2) = x j / 2 by ring] at hm
  have hW : 0 < focalCosMass (x j) :=
    (mul_pos (mul_pos two_pos (lt_min Real.pi_pos (by norm_num))) (Real.exp_pos _)).trans_le hm'
  let q := focalCosRotated (x j) (y j) / (focalCosMass (x j) : ℂ)
  have hq : ‖q - 1‖ < 1 / 2 := by simpa only [q, dist_eq_norm] using hj
  have hNorm : 1 / 2 < ‖q‖ := by
    have hc := norm_sub_norm_le (1 : ℂ) q
    rw [norm_one, norm_sub_rev] at hc
    linarith
  dsimp only [q] at hNorm
  rw [norm_div, Complex.norm_real, Real.norm_of_nonneg hW.le] at hNorm
  have hNorm' := (lt_div_iff₀ hW).mp hNorm
  rw [focalCosIntegral_eq_phase_mul, norm_mul, Complex.norm_exp_I_mul_ofReal, one_mul]
  linarith

end InverseScattering
