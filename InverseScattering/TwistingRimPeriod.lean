module

public import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-! # Scalar consequences of the closed twisting-rim transport equation -/

public section

namespace InverseScattering

/-- At two simple frame-rotation zeros with respective cubic ratios one and three,
the two integral vanishing orders cannot have an even sum. -/
theorem twisting_rim_incompatible_orders {n m₁ m₂ : ℕ}
    (h₁ : 2 * m₁ + 1 = n + 1) (h₂ : 2 * m₂ + 1 = 3 * (n + 1)) :
    ¬ Even (m₁ + m₂) := by
  rintro ⟨r, hr⟩
  omega

/-- With nonzero integral of the perturbing profile there is at most one offset
for which the arclength principal-value period vanishes. -/
theorem twisting_rim_period_offset_unique {P L t₁ t₂ : ℝ} (hL : L ≠ 0)
    (h₁ : P + t₁ * L = 0) (h₂ : P + t₂ * L = 0) : t₁ = t₂ := by
  apply (mul_right_inj' hL).mp
  linarith only [h₁, h₂]

end InverseScattering
