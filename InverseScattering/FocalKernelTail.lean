module

public import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Uniform normalized outgoing-kernel decay on a focal tail -/

public section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- The two distances on the characteristic coordinates give quadratic size
bounds that are independent of the choice of root. -/
theorem focalRoot_norm_sq_bounds {T M c : ℝ} {s a r : ℂ}
    (hT : 0 ≤ T) (hc : 0 ≤ c)
    (hs : ‖s‖ ≤ M) (ha : ‖a‖ ≤ M) (hsep : c ≤ ‖s - a‖)
    (hroot : r ^ 2 = (-(T : ℂ) * Complex.I - a) * (s - a)) :
    c * (T - M) ≤ ‖r‖ ^ 2 ∧ ‖r‖ ^ 2 ≤ (T + M) * (2 * M) := by
  have hPlus : ‖-(T : ℂ) * Complex.I‖ = T := by
    simp [Complex.norm_real, abs_of_nonneg hT]
  have hSize : ‖r‖ ^ 2 = ‖-(T : ℂ) * Complex.I - a‖ * ‖s - a‖ := by
    rw [← norm_pow, hroot, norm_mul]
  have hlo : T - M ≤ ‖-(T : ℂ) * Complex.I - a‖ := by
    calc
      _ ≤ T - ‖a‖ := sub_le_sub_left ha _
      _ ≤ _ := by simpa only [hPlus] using norm_sub_norm_le (-(T : ℂ) * Complex.I) a
  have hhi : ‖-(T : ℂ) * Complex.I - a‖ ≤ T + M := by
    calc
      _ ≤ ‖-(T : ℂ) * Complex.I‖ + ‖a‖ := norm_sub_le _ _
      _ ≤ _ := by rw [hPlus]; exact add_le_add le_rfl ha
  have hMinus : ‖s - a‖ ≤ 2 * M := by
    calc
      _ ≤ ‖s‖ + ‖a‖ := norm_sub_le _ _
      _ ≤ M + M := add_le_add hs ha
      _ = _ := (two_mul M).symm
  have hM := (norm_nonneg s).trans hs
  rw [hSize]
  constructor
  · rw [mul_comm c]
    exact mul_le_mul hlo hsep hc (norm_nonneg _)
  · exact mul_le_mul hhi hMinus (norm_nonneg _) (add_nonneg hT hM)

/-- The square root is sublinear in the height parameter. This uses the
uniform upper size bounds alone. -/
theorem tendsto_focalRoot_div_height
    {J : Type*} {l : Filter J} {T : J → ℝ} {s a r : J → ℂ} {M : ℝ}
    (hT : Tendsto T l atTop)
    (hBound : ∀ᶠ j in l, ‖s j‖ ≤ M ∧ ‖a j‖ ≤ M)
    (hroot : ∀ᶠ j in l, r j ^ 2 = (-(T j : ℂ) * Complex.I - a j) * (s j - a j)) :
    Tendsto (fun j => r j / (T j : ℂ)) l (𝓝 0) := by
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [hBound, hroot, hT.eventually (eventually_ge_atTop M),
    hT.eventually (eventually_gt_atTop (0 : ℝ)),
    hT.eventually (eventually_gt_atTop (4 * M / ε ^ 2))] with j hj hjr hjM hjT hjε
  have hM := (norm_nonneg (s j)).trans hj.1
  have hSq := (focalRoot_norm_sq_bounds hjT.le (c := 0) le_rfl hj.1 hj.2 (norm_nonneg _) hjr).2
  have hLin : (T j + M) * (2 * M) ≤ 4 * M * T j := by
    calc
      _ ≤ (2 * T j) * (2 * M) := mul_le_mul_of_nonneg_right (by linarith) (by positivity)
      _ = _ := by ring
  have hStrict : 4 * M * T j < (ε * T j) ^ 2 := by
    nlinarith only [mul_lt_mul_of_pos_right ((div_lt_iff₀ (sq_pos_of_pos hε)).mp hjε) hjT]
  rw [dist_zero_right, Real.norm_of_nonneg (norm_nonneg _), norm_div,
    Complex.norm_real, Real.norm_of_nonneg hjT.le]
  exact (div_lt_iff₀ hjT).mpr ((sq_lt_sq₀ (norm_nonneg _) (by positivity)).mp
    ((hSq.trans hLin).trans_lt hStrict))

/-- An explicit branch-independent bound for the outgoing kernel on the
complex focal path. Its constants are uniform over all source points
satisfying the common size and separation bounds. -/
theorem normalized_focalKernel_norm_le
    {T M c k : ℝ} {s a r : ℂ} (hk : 0 < k) (hc : 0 < c)
    (hT : 1 ≤ T) (hLarge : 64 * M ≤ T) (hSepT : 2 / c ≤ T)
    (hs : ‖s‖ ≤ M) (ha : ‖a‖ ≤ M) (hsep : c ≤ ‖s - a‖)
    (hroot : r ^ 2 = (-(T : ℂ) * Complex.I - a) * (s - a)) :
    Real.exp (k * ((-(T : ℂ) * Complex.I + s) / 2).im) *
      ‖Complex.exp (((k : ℂ) * r) * Complex.I) / r‖ ≤
      Real.exp (-(k / 8) * T) := by
  have hM := (norm_nonneg s).trans hs
  have hTpos : 0 < T := zero_lt_one.trans_le hT
  obtain ⟨hlo, hhi⟩ := focalRoot_norm_sq_bounds hTpos.le hc.le hs ha hsep hroot
  have hDen : 1 ≤ ‖r‖ := by
    apply (sq_le_sq₀ zero_le_one (norm_nonneg r)).mp
    have ht : 2 ≤ T * c := (div_le_iff₀ hc).mp hSepT
    have hm : c * (T / 2) ≤ c * (T - M) :=
      mul_le_mul_of_nonneg_left (by linarith) hc.le
    have h1 : (1 : ℝ) ^ 2 ≤ c * (T / 2) := by nlinarith only [ht]
    exact h1.trans (hm.trans hlo)
  have hRoot : ‖r‖ ≤ T / 4 := by
    apply (sq_le_sq₀ (norm_nonneg r) (by positivity)).mp
    have h₁ : (T + M) * (2 * M) ≤ (2 * T) * (2 * M) :=
      mul_le_mul_of_nonneg_right (by linarith) (by positivity)
    have h₂ : (2 * T) * (2 * M) ≤ (2 * T) * (T / 32) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    nlinarith
  have hIm : ((-(T : ℂ) * Complex.I + s) / 2).im = (-T + s.im) / 2 := by
    simp [Complex.div_ofNat_im, Complex.add_im, Complex.mul_im]
  have hsIm : s.im ≤ M := ((le_abs_self _).trans (Complex.abs_im_le_norm s)).trans hs
  have hrIm : -(T / 4) ≤ r.im := by
    linarith [neg_abs_le r.im, (Complex.abs_im_le_norm r).trans hRoot]
  have hGap : ((-(T : ℂ) * Complex.I + s) / 2).im - r.im ≤ -T / 8 := by
    rw [hIm]
    linarith
  rw [norm_div, Complex.norm_exp_mul_I, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im, zero_mul, add_zero, ← mul_div_assoc, ← Real.exp_add]
  calc
    _ ≤ Real.exp (k * ((-(T : ℂ) * Complex.I + s) / 2).im + -(k * r.im)) :=
      div_le_self (Real.exp_pos _).le hDen
    _ ≤ _ := by
      apply Real.exp_le_exp.mpr
      nlinarith [mul_le_mul_of_nonneg_left hGap hk.le]

/-- An arbitrary filter can carry both the path parameter and source positions
on a whole contour. Common eventual bounds therefore give a uniform kernel
limit along that filter, with either choice of square root. -/
theorem tendsto_normalized_focalKernel_norm
    {J : Type*} {l : Filter J} {T : J → ℝ} {s a r : J → ℂ} {M c k : ℝ}
    (hT : Tendsto T l atTop) (hk : 0 < k) (hc : 0 < c)
    (hBound : ∀ᶠ j in l, ‖s j‖ ≤ M ∧ ‖a j‖ ≤ M ∧ c ≤ ‖s j - a j‖)
    (hroot : ∀ᶠ j in l, r j ^ 2 = (-(T j : ℂ) * Complex.I - a j) * (s j - a j)) :
    Tendsto (fun j => Real.exp (k * ((-(T j : ℂ) * Complex.I + s j) / 2).im) *
      ‖Complex.exp (((k : ℂ) * r j) * Complex.I) / r j‖) l (𝓝 0) := by
  have hExp := Real.tendsto_exp_atBot.comp (hT.const_mul_atTop_of_neg
    (neg_lt_zero.mpr (div_pos hk (by norm_num : (0 : ℝ) < 8))))
  refine squeeze_zero' (Eventually.of_forall fun j => by positivity) ?_ hExp
  filter_upwards [hBound, hroot, hT.eventually (eventually_ge_atTop (1 : ℝ)),
    hT.eventually (eventually_ge_atTop (64 * M)),
    hT.eventually (eventually_ge_atTop (2 / c))] with j hj hrj h1 h64 h2
  exact normalized_focalKernel_norm_le hk hc h1 h64 h2 hj.1 hj.2.1 hj.2.2 hrj

end InverseScattering
