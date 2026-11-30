module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Leading characteristic jets at two intersecting complex walls -/

public noncomputable section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- The degree-`m` homogeneous jet in two complex characteristic variables. -/
@[expose] def characteristicHomogeneousJet (m : ℕ) (c : ℕ → ℂ) (s t : ℂ) : ℂ :=
  ∑ j ∈ Finset.range (m + 1), c j * s ^ j * t ^ (m - j)

/-- Coefficientwise vanishing of the mixed derivative of the homogeneous jet.
The coefficient of `s^(j-1) t^(m-j-1)` is `j (m-j) c j`. -/
def characteristicMixedDerivativeZero (m : ℕ) (c : ℕ → ℂ) : Prop :=
  ∀ j : ℕ, 0 < j → j < m → (j : ℂ) * ((m - j : ℕ) : ℂ) * c j = 0

theorem characteristicJet_interior_coefficient_zero {m j : ℕ} {c : ℕ → ℂ}
    (hMix : characteristicMixedDerivativeZero m c) (hj0 : 0 < j) (hjm : j < m) :
    c j = 0 := by
  have hj : (j : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hj0.ne'
  have hmj : ((m - j : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.sub_pos_of_lt hjm).ne'
  exact (mul_eq_zero.mp (hMix j hj0 hjm)).resolve_left (mul_ne_zero hj hmj)

theorem characteristicHomogeneousJet_eq_pure_powers {m : ℕ} {c : ℕ → ℂ}
    (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c) (s t : ℂ) :
    characteristicHomogeneousJet m c s t = c m * s ^ m + c 0 * t ^ m := by
  rw [characteristicHomogeneousJet, Finset.sum_range_succ]
  rw [Finset.sum_eq_single_of_mem 0 (Finset.mem_range.mpr hm)]
  · simp [add_comm]
  · intro j hj hj0
    rw [characteristicJet_interior_coefficient_zero hMix (Nat.pos_of_ne_zero hj0)
      (Finset.mem_range.mp hj), zero_mul, zero_mul]

/-- Two nonzero slopes on the zero lines of a nonzero pure-power jet have a
quotient that is an `m`th root of unity. -/
theorem pure_power_zero_slopes_ratio_pow {m : ℕ} {A B slope₁ slope₂ : ℂ}
    (hJet : A ≠ 0 ∨ B ≠ 0) (hSlope₂ : slope₂ ≠ 0)
    (h₁ : A + B * slope₁ ^ m = 0) (h₂ : A + B * slope₂ ^ m = 0) :
    (slope₁ / slope₂) ^ m = 1 := by
  have hB : B ≠ 0 := by
    intro hB
    have hA : A = 0 := by simpa only [hB, zero_mul, add_zero] using h₁
    exact hJet.elim (fun h => h hA) (fun h => h hB)
  have hEq : slope₁ ^ m = slope₂ ^ m := by
    apply mul_left_cancel₀ hB
    calc
      B * slope₁ ^ m = -A := eq_neg_of_add_eq_zero_left (by rwa [add_comm])
      _ = B * slope₂ ^ m := (eq_neg_of_add_eq_zero_left (by rwa [add_comm])).symm
  rw [div_pow, hEq, div_self (pow_ne_zero m hSlope₂)]

/-- A mixed-derivative-free homogeneous jet cannot vanish in two finite,
nonzero directions if their slope moduli differ. -/
theorem characteristicJet_zero_slopes_ratio_pow_and_norm_eq {m : ℕ} {c : ℕ → ℂ}
    {slope₁ slope₂ : ℂ} (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c)
    (hJet : ∃ j : ℕ, j ≤ m ∧ c j ≠ 0) (hSlope₂ : slope₂ ≠ 0)
    (h₁ : characteristicHomogeneousJet m c 1 slope₁ = 0)
    (h₂ : characteristicHomogeneousJet m c 1 slope₂ = 0) :
    (slope₁ / slope₂) ^ m = 1 ∧ ‖slope₁‖ = ‖slope₂‖ := by
  have hPure : c m ≠ 0 ∨ c 0 ≠ 0 := by
    obtain ⟨j, hj, hne⟩ := hJet
    by_cases hjm : j = m
    · exact Or.inl (hjm ▸ hne)
    by_cases hj0 : j = 0
    · exact Or.inr (hj0 ▸ hne)
    exact False.elim (hne (characteristicJet_interior_coefficient_zero hMix
      (Nat.pos_of_ne_zero hj0) (lt_of_le_of_ne hj hjm)))
  rw [characteristicHomogeneousJet_eq_pure_powers hm hMix, one_pow, mul_one] at h₁ h₂
  have hRatio := pure_power_zero_slopes_ratio_pow hPure hSlope₂ h₁ h₂
  have hNorm := congrArg norm hRatio
  rw [norm_pow, norm_div, norm_one] at hNorm
  have hDiv : ‖slope₁‖ / ‖slope₂‖ = 1 :=
    (pow_left_inj₀ (div_nonneg (norm_nonneg _) (norm_nonneg _)) zero_le_one hm.ne').1 (by simpa only [one_pow] using hNorm)
  have hProduct := (div_eq_iff (norm_ne_zero_iff.mpr hSlope₂)).1 hDiv
  exact ⟨hRatio, by simpa only [one_mul] using hProduct⟩

/-- The characteristic slope for an ordinary slope `u i`. -/
@[expose] def characteristicSlopeOfImaginaryDerivative (u : ℝ) : ℂ :=
  (1 - Complex.I * ((u : ℂ) * Complex.I)) / (1 + Complex.I * ((u : ℂ) * Complex.I))

theorem characteristicSlopeOfImaginaryDerivative_eq (u : ℝ) :
    characteristicSlopeOfImaginaryDerivative u = (((1 + u) / (1 - u) : ℝ) : ℂ) := by
  have hI : Complex.I * ((u : ℂ) * Complex.I) = -(u : ℂ) := calc
    _ = (u : ℂ) * Complex.I ^ 2 := by ring
    _ = _ := by rw [Complex.I_sq, mul_neg_one]
  rw [characteristicSlopeOfImaginaryDerivative, hI, sub_neg_eq_add]
  simp only [Complex.ofReal_div, Complex.ofReal_add, Complex.ofReal_one, sub_eq_add_neg,
    Complex.ofReal_neg]

/-- Distinct purely imaginary ordinary slopes of modulus below one have
distinct characteristic slope moduli, independently of the jet order. -/
theorem norm_characteristicSlopeOfImaginaryDerivative_ne {u v : ℝ}
    (hu : |u| < 1) (hv : |v| < 1) (hne : u ≠ v) :
    ‖characteristicSlopeOfImaginaryDerivative u‖ ≠
      ‖characteristicSlopeOfImaginaryDerivative v‖ := by
  have hu' := abs_lt.mp hu
  have hv' := abs_lt.mp hv
  have du : 0 < 1 - u := by linarith only [hu'.2]
  have dv : 0 < 1 - v := by linarith only [hv'.2]
  have pu : 0 < (1 + u) / (1 - u) := div_pos (by linarith only [hu'.1]) du
  have pv : 0 < (1 + v) / (1 - v) := div_pos (by linarith only [hv'.1]) dv
  intro h
  simp only [characteristicSlopeOfImaginaryDerivative_eq, Complex.norm_real, Real.norm_eq_abs,
    abs_of_pos pu, abs_of_pos pv] at h
  have hcross := (div_eq_div_iff du.ne' dv.ne').1 h
  exact hne (by nlinarith only [hcross])

/-- The exact incompatibility used at the complex intersection of the two
perturbed lemniscate walls. -/
theorem characteristicJet_cannot_vanish_on_distinct_small_imaginary_slopes
    {m : ℕ} {c : ℕ → ℂ} {u v : ℝ}
    (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c)
    (hJet : ∃ j : ℕ, j ≤ m ∧ c j ≠ 0)
    (hu : |u| < 1) (hv : |v| < 1) (hne : u ≠ v)
    (h₁ : characteristicHomogeneousJet m c 1 (characteristicSlopeOfImaginaryDerivative u) = 0)
    (h₂ : characteristicHomogeneousJet m c 1 (characteristicSlopeOfImaginaryDerivative v) = 0) :
    False := by
  have hv' := abs_lt.mp hv
  have hp : 0 < (1 + v) / (1 - v) :=
    div_pos (by linarith only [hv'.1]) (by linarith only [hv'.2])
  have hSlope : characteristicSlopeOfImaginaryDerivative v ≠ 0 := by
    rw [characteristicSlopeOfImaginaryDerivative_eq]
    exact Complex.ofReal_ne_zero.mpr hp.ne'
  exact norm_characteristicSlopeOfImaginaryDerivative_ne hu hv hne
    (characteristicJet_zero_slopes_ratio_pow_and_norm_eq hm hMix hJet hSlope h₁ h₂).2

/-- The normalized Vieta invariant associated with a root of unity is real
and lies between zero and one. -/
theorem root_of_unity_vieta_invariant {m : ℕ} {ζ : ℂ} (hm : 0 < m)
    (hζ : ζ ^ m = 1) :
    ((2 + ζ + ζ⁻¹) / 4).im = 0 ∧ ((2 + ζ + ζ⁻¹) / 4).re ∈ Set.Icc (0 : ℝ) 1 := by
  have hNorm : ‖ζ‖ = 1 := (pow_left_inj₀ (norm_nonneg ζ) zero_le_one hm.ne').1 (by
    simpa only [norm_pow, norm_one, one_pow] using congrArg norm hζ)
  have hAbs := Complex.abs_re_le_norm ζ
  rw [hNorm] at hAbs
  obtain ⟨hLower, hUpper⟩ := abs_le.mp hAbs
  rw [Complex.inv_eq_conj hNorm]
  norm_num [Complex.div_ofNat_re, Complex.div_ofNat_im, Set.mem_Icc]
  exact ⟨by linarith only [hLower], by linarith only [hUpper]⟩

/-- Vieta's relations express the normalized bilinear Gram invariant in
terms of the two characteristic roots. -/
theorem characteristic_vieta_invariant_eq {A B C first second : ℂ}
    (hC : C ≠ 0) (hFirst : first ≠ 0) (hSecond : second ≠ 0)
    (hA : A = C * first * second) (hB : 2 * B = -C * (first + second)) :
    B ^ 2 / (A * C) = (2 + first / second + (first / second)⁻¹) / 4 := by
  have hHalf : B = (-C * (first + second)) / 2 :=
    (eq_div_iff (by norm_num : (2 : ℂ) ≠ 0)).2 (by simpa only [mul_comm B 2] using hB)
  rw [hA, hHalf, inv_div]
  field_simp
  ring

/-- The squared complex angle between the two wall normals is real and in
`[0, 1]` whenever their characteristic-root ratio is a root of unity. -/
theorem characteristic_gram_invariant_mem_Icc {m : ℕ} {A B C first second : ℂ}
    (hm : 0 < m) (hC : C ≠ 0) (hFirst : first ≠ 0) (hSecond : second ≠ 0)
    (hA : A = C * first * second) (hB : 2 * B = -C * (first + second))
    (hRoot : (first / second) ^ m = 1) :
    (B ^ 2 / (A * C)).im = 0 ∧ (B ^ 2 / (A * C)).re ∈ Set.Icc (0 : ℝ) 1 := by
  rw [characteristic_vieta_invariant_eq hC hFirst hSecond hA hB]
  exact root_of_unity_vieta_invariant hm hRoot

/-- Complex bilinear Gram determinant of the graph normals `(-p₁,-p₂,1)`
and `(-p₁-d₁,-p₂-d₂,1)`. The formula contains no complex conjugation. -/
theorem complex_graph_normals_gram_det (p₁ p₂ d₁ d₂ : ℂ) :
    let A := 1 + p₁ ^ 2 + p₂ ^ 2
    let B := 1 + p₁ * (p₁ + d₁) + p₂ * (p₂ + d₂)
    let C := 1 + (p₁ + d₁) ^ 2 + (p₂ + d₂) ^ 2
    A * C - B ^ 2 = A * (d₁ ^ 2 + d₂ ^ 2) - (p₁ * d₁ + p₂ * d₂) ^ 2 := by
  dsimp
  ring

end InverseScattering
