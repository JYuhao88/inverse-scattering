module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! Real scalar parts of the plane-wave cost and the signed wall-pressure
inequality. The integration by parts and radiation estimates are analytic inputs. -/

public section
set_option autoImplicit false

namespace InverseScattering.SignedWallPressure

/-- The three inputs are the expansion of the scattered norm, the cost of
the gauged gradient divided by k², and the harmonic energy projection. -/
theorem gap (vol norm correlation scattered gradient harmonic defect : ℝ)
    (norm_eq : scattered = vol + norm - 2 * correlation)
    (grad_eq : gradient = vol + 2 * norm - 4 * correlation)
    (orthog : gradient = harmonic + defect) :
    2 * scattered = vol + harmonic + defect := by
  linarith only [norm_eq, grad_eq, orthog]

/-- The wall term has no sign assumption. Retain the square that measures
the loss at the radius containing the forcing. -/
theorem near (x d pressure : ℝ) (input : x ^ 2 + pressure ≤ 2 * d * x) :
    x ^ 2 + 2 * pressure + (x - 2 * d) ^ 2 ≤ 4 * d ^ 2 := by
  linarith only [input]

/-- x² is the energy at B, y the energy at R, t = R / B.
The second estimate uses only the part of the data term inside B. -/
theorem two_radii (x y d t pressure : ℝ) (ht : 0 ≤ t)
    (inner : x ^ 2 + pressure ≤ 2 * d * x)
    (outer : y + pressure ≤ 2 * t * d * x) :
    y + (1 + t) * pressure + t * (x - 2 * d) ^ 2 ≤ 4 * t * d ^ 2 := by
  linarith only [mul_le_mul_of_nonneg_left inner ht, outer]

/-- The comparison becomes strict when the physical cost exceeds the
geometric projection and the pressure budget is too small. -/
theorem exclude (vol harmonic mass cut t d pressure : ℝ)
    (positive : 0 ≤ t)
    (cost : vol + harmonic < 2 * mass)
    (x y : ℝ)
    (inner : x ^ 2 + pressure ≤ 2 * d * x)
    (outer : y + pressure ≤ 2 * t * d * x)
    (triangle : mass ≤ 2 * (y + cut))
    (budget : 4 * (4 * t * d ^ 2 - (1 + t) * pressure + cut) ≤ vol + harmonic) :
    False := by
  linarith only [two_radii x y d t pressure positive inner outer,
    mul_nonneg positive (sq_nonneg (x - 2 * d)), cost, triangle, budget]

end InverseScattering.SignedWallPressure
