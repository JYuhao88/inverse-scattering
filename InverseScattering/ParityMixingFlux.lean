module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.SpecialFunctions.SmoothTransition
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Quantitative cumulative sign for a parity-mixing transport identity -/

public noncomputable section

open Filter MeasureTheory Set Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- A smooth antitone cutoff approximating the closed half-line at r. -/
@[expose] def parityMixingCutoff (r : ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  Real.smoothTransition (1 + (n : ℝ) * (r - t))

theorem parityMixingCutoff_antitone (r : ℝ) (n : ℕ) : Antitone (parityMixingCutoff r n) := by
  intro x y hxy
  exact Real.smoothTransition.monotone (add_le_add le_rfl
    (mul_le_mul_of_nonneg_left (sub_le_sub_left hxy r) (Nat.cast_nonneg n)))

theorem parityMixingCutoff_nonneg (r : ℝ) (n : ℕ) (t : ℝ) :
    0 ≤ parityMixingCutoff r n t := Real.smoothTransition.nonneg _

theorem parityMixingCutoff_le_one (r : ℝ) (n : ℕ) (t : ℝ) :
    parityMixingCutoff r n t ≤ 1 := Real.smoothTransition.le_one _

theorem continuous_parityMixingCutoff (r : ℝ) (n : ℕ) :
    Continuous (parityMixingCutoff r n) := by
  unfold parityMixingCutoff
  fun_prop

private theorem parityMixingCutoff_eventually_closedHalfLine (r t : ℝ) :
    (fun n => parityMixingCutoff r n t) =ᶠ[atTop] fun _ => if t ≤ r then 1 else 0 := by
  by_cases ht : t ≤ r
  · filter_upwards with n
    rw [ite_eq_left ht]
    exact Real.smoothTransition.one_of_one_le
      (le_add_of_nonneg_right (mul_nonneg (Nat.cast_nonneg n) (sub_nonneg.mpr ht)))
  · have hd : 0 < t - r := sub_pos.mpr (lt_of_not_ge ht)
    have hN : ∀ᶠ n : ℕ in atTop, 1 / (t - r) ≤ (n : ℝ) :=
      tendsto_atTop.mp tendsto_natCast_atTop_atTop _
    filter_upwards [hN] with n hn
    rw [ite_eq_right ht]
    apply Real.smoothTransition.zero_of_nonpos
    have hs := (div_le_iff₀ hd).mp hn
    nlinarith only [hs]

/-- The transport balance for smooth tests already forces a quantitative
sign on the actual closed-sublevel integral of the signed drift. -/
theorem parityMixing_lower_cumulative_of_smooth_transport
    {X : Type*} [MeasurableSpace X] (μ : Measure X)
    {s w drift : X → ℝ} (hs : Measurable s) (hDrift : Integrable drift μ)
    (hWeight : ∀ᵐ x ∂μ, 0 ≤ w x)
    (r M : ℝ) (wall : ℕ → ℝ) (hWall : ∀ n, |wall n| ≤ M)
    (hBalance : ∀ n,
      (∫ x, deriv (parityMixingCutoff r n) (s x) * w x ∂μ) +
        (∫ x, parityMixingCutoff r n (s x) * drift x ∂μ) = wall n) :
    -M ≤ ∫ x, (if s x ≤ r then drift x else 0) ∂μ := by
  have hLim : Tendsto (fun n => ∫ x, parityMixingCutoff r n (s x) * drift x ∂μ)
      atTop (𝓝 (∫ x, (if s x ≤ r then drift x else 0) ∂μ)) := by
    apply tendsto_integral_of_dominated_convergence (fun x => ‖drift x‖)
    · intro n
      exact ((continuous_parityMixingCutoff r n).measurable.comp hs).aestronglyMeasurable.mul
        hDrift.aestronglyMeasurable
    · exact hDrift.norm
    · intro n
      filter_upwards with x
      rw [norm_mul, Real.norm_of_nonneg (parityMixingCutoff_nonneg r n (s x))]
      exact mul_le_of_le_one_left (norm_nonneg _) (parityMixingCutoff_le_one r n (s x))
    · filter_upwards with x
      apply tendsto_const_nhds.congr'
      filter_upwards [parityMixingCutoff_eventually_closedHalfLine r (s x)] with n hn
      change parityMixingCutoff r n (s x) = (if s x ≤ r then 1 else 0) at hn
      by_cases h : s x ≤ r <;> simp [h, hn]
  apply ge_of_tendsto' hLim
  intro n
  have hNeg : (∫ x, deriv (parityMixingCutoff r n) (s x) * w x ∂μ) ≤ 0 := by
    apply integral_nonpos_of_ae
    filter_upwards [hWeight] with x hx
    exact mul_nonpos_of_nonpos_of_nonneg ((parityMixingCutoff_antitone r n).deriv_nonpos) hx
  linarith only [hNeg, hBalance n, (abs_le.mp (hWall n)).1]

/-- The exact pointwise two-block coefficient in the outer Green term.
There is no division by the field amplitude in this form. -/
theorem parityMixing_boundaryCoefficient_sq
    {s a b : ℝ} (hMass : a ^ 2 = s * (a ^ 2 + b ^ 2)) :
    ((1 - s) * a) ^ 2 + (s * b) ^ 2 = (a ^ 2 + b ^ 2) * (s * (1 - s)) := by
  have hOther : b ^ 2 = (1 - s) * (a ^ 2 + b ^ 2) := by linarith only [hMass]
  calc
    _ = (1 - s) ^ 2 * a ^ 2 + s ^ 2 * b ^ 2 := by ring
    _ = (1 - s) ^ 2 * (s * (a ^ 2 + b ^ 2)) +
        s ^ 2 * ((1 - s) * (a ^ 2 + b ^ 2)) := by
      congr 1
      · exact congrArg ((1 - s) ^ 2 * ·) hMass
      · exact congrArg (s ^ 2 * ·) hOther
    _ = _ := by ring

/-- Pointwise boundary flux is bounded by the geometric mean of the total
two-block trace energy and the corresponding normal-derivative energy. -/
theorem parityMixing_boundaryFlux_abs_le
    {H G : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup G] [InnerProductSpace ℝ G]
    (a c : H) (b d : G) {s : ℝ} (hs₀ : 0 ≤ s) (hs₁ : s ≤ 1)
    (hMass : ‖a‖ ^ 2 = s * (‖a‖ ^ 2 + ‖b‖ ^ 2)) :
    |2 * ((1 - s) * ⟪a, c⟫_ℝ - s * ⟪b, d⟫_ℝ)| ≤
      Real.sqrt (‖a‖ ^ 2 + ‖b‖ ^ 2) * Real.sqrt (‖c‖ ^ 2 + ‖d‖ ^ 2) := by
  let x := (1 - s) * ‖a‖
  let y := s * ‖b‖
  have hR : 0 ≤ ‖a‖ ^ 2 + ‖b‖ ^ 2 := by positivity
  have hS : 0 ≤ ‖c‖ ^ 2 + ‖d‖ ^ 2 := by positivity
  have hx : 0 ≤ x := mul_nonneg (sub_nonneg.mpr hs₁) (norm_nonneg _)
  have hy : 0 ≤ y := mul_nonneg hs₀ (norm_nonneg _)
  have hc : |(1 - s) * ⟪a, c⟫_ℝ| ≤ x * ‖c‖ := by
    rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr hs₁)]
    simpa only [x, mul_assoc] using
      (mul_le_mul_of_nonneg_left (abs_real_inner_le_norm a c) (sub_nonneg.mpr hs₁))
  have hd : |s * ⟪b, d⟫_ℝ| ≤ y * ‖d‖ := by
    rw [abs_mul, abs_of_nonneg hs₀]
    simpa only [y, mul_assoc] using
      (mul_le_mul_of_nonneg_left (abs_real_inner_le_norm b d) hs₀)
  have hPoint : |2 * ((1 - s) * ⟪a, c⟫_ℝ - s * ⟪b, d⟫_ℝ)| ≤
      2 * (x * ‖c‖ + y * ‖d‖) := by
    rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
    exact mul_le_mul_of_nonneg_left ((abs_sub _ _).trans (add_le_add hc hd)) (by norm_num)
  apply hPoint.trans
  apply (sq_le_sq₀ (by positivity) (by positivity)).mp
  rw [mul_pow, mul_pow, Real.sq_sqrt hR, Real.sq_sqrt hS]
  have hxy : x ^ 2 + y ^ 2 ≤ (‖a‖ ^ 2 + ‖b‖ ^ 2) / 4 := by
    calc
      _ = (‖a‖ ^ 2 + ‖b‖ ^ 2) * (s * (1 - s)) := parityMixing_boundaryCoefficient_sq hMass
      _ ≤ (‖a‖ ^ 2 + ‖b‖ ^ 2) * (1 / 4) := by
        exact mul_le_mul_of_nonneg_left (by nlinarith only [sq_nonneg (s - 1 / 2)]) hR
      _ = _ := by ring
  have hCS : (x * ‖c‖ + y * ‖d‖) ^ 2 ≤
      (x ^ 2 + y ^ 2) * (‖c‖ ^ 2 + ‖d‖ ^ 2) := by
    nlinarith only [sq_nonneg (x * ‖d‖ - y * ‖c‖)]
  have hScaled := mul_le_mul_of_nonneg_right hxy hS
  nlinarith only [hCS, hScaled]

end InverseScattering
