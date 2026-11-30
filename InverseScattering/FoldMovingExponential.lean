module

public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Exact moving-exponential cancellation for a returning wall -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- The decaying reflected exponent for a wall with speed `a`. -/
@[expose] def foldMovingDecay (k a : ℝ) : ℝ := k * (1 + a ^ 2) / (1 - a ^ 2)

private theorem foldMovingDecay_den_pos {a : ℝ} (ha : |a| < 1) :
    0 < 1 - a ^ 2 := by
  rw [← sq_abs a]
  have h := (sq_lt_sq₀ (abs_nonneg a) zero_le_one).2 ha
  linarith

theorem foldMovingDecay_pos {k a : ℝ} (hk : 0 < k) (ha : |a| < 1) :
    0 < foldMovingDecay k a := by
  unfold foldMovingDecay
  exact div_pos (by positivity) (foldMovingDecay_den_pos ha)

theorem le_foldMovingDecay {k a : ℝ} (hk : 0 ≤ k) (ha : |a| < 1) :
    k ≤ foldMovingDecay k a := by
  unfold foldMovingDecay
  apply (le_div_iff₀ (foldMovingDecay_den_pos ha)).2
  nlinarith only [mul_nonneg hk (sq_nonneg a)]

/-- The exponent satisfies the moving-wall dispersion identity exactly. -/
theorem foldMovingDecay_dispersion {k a : ℝ} (ha : |a| < 1) :
    ((k + foldMovingDecay k a) * a) ^ 2 - (foldMovingDecay k a) ^ 2 + k ^ 2 = 0 := by
  have hd := (foldMovingDecay_den_pos ha).ne'
  have h :
      (1 - a ^ 2) * foldMovingDecay k a = k * (1 + a ^ 2) := by
    unfold foldMovingDecay
    field_simp [hd]
  have hf :
      ((k + foldMovingDecay k a) * a) ^ 2 - (foldMovingDecay k a) ^ 2 + k ^ 2 =
        (k + foldMovingDecay k a) *
          (k * (1 + a ^ 2) - (1 - a ^ 2) * foldMovingDecay k a) := by ring
  rw [hf, h, sub_self, mul_zero]

/-- Differentiating the reflected exponent with respect to wall speed. -/
theorem hasDerivAt_foldMovingDecay {k a : ℝ} (ha : |a| < 1) :
    HasDerivAt (foldMovingDecay k) (4 * k * a / (1 - a ^ 2) ^ 2) a := by
  have hs : HasDerivAt (fun u : ℝ => u ^ 2) (2 * a) a := by
    have he : ((fun u : ℝ => u) ^ 2) = (fun u : ℝ => u ^ 2) := by
      funext u
      simp
    have h := (hasDerivAt_id' a).pow 2
    rw [he] at h
    simpa using h
  have hp := (hs.const_add 1).const_mul k
  have hm := ((hasDerivAt_const a (1 : ℝ)).sub hs)
  have hd := (foldMovingDecay_den_pos ha).ne'
  have h := hp.fun_div hm hd
  unfold foldMovingDecay
  apply h.congr_deriv
  simp only [Pi.sub_apply]
  field_simp [hd]
  ring

/-- The fixed-offset exponential, with its moving boundary amplitude
written as a slowly varying factor times the incident exponential. -/
@[expose] def foldMovingExponential (k : ℝ) (l κ B : ℝ → ℝ) (T s : ℝ) : ℝ :=
  B T * Real.exp (k * l T - κ T * s)

/-- The actual `T` derivative at fixed `s`. -/
theorem hasDerivAt_foldMovingExponential_time
    {k T s a κT BT : ℝ} {l κ B : ℝ → ℝ}
    (hl : HasDerivAt l a T) (hκ : HasDerivAt κ κT T) (hB : HasDerivAt B BT T) :
    HasDerivAt (fun t => foldMovingExponential k l κ B t s)
      ((BT + (k * a - κT * s) * B T) * Real.exp (k * l T - κ T * s)) T := by
  have he := ((hl.const_mul k).sub (hκ.mul_const s)).exp
  simp only [Pi.sub_apply] at he
  have h := hB.mul he
  have hfun :
      B * (fun t => Real.exp (k * l t - κ t * s)) =
        (fun t => foldMovingExponential k l κ B t s) := by
    funext t
    rfl
  rw [hfun] at h
  apply h.congr_deriv
  ring

/-- The actual `s` derivative at fixed `T`. -/
theorem hasDerivAt_foldMovingExponential_space (k T s : ℝ) (l κ B : ℝ → ℝ) :
    HasDerivAt (foldMovingExponential k l κ B T)
      (-κ T * foldMovingExponential k l κ B T s) s := by
  have he := ((hasDerivAt_const s (k * l T)).sub
    ((hasDerivAt_id' s).const_mul (κ T))).exp
  simp only [Pi.sub_apply] at he
  have h := he.const_mul (B T)
  unfold foldMovingExponential
  apply h.congr_deriv
  ring

/-- Divide the fixed-offset wave residual by its exponential. The terms
on the left are the product-rule jets of `∂TT−2a∂Ts−(1−a²)∂ss−aT∂s+v`.
The right uses the shifted logarithmic rate `η + a*κ`. -/
theorem foldMovingExponential_residual_jet
    (k a aT κ κT κTT T s B BT BTT : ℝ) :
    let η := k * a - κT * s
    let v := k ^ 2 + 1 / (4 * T ^ 2)
    BTT + 2 * η * BT + (η ^ 2 + k * aT - κTT * s) * B -
        2 * a * (-κ * BT + (-κ * η - κT) * B) -
        (1 - a ^ 2) * κ ^ 2 * B - aT * (-κ * B) + v * B =
      BTT + 2 * ((k + κ) * a - κT * s) * BT +
        (((k + κ) * a - κT * s) ^ 2 - κ ^ 2 + v +
          (k + κ) * aT + 2 * a * κT - κTT * s) * B := by
  dsimp
  ring

/-- Inserting the moving decay removes the zeroth-order dispersion term,
leaving only the amplitude derivatives, decay derivatives and curvature. -/
theorem foldMovingExponential_residual_after_dispersion
    {k a : ℝ} (ha : |a| < 1) (aT κT κTT T s B BT BTT : ℝ) :
    let κ := foldMovingDecay k a
    BTT + 2 * ((k + κ) * a - κT * s) * BT +
        (((k + κ) * a - κT * s) ^ 2 - κ ^ 2 + (k ^ 2 + 1 / (4 * T ^ 2)) +
          (k + κ) * aT + 2 * a * κT - κTT * s) * B =
      BTT + 2 * ((k + κ) * a - κT * s) * BT +
        (-2 * (k + κ) * a * κT * s + (κT * s) ^ 2 + 1 / (4 * T ^ 2) +
          (k + κ) * aT + 2 * a * κT - κTT * s) * B := by
  let κ := foldMovingDecay k a
  have hd : ((k + κ) * a) ^ 2 - κ ^ 2 + k ^ 2 = 0 :=
    foldMovingDecay_dispersion ha
  dsimp only
  change BTT + 2 * ((k + κ) * a - κT * s) * BT +
      (((k + κ) * a - κT * s) ^ 2 - κ ^ 2 + (k ^ 2 + 1 / (4 * T ^ 2)) +
        (k + κ) * aT + 2 * a * κT - κTT * s) * B = _
  have hr :
      ((k + κ) * a - κT * s) ^ 2 - κ ^ 2 + (k ^ 2 + 1 / (4 * T ^ 2)) =
        (((k + κ) * a) ^ 2 - κ ^ 2 + k ^ 2) -
          2 * (k + κ) * a * κT * s + (κT * s) ^ 2 + 1 / (4 * T ^ 2) := by ring
  rw [hr, hd, zero_sub]
  ring

/-- The normalized growing incident exponential minus the decaying
lift has a linear positive gap from its zero on the wall. -/
theorem foldMovingExponential_normalized_gain {k κ s : ℝ}
    (hκ : 0 ≤ κ) (hs : 0 ≤ s) :
    k * s ≤ Real.exp (k * s) - Real.exp (-κ * s) := by
  have hD : Real.exp (-κ * s) ≤ 1 := by
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (by nlinarith only [mul_nonneg hκ hs])
  linarith only [Real.add_one_le_exp (k * s), hD]

end InverseScattering
