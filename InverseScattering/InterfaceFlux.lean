module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Mixed flux at a two-sided sheet

The first real field has slopes a, b and the second has slopes c, d.
Both derivatives are taken along a common normal. The blow-up and the
measure-theoretic reduction to this model are separate analytic inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering.InterfaceFlux

/-- The jump of the second field fixes both slopes when the first jump is nonzero. -/
theorem slope_identities (a b c d : ℝ) (h : a * c = b * d) :
    (a - b) * c = -b * (c - d) ∧ (a - b) * d = -a * (c - d) := by
  constructor <;> linear_combination h

/-- Positive jumps force an opposite crossing if both first slopes are positive. -/
theorem opposite (a b c d : ℝ) (hb : 0 < b) (hm : b < a)
    (hn : d < c) (h : a * c = b * d) : d < c ∧ c < 0 := by
  refine ⟨hn, ?_⟩
  have e := (slope_identities a b c d h).1
  apply lt_of_not_ge
  intro hc
  have h₁ := mul_nonneg (sub_nonneg.mpr hm.le) hc
  have h₂ := mul_neg_of_neg_of_pos (neg_neg_of_pos hb) (sub_pos.mpr hn)
  exact (not_lt_of_ge h₁) (e.symm ▸ h₂)

/-- Normalized opposite crossings satisfy every mixed absolute-flux inequality. -/
theorem mixed (a b x y : ℝ) (hb : 0 ≤ b) :
    (a - b) * (|x| + |y|) ≤ |a*x - b*y| + |b*x - a*y| := by
  have s := le_abs_self (a*x - b*y)
  have t := le_abs_self (b*x - a*y)
  have u := neg_le_abs (a*x - b*y)
  have v := neg_le_abs (b*x - a*y)
  rcases le_total 0 x with hx | hx <;> rcases le_total 0 y with hy | hy
  · rw [abs_of_nonneg hx, abs_of_nonneg hy]
    linarith only [s, v]
  · rw [abs_of_nonneg hx, abs_of_nonpos hy]
    linarith only [s, t, mul_nonneg hb (sub_nonneg.mpr (hy.trans hx))]
  · rw [abs_of_nonpos hx, abs_of_nonneg hy]
    linarith only [u, v, mul_nonneg hb (sub_nonneg.mpr (hx.trans hy))]
  · rw [abs_of_nonpos hx, abs_of_nonpos hy]
    linarith only [u, t]

/-- All jumps in this family preserve the mixed normal stress. -/
theorem model (a b h : ℝ) :
    a * (-b*h) = b * (-a*h) ∧ -b*h - -a*h = (a-b)*h := by
  constructor <;> ring

end InverseScattering.InterfaceFlux
