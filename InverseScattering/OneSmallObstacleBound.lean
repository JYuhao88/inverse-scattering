module

public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # Scalar margins for the one-small-obstacle estimate -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The normalized trace bound is uniformly below 7/5 for k ≤ 1/4. -/
theorem oneSmallObstacle_trace_lt_seven_fifths {k h : ℝ}
    (hk : 0 < k) (hk₄ : k ≤ 1 / 4)
    (hTrace : h ≤
      (Real.sqrt (7 / 3 + 13 * k ^ 2 / 15) + Real.sqrt (26 / 15) * k ^ 2) /
        (Real.sqrt 2 * (1 - 2 * k ^ 2))) : h < 7 / 5 := by
  have hkSq : k ^ 2 ≤ (1 / 4 : ℝ) ^ 2 := pow_le_pow_left₀ hk.le hk₄ 2
  have hRoot : Real.sqrt (7 / 3 + 13 * k ^ 2 / 15) ≤ 8 / 5 := by
    apply (Real.sqrt_le_left (by norm_num : (0 : ℝ) ≤ 8 / 5)).2
    linarith
  have hRoot' : Real.sqrt (26 / 15) ≤ 4 / 3 := by
    apply (Real.sqrt_le_left (by norm_num : (0 : ℝ) ≤ 4 / 3)).2
    norm_num
  have hSmall : Real.sqrt (26 / 15) * k ^ 2 ≤ 1 / 12 := by
    calc
      _ ≤ (4 / 3 : ℝ) * (1 / 4) ^ 2 :=
        mul_le_mul hRoot' hkSq (sq_nonneg _) (by norm_num)
      _ = _ := by norm_num
  have hSqrtTwo : (7 / 5 : ℝ) ≤ Real.sqrt 2 := by
    apply (Real.le_sqrt (by norm_num : (0 : ℝ) ≤ 7 / 5) (by norm_num : (0 : ℝ) ≤ 2)).2
    norm_num
  have hDen : (49 / 40 : ℝ) ≤ Real.sqrt 2 * (1 - 2 * k ^ 2) := by
    calc
      _ = (7 / 5 : ℝ) * (7 / 8) := by norm_num
      _ ≤ _ := mul_le_mul hSqrtTwo (by linarith) (by norm_num) (Real.sqrt_nonneg _)
  have hDenPos : 0 < Real.sqrt 2 * (1 - 2 * k ^ 2) := by linarith
  apply hTrace.trans_lt
  apply (div_lt_iff₀ hDenPos).2
  linarith

/-- The far-zone estimate transfers the trace margin to a scattered field
bound at radius at least twelve. -/
theorem oneSmallObstacle_scattered_norm_lt_one {E : Type*} [Norm E]
    {k r h : ℝ} {scat : E} (hk₄ : k ≤ 1 / 4) (hr : 12 ≤ r) (hh : h < 7 / 5)
    (hScat : ‖scat‖ ≤ (2 / r) * Real.exp (4 * k) * (Real.sqrt 20 / 3) * h) :
    ‖scat‖ < 1 := by
  have hrPos : 0 < r := by linarith
  have hRad : (2 : ℝ) / r ≤ 1 / 6 := (div_le_iff₀ hrPos).2 (by linarith)
  have hExp : Real.exp (4 * k) ≤ 11 / 4 :=
    (Real.exp_le_exp.mpr (by linarith)).trans (Real.exp_one_lt_d9.le.trans (by norm_num))
  have hRoot : Real.sqrt 20 / 3 ≤ 3 / 2 := by
    have hs : Real.sqrt (20 : ℝ) ≤ 9 / 2 := by
      apply (Real.sqrt_le_left (by norm_num : (0 : ℝ) ≤ 9 / 2)).2
      norm_num
    linarith
  have hPrefactor : (2 / r) * Real.exp (4 * k) * (Real.sqrt 20 / 3) ≤
      (1 / 6 : ℝ) * (11 / 4) * (3 / 2) := by
    apply mul_le_mul _ hRoot (by positivity) (by norm_num)
    exact mul_le_mul hRad hExp (Real.exp_pos _).le (by norm_num)
  calc
    ‖scat‖ ≤ (2 / r) * Real.exp (4 * k) * (Real.sqrt 20 / 3) * h := hScat
    _ ≤ (2 / r) * Real.exp (4 * k) * (Real.sqrt 20 / 3) * (7 / 5) :=
      mul_le_mul_of_nonneg_left hh.le (by positivity)
    _ ≤ ((1 / 6 : ℝ) * (11 / 4) * (3 / 2)) * (7 / 5) :=
      mul_le_mul_of_nonneg_right hPrefactor (by norm_num)
    _ < 1 := by norm_num

/-- A trace estimate and a radial transfer valid from radius four give a
strict tail bound from radius twelve. -/
theorem oneSmallObstacle_scattered_norm_lt_one_of_trace {E : Type*} [Norm E]
    {k r h : ℝ} {scat : E} (hk : 0 < k) (hk₄ : k ≤ 1 / 4) (hr : 12 ≤ r)
    (hTrace : h ≤
      (Real.sqrt (7 / 3 + 13 * k ^ 2 / 15) + Real.sqrt (26 / 15) * k ^ 2) /
        (Real.sqrt 2 * (1 - 2 * k ^ 2)))
    (hScat : 4 ≤ r → ‖scat‖ ≤ (2 / r) * Real.exp (4 * k) * (Real.sqrt 20 / 3) * h) :
    ‖scat‖ < 1 :=
  oneSmallObstacle_scattered_norm_lt_one hk₄ hr
    (oneSmallObstacle_trace_lt_seven_fifths hk hk₄ hTrace) (hScat (by linarith))

/-- Radius twelve is small enough for the Dirichlet ball comparison. -/
theorem oneSmallObstacle_twelve_mul_sq_lt_pi_sq {k : ℝ}
    (hk : 0 < k) (hk₄ : k ≤ 1 / 4) :
    (12 * k) ^ 2 < Real.pi ^ 2 := by
  have hlt := (show 12 * k ≤ 3 by linarith).trans_lt Real.pi_gt_three
  exact pow_lt_pow_left₀ hlt (by positivity) (by decide)

/-- The trace estimate at observation radius 3/2 stays below 9/4
through normalized frequency 1/2. -/
theorem oneSmallObstacle_trace_lt_nine_fourths {k h : ℝ}
    (hk : 0 ≤ k) (hk₂ : k ≤ 1 / 2)
    (hTrace : h ≤ (Real.sqrt (3 + k ^ 2 / 2) + (3 / 4) * k ^ 2) /
      (Real.sqrt (3 / 2) * (1 - 9 * k ^ 2 / 8))) :
    h < 9 / 4 := by
  have hkSq : k ^ 2 ≤ (1 / 2 : ℝ) ^ 2 := pow_le_pow_left₀ hk hk₂ 2
  have hRoot : Real.sqrt (3 + k ^ 2 / 2) ≤ 16 / 9 := by
    apply (Real.sqrt_le_left (by norm_num : (0 : ℝ) ≤ 16 / 9)).2
    linarith
  have hSqrt : (11 / 9 : ℝ) ≤ Real.sqrt (3 / 2) := by
    apply (Real.le_sqrt (by norm_num : (0 : ℝ) ≤ 11 / 9)
      (by norm_num : (0 : ℝ) ≤ 3 / 2)).2
    norm_num
  have hDen : (253 / 288 : ℝ) ≤ Real.sqrt (3 / 2) * (1 - 9 * k ^ 2 / 8) := by
    calc
      _ = (11 / 9 : ℝ) * (23 / 32) := by norm_num
      _ ≤ _ := mul_le_mul hSqrt (by linarith) (by norm_num) (Real.sqrt_nonneg _)
  have hDenPos : 0 < Real.sqrt (3 / 2) * (1 - 9 * k ^ 2 / 8) := by linarith
  apply hTrace.trans_lt
  apply (div_lt_iff₀ hDenPos).2
  linarith

/-- The improved radial transfer gives an explicit margin at radius six. -/
theorem oneSmallObstacle_scattered_norm_le_sixtyThree_sixtyFour {E : Type*} [Norm E]
    {r h : ℝ} {scat : E} (hr : 6 ≤ r) (hh : h ≤ 9 / 4)
    (hScat : ‖scat‖ ≤ ((3 / 2) / r) * (7 / 4) * h) :
    ‖scat‖ ≤ 63 / 64 := by
  have hrPos : 0 < r := by linarith
  have hRad : (3 / 2 : ℝ) / r ≤ 1 / 4 := (div_le_iff₀ hrPos).2 (by linarith)
  calc
    ‖scat‖ ≤ ((3 / 2) / r) * (7 / 4) * h := hScat
    _ ≤ ((3 / 2) / r) * (7 / 4) * (9 / 4) := mul_le_mul_of_nonneg_left hh (by positivity)
    _ ≤ (1 / 4 : ℝ) * (7 / 4) * (9 / 4) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hRad (by norm_num)) (by norm_num)
    _ = _ := by norm_num

/-- The improved trace estimate and transfer imply a strict tail bound. -/
theorem oneSmallObstacle_scattered_norm_lt_one_of_halfBand_trace {E : Type*} [Norm E]
    {k r h : ℝ} {scat : E} (hk : 0 ≤ k) (hk₂ : k ≤ 1 / 2) (hr : 6 ≤ r)
    (hTrace : h ≤ (Real.sqrt (3 + k ^ 2 / 2) + (3 / 4) * k ^ 2) /
      (Real.sqrt (3 / 2) * (1 - 9 * k ^ 2 / 8)))
    (hScat : ‖scat‖ ≤ ((3 / 2) / r) * (7 / 4) * h) :
    ‖scat‖ < 1 := by
  exact (oneSmallObstacle_scattered_norm_le_sixtyThree_sixtyFour hr
    (oneSmallObstacle_trace_lt_nine_fourths hk hk₂ hTrace).le hScat).trans_lt (by norm_num)

/-- Radius six lies below the ball spectral threshold on the improved band. -/
theorem oneSmallObstacle_six_mul_sq_lt_pi_sq {k : ℝ}
    (hk : 0 ≤ k) (hk₂ : k ≤ 1 / 2) :
    (6 * k) ^ 2 < Real.pi ^ 2 := by
  have hlt := (show 6 * k ≤ 3 by linarith).trans_lt Real.pi_gt_three
  exact pow_lt_pow_left₀ hlt (by positivity) (by decide)

end InverseScattering
