module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Finite algebra for the two fast phases of the interior conjugate load.
Analytic continuation, asymptotics and the Helmholtz equations are external inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.ConjugateMultiplier
open Complex

/-- The terms from the two individual phases cancel in the leading minor. -/
theorem leadingMinor (k s c u v : ℂ) :
    let a := -(s * u) / 2
    let b := s * v / 2
    let g := -2 * I * k * s * a
    let h := 2 * I * k * s * b
    let l := 4 * k^2 * (1+c) * a
    let m := 4 * k^2 * (1-c) * b
    (g+h) * (I*k*((1+c)*l + (1-c)*m)) -
      (l+m) * (I*k*((1+c)*g + (1-c)*h)) =
        8 * k^4 * c * s^3 * u * v := by
  dsimp only
  linear_combination -8 * k^4 * c * s^3 * u * v * Complex.I_sq

/-- Mean-free transport and the second equation force each first harmonic to vanish. -/
theorem fastMode {p b e j : ℂ} (circle : p^2 + b^2 = 2*b)
    (hb : b ≠ 0) (transport : b * e = p * j)
    (equation : p * e + (b + 2) * j = 0) : j = 0 := by
  have hz : 4 * b * j = 0 := by
    linear_combination b * equation - p * transport - j * circle
  exact (mul_eq_zero.mp hz).resolve_left (mul_ne_zero (by norm_num) hb)

/-- Polarization of a two-component product in the physical basis. -/
theorem polarize (a b f g : ℂ) :
    (a + I*b)*(f - I*g) + (a - I*b)*(f + I*g) = 2*(a*f+b*g) := by
  linear_combination -2*b*g*Complex.I_sq

end InverseScattering.ConjugateMultiplier
