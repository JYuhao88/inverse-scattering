module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! Scalar checks for spatial localization and a missing reflected ray. -/

public section
set_option autoImplicit false
namespace InverseScattering.LocalFlux

/-- Multiply the defect 2P_j - R_j - R_{j-1} by Q^{2-j}. -/
theorem shifted (q j : ℝ) (hq : 1 ≤ q) (hj : 1 ≤ j) :
    (j+1)*q^2+2*j*q+j-1 ≤ 2*j*(q+1)*q := by
  linarith only [mul_nonneg (sub_nonneg.mpr hj)
    (sub_nonneg.mpr (show 1 ≤ q^2 by nlinarith))]

/-- Integrated comparison of reference and deformed caps. -/
theorem compare_caps (ref gain cost flow : ℝ)
    (h₁ : ref ≤ -gain) (h₂ : flow = ref + gain - cost)
    (h₃ : 0 ≤ cost) : flow ≤ 0 := by
  linarith only [h₁,h₂,h₃]

/-- Signed support gap squared for the line normal m=(1-2t^2,0,-2tc). -/
theorem ray (c t a : ℝ) (hu : c^2+t^2 = 1) :
    ((1-2*t^2)*c + 2*t^2*c)^2 - ((1-2*t^2)^2 + a^2*(2*t*c)^2) =
      t^2*(4*(1-a^2)*(1-t^2)-1) := by
  linear_combination (1 - 4*a^2*t^2) * hu

/-- The discriminant after multiplying the quadratic by a². -/
theorem discriminant (a t : ℝ) :
    let c₂ := 1-t^2
    (t*(1-2*(1-a^2)*c₂))^2 -
      (4*a^2*t^2*c₂+(1-2*t^2)^2)*(1-a^2)*t^2 =
      t^2*a^2*(1-4*(1-a^2)*c₂) := by
  dsimp only
  ring

end InverseScattering.LocalFlux
