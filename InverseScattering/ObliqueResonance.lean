module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Algebra of the two real wall equations at a three-channel resonance.
No assertion about the scattering or the implicit maps is formalized here. -/

public section
set_option autoImplicit false
namespace InverseScattering.ObliqueResonance

/-- At zero detuning the phase ratios are (1-x)/2 and (1+x)/2.
The minus sign in the reduced denominator is essential. -/
theorem resonanceScale (b x : ℝ)
    (h : (2 - ((1 - x) / 2) ^ 2 - ((1 + x) / 2) ^ 2) * b ^ 2 = 2) :
    (3 - x ^ 2) * b ^ 2 = 4 := by
  linear_combination 2 * h

/-- Compute the second harmonic of the difference from both evanescent rows. -/
theorem secondHarmonic (A C D f p r : ℂ)
    (hp : D = (A - 1) * (f + Complex.I * p))
    (hr : D = (C - 1) * (f - Complex.I * r)) :
    (C - A) * D = Complex.I * (p + r) * (A - 1) * (C - 1) := by
  linear_combination (C - 1) * hp - (A - 1) * hr

/-- Subtract the positive row from the conjugated negative row.
The sign of the negative evanescent factor reverses under conjugation. -/
theorem cubicRow (u z D p r q v m : ℂ)
    (hp : u + Complex.I * (Complex.I * q + r) * D = 0)
    (hn : z = u - Complex.I * (-Complex.I * v + p) * D + Complex.I * m) :
    z = Complex.I * (m - (p + r + Complex.I * (q - v)) * D) := by
  linear_combination hn + hp

/-- If the imaginary row vanishes, the real row has the sign of X
for S positive. Here X is the sine term and Y the cosine term. -/
theorem detuningRow (S d X Y : ℝ) (h : S * Y + d * X = 0) :
    S * (S * X - d * Y) = (S ^ 2 + d ^ 2) * X := by
  linear_combination -d * h

end InverseScattering.ObliqueResonance
