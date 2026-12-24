module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebraic steps for the drift constraint on the tangent cone.
No assertion of analytic continuation or of the Legendre estimates. -/

public section
set_option autoImplicit false
namespace InverseScattering.TangentSpectrum

/-- After extracting a nonzero power, this is the derivative of the
pole invariant. Variables b and j represent the two differentiated factors. -/
theorem poleCoefficient (p b a j m : ℂ)
    (transport : p*j + m/2*b*a = 0) :
    2*a*j*p + m*a^2*b = 0 := by
  linear_combination 2*a*transport

/-- Change one real column by a pair of physical columns. The remainder is
the incident wave times a linear combination of Helmholtz functions. -/
theorem columnChange (p t e f l b : ℂ) :
    t*(f - 4*l*e - 2*l^2*t) + 2*(e + l*t + b*p)^2 - (t*f + 2*e^2)
      = p*(4*b*e + 4*l*b*t + 2*b^2*p) := by
  ring

/-- The squared upper and lower rates can be compatible only at rate zero. -/
theorem rateGap (h k : ℝ)
    (rates : (k^2 + 2*h^2)^2 ≤ k^2*(k^2 + 4*h^2)) : h = 0 := by
  have h4 : (h^2)^2 ≤ 0 := by linarith only [rates]
  have h2 : h^2 = 0 := sq_eq_zero_iff.mp (le_antisymm h4 (sq_nonneg _))
  exact sq_eq_zero_iff.mp h2

end InverseScattering.TangentSpectrum
