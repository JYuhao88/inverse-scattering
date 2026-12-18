module

public import InverseScattering.DipoleTrace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two boundary layers of a resonant shell

Only the scalar arguments are formalized. The trace estimates, the limiting
energy inequality and existence of the depth distributions are inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering.LayerDefect

/-- Absorb the two trace terms into a quadratic defect estimate. -/
theorem absorbTwo (x a b c : ℝ) (h : x ^ 2 ≤ c + 2 * (a + b) * x) :
    x ^ 2 ≤ 2 * c + 4 * (a + b) ^ 2 := by
  nlinarith only [h, sq_nonneg (x - 2 * (a + b))]

/-- Normalized contributions from disjoint outer and inner collars.
Here d₁ and d₂ stand for the two one-sided derivatives of the second moments. -/
theorem combine (w₁ w₂ x q d₁ d₂ p₁ p₂ : ℝ) (hw : w₁ + w₂ = 1)
    (h : w₁ * (d₁ / 2 + x - 2 * p₁) + w₂ * (d₂ / 2 + x - 2 * p₂) + q ≤ 0) :
    (w₁ * d₁ + w₂ * d₂) / 2 + (x + q) ≤ 2 * (w₁ * p₁ + w₂ * p₂) := by
  linarith only [h, congrArg (fun t : ℝ => t * x) hw]

/-- The numerator of the derivative of the relative second moment
is bounded by minus twice the full mean square deviation. -/
theorem momentSlope (x s p d : ℝ) (hx : 0 ≤ x) (he : d / 2 + x ≤ 2 * p)
    (hs : p ^ 2 ≤ s) :
    x * d - 2 * s ≤ -2 * (s - 2 * x * p + x ^ 2) ∧
    -2 * (s - 2 * x * p + x ^ 2) ≤ 0 := by
  constructor
  · linarith only [mul_le_mul_of_nonneg_left he hx]
  · nlinarith only [hs, sq_nonneg (p - x)]

/-- A persistent first-moment shortfall forces a linear drop. -/
theorem uniformDrop (x p d ε : ℝ) (he : d / 2 + x ≤ 2 * p)
    (hp : p ≤ x - ε) : d - 2 * x ≤ -4 * ε := by
  linarith only [he, hp]

end InverseScattering.LayerDefect
