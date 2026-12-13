module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Algebra of the axial and modulated work estimates

We use real coordinates after splitting complex pairings. The asymptotic
Fourier estimates and the passage to an integral are analytic inputs.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- Reserve the squared distance from the central axial coefficient
before bounding the modulated pairing. A is the squared axial norm,
p the real pairing, and W the squared norm of the driving wave. -/
theorem tube_work_split {A p W G t l : ℝ} (ht : 0 < t)
    (budget : t * A + G ≤ l * p) :
    (4 * t ^ 2 * A - 4 * t * l * p + l ^ 2 * W) + 4 * t * G ≤ l ^ 2 * W := by
  linarith only [mul_le_mul_of_nonneg_left budget ht.le]

/-- Two separate sides give one observed coordinate each. -/
theorem tube_two_sides {x y u v R : ℝ} (first : x ^ 2 + u ^ 2 ≤ R)
    (second : v ^ 2 + y ^ 2 ≤ R) : x ^ 2 + y ^ 2 ≤ 2 * R := by
  linarith only [first, second, sq_nonneg u, sq_nonneg v]

/-- The norm can decrease only by the excess over the central gain. -/
theorem tube_growth {h a loss projected next r : ℝ}
    (hl : loss ≤ r * a)
    (hp : h + a - loss ≤ projected) (hn : projected ≤ next) :
    h - (r - 1) * a ≤ next := by
  linarith

/-- A strict gap survives the integrated secant estimate. -/
theorem tube_strict_margin {T z bound : ℝ} (ht : T ≤ 882 / 1000)
    (hz : 1414 / 1000 ≤ z)
    (hb : bound ≤ T + 16 / 100 * (3 * T / 2 - z / 2)) :
    bound < 99 / 100 := by
  linarith

end InverseScattering
