module

public import Mathlib.Analysis.Fourier.RiemannLebesgueLemma
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Ring

/-! # Weighted trigonometric pairings for angular belt controls -/

public section

set_option autoImplicit false

namespace InverseScattering

open Filter MeasureTheory
open scoped Topology FourierTransform

private theorem belt_integrable_mul_cos {χ : ℝ → ℝ} (hχ : Integrable χ) (u : ℝ) :
    Integrable (fun x : ℝ => χ x * Real.cos (u * x)) := by
  apply hχ.mul_bdd (c := 1) (Continuous.aestronglyMeasurable (by fun_prop))
  exact Eventually.of_forall fun x => by
    rw [Real.norm_eq_abs]
    exact Real.abs_cos_le_one _

private theorem belt_integrable_mul_sin {χ : ℝ → ℝ} (hχ : Integrable χ) (u : ℝ) :
    Integrable (fun x : ℝ => χ x * Real.sin (u * x)) := by
  apply hχ.mul_bdd (c := 1) (Continuous.aestronglyMeasurable (by fun_prop))
  exact Eventually.of_forall fun x => by
    rw [Real.norm_eq_abs]
    exact Real.abs_sin_le_one _

/-- Riemann–Lebesgue for the sine and cosine moments, with either sign of
frequency allowed along the filter. -/
theorem oscillatory_belt_moments_tendsto_zero {ι : Type*} {l : Filter ι}
    {χ : ℝ → ℝ} (hχ : Integrable χ) {ω : ι → ℝ}
    (hω : Tendsto (fun n => |ω n|) l atTop) :
    Tendsto (fun n => ∫ x : ℝ, χ x * Real.cos (ω n * x)) l (𝓝 0) ∧
      Tendsto (fun n => ∫ x : ℝ, χ x * Real.sin (ω n * x)) l (𝓝 0) := by
  let ξ (n : ι) : ℝ := -ω n / (2 * Real.pi)
  let f (x : ℝ) : ℂ := χ x
  have hπ : 0 < 2 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  have hξ : Tendsto ξ l (cocompact ℝ) := by
    rw [← Metric.cobounded_eq_cocompact, ← tendsto_norm_atTop_iff_cobounded]
    simpa only [ξ, Real.norm_eq_abs, abs_div, abs_neg, abs_of_pos hπ] using
      (tendsto_div_const_atTop_of_pos hπ).mpr hω
  have hFourier : Tendsto (fun n => 𝓕 f (ξ n)) l (𝓝 0) :=
    (Real.zero_at_infty_fourier f).comp hξ
  have hphase (n : ι) (x : ℝ) : -2 * Real.pi * x * ξ n = ω n * x := by
    dsimp only [ξ]
    field_simp [Real.pi_ne_zero]
  have hrep (n : ι) : 𝓕 f (ξ n) =
      ∫ x : ℝ, Complex.exp (((ω n * x : ℝ) : ℂ) * Complex.I) * f x := by
    rw [Real.fourier_real_eq_integral_exp_smul]
    simp only [hphase, smul_eq_mul]
  have hInt (n : ι) :
      Integrable (fun x : ℝ => Complex.exp (((ω n * x : ℝ) : ℂ) * Complex.I) * f x) := by
    have hfo : Integrable f := hχ.ofReal
    apply hfo.bdd_mul (c := 1) (Continuous.aestronglyMeasurable (by fun_prop))
    exact Eventually.of_forall fun x => by
      simp only [Complex.norm_exp_mul_I, Complex.ofReal_im, neg_zero, Real.exp_zero, le_refl]
  constructor
  · have hRe := Complex.continuous_re.continuousAt.tendsto.comp hFourier
    have hEq (n : ι) : (𝓕 f (ξ n)).re = ∫ x : ℝ, χ x * Real.cos (ω n * x) := by
      rw [hrep n]
      have hproj : (∫ x : ℝ, Complex.exp (((ω n * x : ℝ) : ℂ) * Complex.I) * f x).re =
          ∫ x : ℝ, (Complex.exp (((ω n * x : ℝ) : ℂ) * Complex.I) * f x).re :=
        (integral_re (hInt n)).symm
      rw [hproj]
      apply integral_congr_ae
      exact Eventually.of_forall fun x => by
        change (Complex.exp (((ω n * x : ℝ) : ℂ) * Complex.I) * (χ x : ℂ)).re = _
        simp only [Complex.mul_re, Complex.exp_ofReal_mul_I_re, Complex.ofReal_re,
          Complex.ofReal_im, mul_zero, sub_zero]
        exact mul_comm _ _
    change Tendsto (fun n => (𝓕 f (ξ n)).re) l (𝓝 0) at hRe
    simpa only [hEq] using hRe
  · have hIm := Complex.continuous_im.continuousAt.tendsto.comp hFourier
    have hEq (n : ι) : (𝓕 f (ξ n)).im = ∫ x : ℝ, χ x * Real.sin (ω n * x) := by
      rw [hrep n]
      have hproj : (∫ x : ℝ, Complex.exp (((ω n * x : ℝ) : ℂ) * Complex.I) * f x).im =
          ∫ x : ℝ, (Complex.exp (((ω n * x : ℝ) : ℂ) * Complex.I) * f x).im :=
        (integral_im (hInt n)).symm
      rw [hproj]
      apply integral_congr_ae
      exact Eventually.of_forall fun x => by
        change (Complex.exp (((ω n * x : ℝ) : ℂ) * Complex.I) * (χ x : ℂ)).im = _
        simp only [Complex.mul_im, Complex.exp_ofReal_mul_I_im, Complex.ofReal_re,
          Complex.ofReal_im, mul_zero, zero_add]
        exact mul_comm _ _
    change Tendsto (fun n => (𝓕 f (ξ n)).im) l (𝓝 0) at hIm
    simpa only [hEq] using hIm

private theorem belt_sin_sin_formula {χ : ℝ → ℝ} (hχ : Integrable χ) (a b : ℝ) :
    (∫ x : ℝ, χ x * Real.sin (a * x) * Real.sin (b * x)) =
      ((∫ x : ℝ, χ x * Real.cos ((a - b) * x)) -
        (∫ x : ℝ, χ x * Real.cos ((a + b) * x))) / 2 := by
  calc
    _ = ∫ x : ℝ, (χ x * Real.cos ((a - b) * x) - χ x * Real.cos ((a + b) * x)) / 2 := by
      apply integral_congr_ae
      exact Eventually.of_forall fun x => by
        dsimp only
        rw [sub_mul, add_mul, Real.cos_sub, Real.cos_add]
        ring
    _ = _ := by
      rw [integral_div, integral_sub (belt_integrable_mul_cos hχ (a - b))
        (belt_integrable_mul_cos hχ (a + b))]

private theorem belt_cos_cos_formula {χ : ℝ → ℝ} (hχ : Integrable χ) (a b : ℝ) :
    (∫ x : ℝ, χ x * Real.cos (a * x) * Real.cos (b * x)) =
      ((∫ x : ℝ, χ x * Real.cos ((a - b) * x)) +
        (∫ x : ℝ, χ x * Real.cos ((a + b) * x))) / 2 := by
  calc
    _ = ∫ x : ℝ, (χ x * Real.cos ((a - b) * x) + χ x * Real.cos ((a + b) * x)) / 2 := by
      apply integral_congr_ae
      exact Eventually.of_forall fun x => by
        dsimp only
        rw [sub_mul, add_mul, Real.cos_sub, Real.cos_add]
        ring
    _ = _ := by
      rw [integral_div, integral_add (belt_integrable_mul_cos hχ (a - b))
        (belt_integrable_mul_cos hχ (a + b))]

private theorem belt_sin_cos_formula {χ : ℝ → ℝ} (hχ : Integrable χ) (a b : ℝ) :
    (∫ x : ℝ, χ x * Real.sin (a * x) * Real.cos (b * x)) =
      ((∫ x : ℝ, χ x * Real.sin ((a - b) * x)) +
        (∫ x : ℝ, χ x * Real.sin ((a + b) * x))) / 2 := by
  calc
    _ = ∫ x : ℝ, (χ x * Real.sin ((a - b) * x) + χ x * Real.sin ((a + b) * x)) / 2 := by
      apply integral_congr_ae
      exact Eventually.of_forall fun x => by
        dsimp only
        rw [sub_mul, add_mul, Real.sin_sub, Real.sin_add]
        ring
    _ = _ := by
      rw [integral_div, integral_add (belt_integrable_mul_sin hχ (a - b))
        (belt_integrable_mul_sin hχ (a + b))]

/-- The sine, cosine and mixed off-diagonal belt pairings all tend to zero
when both frequency combinations leave every bounded set. -/
theorem oscillatory_belt_off_diagonal_tendsto_zero {ι : Type*} {l : Filter ι}
    {χ : ℝ → ℝ} (hχ : Integrable χ) {a b : ι → ℝ}
    (hsub : Tendsto (fun n => |a n - b n|) l atTop)
    (hadd : Tendsto (fun n => |a n + b n|) l atTop) :
    Tendsto (fun n => ∫ x : ℝ, χ x * Real.sin (a n * x) * Real.sin (b n * x)) l (𝓝 0) ∧
    Tendsto (fun n => ∫ x : ℝ, χ x * Real.cos (a n * x) * Real.cos (b n * x)) l (𝓝 0) ∧
    Tendsto (fun n => ∫ x : ℝ, χ x * Real.sin (a n * x) * Real.cos (b n * x)) l (𝓝 0) := by
  obtain ⟨hcs, hss⟩ := oscillatory_belt_moments_tendsto_zero hχ hsub
  obtain ⟨hca, hsa⟩ := oscillatory_belt_moments_tendsto_zero hχ hadd
  refine ⟨?_, ?_, ?_⟩
  · simpa only [belt_sin_sin_formula hχ, sub_self, zero_div] using (hcs.sub hca).div_const 2
  · simpa only [belt_cos_cos_formula hχ, add_zero, zero_div] using (hcs.add hca).div_const 2
  · simpa only [belt_sin_cos_formula hχ, add_zero, zero_div] using (hss.add hsa).div_const 2

/-- Each same-frequency sine or cosine square has the limiting weight
of one half. The mixed pairing is zero in the limit even for that same
frequency, since its zero-frequency sine term vanishes exactly. -/
theorem oscillatory_belt_diagonal_tendsto {ι : Type*} {l : Filter ι}
    {χ : ℝ → ℝ} (hχ : Integrable χ) {a : ι → ℝ}
    (ha : Tendsto (fun n => |a n|) l atTop) :
    Tendsto (fun n => ∫ x : ℝ, χ x * Real.sin (a n * x) * Real.sin (a n * x)) l
        (𝓝 ((∫ x : ℝ, χ x) / 2)) ∧
    Tendsto (fun n => ∫ x : ℝ, χ x * Real.cos (a n * x) * Real.cos (a n * x)) l
        (𝓝 ((∫ x : ℝ, χ x) / 2)) ∧
    Tendsto (fun n => ∫ x : ℝ, χ x * Real.sin (a n * x) * Real.cos (a n * x)) l (𝓝 0) := by
  have htwo : Tendsto (fun n => |a n + a n|) l atTop := by
    simpa only [← two_mul, abs_mul, abs_of_nonneg (show (0 : ℝ) ≤ 2 by norm_num)] using
      (tendsto_const_mul_atTop_of_pos (show (0 : ℝ) < 2 by norm_num)).mpr ha
  obtain ⟨hc, hs⟩ := oscillatory_belt_moments_tendsto_zero hχ htwo
  have hconst : Tendsto (fun _ : ι => ∫ x : ℝ, χ x) l (𝓝 (∫ x : ℝ, χ x)) :=
    tendsto_const_nhds
  refine ⟨?_, ?_, ?_⟩
  · simpa only [belt_sin_sin_formula hχ, sub_self, zero_mul, Real.cos_zero, mul_one, sub_zero]
      using (hconst.sub hc).div_const 2
  · simpa only [belt_cos_cos_formula hχ, sub_self, zero_mul, Real.cos_zero, mul_one, add_zero]
      using (hconst.add hc).div_const 2
  · simpa only [belt_sin_cos_formula hχ, sub_self, zero_mul, Real.sin_zero, mul_zero,
      integral_zero, zero_add, zero_div] using hs.div_const 2

end InverseScattering
