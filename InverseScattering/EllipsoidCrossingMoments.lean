module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Rigidity of the three-weight squared-mean ratio -/

public noncomputable section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- Evaluating a constant squared-mean ratio at a center and two opposite
points forces both affine coefficients to be zero. -/
theorem affine_moment_coefficients_eq_zero_of_ratio
    {m s a b h : ℝ} (hm : m ≠ 0) (hs : s ≠ 0) (hh : h ≠ 0)
    (hPlusDen : s + h * b ≠ 0) (hMinusDen : s - h * b ≠ 0)
    (hPlus : (m + h * a) ^ 2 / (s + h * b) = m ^ 2 / s)
    (hMinus : (m - h * a) ^ 2 / (s - h * b) = m ^ 2 / s) :
    a = 0 ∧ b = 0 := by
  have hp := (div_eq_div_iff hPlusDen hs).mp hPlus
  have hn := (div_eq_div_iff hMinusDen hs).mp hMinus
  have hsq : 2 * h ^ 2 * s * a ^ 2 = 0 := by
    linear_combination hp + hn
  have ha2 : a ^ 2 = 0 :=
    (mul_eq_zero.mp hsq).resolve_left (mul_ne_zero (mul_ne_zero two_ne_zero (pow_ne_zero _ hh)) hs)
  have ha : a = 0 := sq_eq_zero_iff.mp ha2
  have hb0 : (m ^ 2 * h) * b = 0 := by
    rw [ha] at hp
    linear_combination -hp
  exact ⟨ha, (mul_eq_zero.mp hb0).resolve_left (mul_ne_zero (pow_ne_zero _ hm) hh)⟩

/-- The three moments of orders zero, one, and two determine a signed
direction on three distinct support points. -/
theorem three_moment_direction_eq_zero (r v : Fin 3 → ℝ) (hr : Function.Injective r)
    (h0 : ∑ i, v i = 0) (h1 : ∑ i, v i * r i = 0)
    (h2 : ∑ i, v i * r i ^ 2 = 0) : v = 0 := by
  have hr02 : r 0 - r 2 ≠ 0 := sub_ne_zero.mpr fun h => (by decide : (0 : Fin 3) ≠ 2) (hr h)
  have hr12 : r 1 - r 2 ≠ 0 := sub_ne_zero.mpr fun h => (by decide : (1 : Fin 3) ≠ 2) (hr h)
  have hr01 : r 0 - r 1 ≠ 0 := sub_ne_zero.mpr fun h => (by decide : (0 : Fin 3) ≠ 1) (hr h)
  simp only [Fin.sum_univ_three] at h0 h1 h2
  have h₁ : (r 0 - r 2) * v 0 + (r 1 - r 2) * v 1 = 0 := by
    linear_combination h1 - (r 2) * h0
  have h₂ : (r 0 - r 2) * (r 0 + r 2) * v 0 +
      (r 1 - r 2) * (r 1 + r 2) * v 1 = 0 := by
    linear_combination h2 - (r 2 ^ 2) * h0
  have h₃ : ((r 0 - r 2) * (r 0 - r 1)) * v 0 = 0 := by
    linear_combination h₂ - (r 1 + r 2) * h₁
  have hv0 := (mul_eq_zero.mp h₃).resolve_left (mul_ne_zero hr02 hr01)
  have hv1 : v 1 = 0 := by
    rw [hv0, mul_zero, zero_add] at h₁
    exact (mul_eq_zero.mp h₁).resolve_left hr12
  have hv2 : v 2 = 0 := by simpa only [hv0, hv1, zero_add] using h0
  ext i
  fin_cases i <;> assumption

/-- The squared first moment divided by the second moment of a barycentric
weight at three support points. -/
@[expose] def ellipsoidCrossingMomentRatio (r p : Fin 3 → ℝ) : ℝ :=
  (∑ i, p i * r i) ^ 2 / (∑ i, p i * r i ^ 2)

/-- Constancy at a center and two opposite barycentric weights contradicts
a nonzero affine direction when the three ratios are distinct. -/
theorem ellipsoidCrossing_direction_eq_zero_of_constant_ratio
    (r p v : Fin 3 → ℝ) (hr : Function.Injective r) {h : ℝ} (hh : h ≠ 0)
    (hV : ∑ i, v i = 0)
    (hMean : 0 < ∑ i, p i * r i)
    (hSecond : 0 < ∑ i, p i * r i ^ 2)
    (hPlusSecond : 0 < ∑ i, (p i + h * v i) * r i ^ 2)
    (hMinusSecond : 0 < ∑ i, (p i - h * v i) * r i ^ 2)
    (hPlus : ellipsoidCrossingMomentRatio r (fun i => p i + h * v i) =
      ellipsoidCrossingMomentRatio r p)
    (hMinus : ellipsoidCrossingMomentRatio r (fun i => p i - h * v i) =
      ellipsoidCrossingMomentRatio r p) : v = 0 := by
  have hScale (q : Fin 3 → ℝ) : (∑ i, (h * v i) * q i) = h * ∑ i, v i * q i := by
    rw [Finset.mul_sum]
    simp only [mul_assoc]
  have hFirstAdd : (∑ i, (p i + h * v i) * r i) =
      (∑ i, p i * r i) + h * (∑ i, v i * r i) := by
    simp only [add_mul, Finset.sum_add_distrib]
    rw [hScale r]
  have hFirstSub : (∑ i, (p i - h * v i) * r i) =
      (∑ i, p i * r i) - h * (∑ i, v i * r i) := by
    simp only [sub_mul, Finset.sum_sub_distrib]
    rw [hScale r]
  have hSecondAdd : (∑ i, (p i + h * v i) * r i ^ 2) =
      (∑ i, p i * r i ^ 2) + h * (∑ i, v i * r i ^ 2) := by
    simp only [add_mul, Finset.sum_add_distrib]
    rw [hScale (fun i => r i ^ 2)]
  have hSecondSub : (∑ i, (p i - h * v i) * r i ^ 2) =
      (∑ i, p i * r i ^ 2) - h * (∑ i, v i * r i ^ 2) := by
    simp only [sub_mul, Finset.sum_sub_distrib]
    rw [hScale (fun i => r i ^ 2)]
  rw [ellipsoidCrossingMomentRatio, hFirstAdd, hSecondAdd] at hPlus
  rw [ellipsoidCrossingMomentRatio, hFirstSub, hSecondSub] at hMinus
  rw [hSecondAdd] at hPlusSecond
  rw [hSecondSub] at hMinusSecond
  obtain ⟨h₁, h₂⟩ := affine_moment_coefficients_eq_zero_of_ratio hMean.ne' hSecond.ne' hh
    hPlusSecond.ne' hMinusSecond.ne' hPlus hMinus
  exact three_moment_direction_eq_zero r v hr hV h₁ h₂

private theorem barycentric_moment_pos (p q : Fin 3 → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hpSum : ∑ i, p i = 1) (hq : ∀ i, 0 < q i) : 0 < ∑ i, p i * q i := by
  have hne : (∑ i, p i) ≠ 0 := by simpa only [hpSum] using one_ne_zero (α := ℝ)
  obtain ⟨i, hi, hi'⟩ := Finset.exists_ne_zero_of_sum_ne_zero hne
  exact Finset.sum_pos' (fun j _ => mul_nonneg (hp j) (hq j).le)
    ⟨i, hi, mul_pos ((hp i).lt_of_ne hi'.symm) (hq i)⟩

/-- On an actual barycentric segment in the positive three-ratio case,
at least one of the two opposite endpoints changes the ratio. -/
theorem ellipsoidCrossing_barycentric_ratio_ne_at_endpoint
    (r p v : Fin 3 → ℝ) (hr : Function.Injective r) (hrPos : ∀ i, 0 < r i)
    {h : ℝ} (hh : h ≠ 0) (hV : ∑ i, v i = 0) (hVne : v ≠ 0)
    (hp : ∀ i, 0 ≤ p i) (hpSum : ∑ i, p i = 1)
    (hpPlus : ∀ i, 0 ≤ p i + h * v i) (hpMinus : ∀ i, 0 ≤ p i - h * v i) :
    ellipsoidCrossingMomentRatio r (fun i => p i + h * v i) ≠ ellipsoidCrossingMomentRatio r p ∨
      ellipsoidCrossingMomentRatio r (fun i => p i - h * v i) ≠ ellipsoidCrossingMomentRatio r p := by
  by_contra! hConst
  have hSumPlus : (∑ i, (p i + h * v i)) = 1 := by
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, hpSum, hV, mul_zero, add_zero]
  have hSumMinus : (∑ i, (p i - h * v i)) = 1 := by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, hpSum, hV, mul_zero, sub_zero]
  have hrSq : ∀ i, 0 < r i ^ 2 := fun i => sq_pos_of_pos (hrPos i)
  exact hVne (ellipsoidCrossing_direction_eq_zero_of_constant_ratio r p v hr hh hV
    (barycentric_moment_pos p r hp hpSum hrPos)
    (barycentric_moment_pos p _ hp hpSum hrSq)
    (barycentric_moment_pos _ _ hpPlus hSumPlus hrSq)
    (barycentric_moment_pos _ _ hpMinus hSumMinus hrSq) hConst.1 hConst.2)

end InverseScattering
