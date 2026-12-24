module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-! Finite algebra for the two transverse singular values. -/
public section
set_option autoImplicit false
namespace InverseScattering.TwoColumnCuts

theorem pairing (a b c d p q r s : ℝ)
    (hab : b ≤ a) (hcd : d ≤ c) (hb : 0 ≤ b) (hd : 0 ≤ d)
    (hp : p ≤ 1) (hr : p + q ≤ 1) (hc : p + r ≤ 1)
    (ht : p + q + r + s ≤ 2) :
    a*c*p + a*d*q + b*c*r + b*d*s ≤ a*c + b*d := by
  have h₁ := mul_le_mul_of_nonneg_left hp
    (mul_nonneg (sub_nonneg.mpr hab) (sub_nonneg.mpr hcd))
  have h₂ := mul_le_mul_of_nonneg_left hr (mul_nonneg (sub_nonneg.mpr hab) hd)
  have h₃ := mul_le_mul_of_nonneg_left hc (mul_nonneg hb (sub_nonneg.mpr hcd))
  have h₄ := mul_le_mul_of_nonneg_left ht (mul_nonneg hb hd)
  linarith only [h₁,h₂,h₃,h₄]

theorem gapWeight (x y l₁ l₂ e₁ e₂ : ℝ)
    (hxy : y ≤ x) (hy : 0 ≤ y)
    (h₁ : l₁ ≤ e₁) (h₂ : l₁ + l₂ ≤ e₁ + e₂) :
    l₁ * x + l₂ * y ≤ e₁ * x + e₂ * y := by
  have h := mul_le_mul_of_nonneg_right h₁ (sub_nonneg.mpr hxy)
  have t := mul_le_mul_of_nonneg_right h₂ hy
  linarith only [h,t]

end InverseScattering.TwoColumnCuts
