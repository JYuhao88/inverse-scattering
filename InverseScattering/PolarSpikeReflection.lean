module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.Linarith

/-! # Weights for meridional reflection and the region hidden by a polar spike -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- In the reflected double integral, moving both integration variables inwards
decreases this weight by at least the sum of the lengths left on the two legs. -/
theorem reflectedVolterra_weight_drop {E : Type*} [PseudoMetricSpace E]
    {q s ξ a b : E}
    (ha : dist q a + dist a s = dist q s)
    (hb : dist s b + dist b ξ = dist s ξ) :
    2 * dist q a + dist a b + (dist a s + dist b ξ) ≤
      2 * dist q s + dist s ξ := by
  linarith [dist_triangle a s b]

/-- The majorant contains independent exponential decay on the two real
arclength variables. Their integrals each cost one inverse weight parameter. -/
theorem reflectedVolterra_weight_ratio {E : Type*} [PseudoMetricSpace E]
    {q s ξ a b : E} {rate : ℝ} (hRate : 0 ≤ rate)
    (ha : dist q a + dist a s = dist q s)
    (hb : dist s b + dist b ξ = dist s ξ) :
    Real.exp (rate * ((2 * dist q a + dist a b) - (2 * dist q s + dist s ξ))) ≤
      Real.exp (-rate * dist a s) * Real.exp (-rate * dist b ξ) := by
  rw [← Real.exp_add, Real.exp_le_exp]
  have h := mul_le_mul_of_nonneg_left (reflectedVolterra_weight_drop ha hb) hRate
  linarith only [h]

/-- In the unit core the part missed by meridian reflection is contained
in the closed ball of radius one half centered at the north half-axis point.
Here z is axial height and r is distance to the origin. -/
theorem exponentialSpike_hidden_halfBall {z r : ℝ} (hr : 0 ≤ r) (hr₁ : r ≤ 1)
    (hidden : 2 * r ^ 2 ≤ z * (1 + r ^ 2)) :
    r ^ 2 - z + (1 / 2 : ℝ) ^ 2 ≤ (1 / 2 : ℝ) ^ 2 := by
  have hr₂ : r ^ 2 ≤ 1 := by nlinarith [mul_nonneg hr (sub_nonneg.mpr hr₁)]
  have hz : 0 ≤ z := nonneg_of_mul_nonneg_left
    (le_trans (by positivity : 0 ≤ 2 * r ^ 2) hidden) (by positivity)
  nlinarith [mul_nonneg hz (sub_nonneg.mpr hr₂)]

end InverseScattering
