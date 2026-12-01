module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Angular moments in the double Abel transform -/

public section

open Real MeasureTheory

namespace InverseScattering

/-- After the arcsine substitution, the even angular moment cancels the
factorial of the hyperbolic-cosine coefficient in the chord kernel. -/
theorem polarAxis_angular_abel_coefficient (n : ℕ) :
    (∫ θ in (0 : ℝ)..π, sin θ ^ (2 * n)) /
        (π * ((2 * n).factorial : ℝ)) =
      1 / ((4 : ℝ) ^ n * (n.factorial : ℝ) ^ 2) := by
  suffices moment :
      (∫ θ in (0 : ℝ)..π, sin θ ^ (2 * n)) =
        π * ((2 * n).factorial : ℝ) / (4 ^ n * (n.factorial : ℝ) ^ 2) by
    rw [moment]
    field_simp [Real.pi_ne_zero]
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ, integral_sin_pow, ih]
    simp only [sin_zero, sin_pi, zero_pow (Nat.succ_ne_zero _), zero_mul, sub_self,
      zero_div, zero_add, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ,
      pow_succ (4 : ℝ)]
    push_cast
    field_simp
    ring

end InverseScattering
