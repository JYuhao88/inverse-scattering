module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Identification of the positive folded polynomial parameters -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- Physical first characteristic coordinate, with `c = a / L⁴`. -/
@[expose] def foldedPolynomialCharacteristic (L c H : ℝ) : ℝ :=
  Real.sqrt ((L ^ 2 + H ^ 2) * (1 + c * H ^ 4)) - H

/-- At fixed effective coefficient, increasing physical scale increases every
first characteristic coordinate. -/
theorem foldedPolynomialCharacteristic_lt_of_scale_lt {L₁ L₂ c H : ℝ}
    (hL₁ : 0 ≤ L₁) (hL : L₁ < L₂) (hc : 0 ≤ c) :
    foldedPolynomialCharacteristic L₁ c H < foldedPolynomialCharacteristic L₂ c H := by
  unfold foldedPolynomialCharacteristic
  apply sub_lt_sub_right
  apply Real.sqrt_lt_sqrt (by positivity)
  apply mul_lt_mul_of_pos_right _ (by positivity)
  have hsq := (sq_lt_sq₀ hL₁ (hL₁.trans hL.le)).2 hL
  linarith

/-- Comparing at the minimizer of the larger wall makes its minimum
strictly larger as well. -/
theorem foldedPolynomial_minimum_lt_of_scale_lt {L₁ L₂ c H₂ α₁ α₂ : ℝ}
    (hL₁ : 0 ≤ L₁) (hL : L₁ < L₂) (hc : 0 ≤ c) (hH₂ : 0 ≤ H₂)
    (hmin₁ : ∀ H ≥ 0, α₁ ≤ foldedPolynomialCharacteristic L₁ c H)
    (hmin₂ : foldedPolynomialCharacteristic L₂ c H₂ = α₂) :
    α₁ < α₂ := by
  rw [← hmin₂]
  exact (hmin₁ H₂ hH₂).trans_lt (foldedPolynomialCharacteristic_lt_of_scale_lt hL₁ hL hc)

/-- At fixed fold minimum and common inverse-height leading coefficient
`B`, the positive physical parameters `(L,a)` are unique. -/
theorem foldedPolynomial_eq_parameters_of_fold_and_tail
    {L₁ L₂ a₁ a₂ H₁ H₂ α B : ℝ} (hL₁ : 0 < L₁) (hL₂ : 0 < L₂) (ha₁ : 0 ≤ a₁)
    (hH₁ : 0 ≤ H₁) (hH₂ : 0 ≤ H₂) (hB : 0 < B)
    (hmin₁ : ∀ H ≥ 0, α ≤ foldedPolynomialCharacteristic L₁ (a₁ / L₁ ^ 4) H)
    (hmin₂ : ∀ H ≥ 0, α ≤ foldedPolynomialCharacteristic L₂ (a₂ / L₂ ^ 4) H)
    (hfold₁ : foldedPolynomialCharacteristic L₁ (a₁ / L₁ ^ 4) H₁ = α)
    (hfold₂ : foldedPolynomialCharacteristic L₂ (a₂ / L₂ ^ 4) H₂ = α)
    (htail₁ : B ^ 6 * (a₁ / L₁ ^ 4) = 1) (htail₂ : B ^ 6 * (a₂ / L₂ ^ 4) = 1) :
    L₁ = L₂ ∧ a₁ = a₂ := by
  have hc : a₁ / L₁ ^ 4 = a₂ / L₂ ^ 4 := by
    apply mul_left_cancel₀ (pow_ne_zero 6 hB.ne')
    rw [htail₁, htail₂]
  rw [← hc] at hmin₂ hfold₂
  have hca : 0 ≤ a₁ / L₁ ^ 4 := by positivity
  have hL : L₁ = L₂ := by
    rcases lt_trichotomy L₁ L₂ with hlt | heq | hgt
    · exact False.elim ((lt_irrefl α)
        (foldedPolynomial_minimum_lt_of_scale_lt hL₁.le hlt hca hH₂ hmin₁ hfold₂))
    · exact heq
    · exact False.elim ((lt_irrefl α)
        (foldedPolynomial_minimum_lt_of_scale_lt hL₂.le hgt hca hH₁ hmin₂ hfold₁))
  refine ⟨hL, ?_⟩
  rw [hL] at hc
  exact (div_left_inj' (pow_ne_zero 4 hL₂.ne')).mp hc

/-- The rescaled returning height `η = T^(-1/3) H` bounds its own
quadratic approximation error directly from the polynomial wall equation. -/
theorem foldedPolynomial_inverse_height_bound {L c B t η : ℝ}
    (hc : 0 < c) (hB : 0 < B) (ht : 0 ≤ t) (ht₁ : t ≤ 1) (hη : 0 ≤ η)
    (hB₆ : c * B ^ 6 = 1)
    (hwall : (L ^ 2 * t ^ 2 + η ^ 2) * (t ^ 4 + c * η ^ 4) = 1) :
    0 ≤ B - η ∧
      c * B ^ 5 * (B - η) ≤ (c * L ^ 2 * B ^ 4 + B ^ 2 + L ^ 2) * t ^ 2 := by
  have hEq : c * B ^ 6 - c * η ^ 6 =
      c * L ^ 2 * η ^ 4 * t ^ 2 + η ^ 2 * t ^ 4 + L ^ 2 * t ^ 6 := by
    rw [hB₆, ← hwall]
    ring
  have hηB : η ≤ B := by
    by_contra! h
    have hlt := mul_lt_mul_of_pos_left (pow_lt_pow_left₀ h hB.le (by decide : 6 ≠ 0)) hc
    have hnonneg : 0 ≤ c * L ^ 2 * η ^ 4 * t ^ 2 + η ^ 2 * t ^ 4 + L ^ 2 * t ^ 6 :=
      by positivity
    linarith
  have hη4 : η ^ 4 ≤ B ^ 4 := pow_le_pow_left₀ hη hηB 4
  have hη5 : η ^ 5 ≤ B ^ 5 := pow_le_pow_left₀ hη hηB 5
  have hη2 : η ^ 2 ≤ B ^ 2 := pow_le_pow_left₀ hη hηB 2
  have ht4 : t ^ 4 ≤ t ^ 2 := pow_le_pow_of_le_one ht ht₁ (by decide)
  have ht6 : t ^ 6 ≤ t ^ 2 := pow_le_pow_of_le_one ht ht₁ (by decide)
  have hLow : c * B ^ 5 * (B - η) ≤ c * B ^ 6 - c * η ^ 6 := by
    have hdiff : 0 ≤ c * η * (B ^ 5 - η ^ 5) :=
      mul_nonneg (mul_nonneg hc.le hη) (sub_nonneg.mpr hη5)
    rw [← sub_nonneg]
    convert hdiff using 1
    ring
  have hUpper1 := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hη4 (show 0 ≤ c * L ^ 2 by positivity)) (sq_nonneg t)
  have hUpper2 := mul_le_mul hη2 ht4 (by positivity) (by positivity)
  have hUpper3 := mul_le_mul_of_nonneg_left ht6 (sq_nonneg L)
  refine ⟨sub_nonneg.mpr hηB, hLow.trans ?_⟩
  rw [hEq, add_mul, add_mul]
  exact add_le_add (add_le_add hUpper1 hUpper2) hUpper3

end InverseScattering
