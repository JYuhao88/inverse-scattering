module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Algebra of the extreme azimuthal equation

The hypotheses here are scalar identities after extraction of a single
Fourier mode and of successive radial coefficients. No PDE, continuation
or convergence claim is made by these lemmas.
-/

public section
set_option autoImplicit false
namespace InverseScattering.MeridianSymbol

/-- Compare a unit direction and its negative after cancelling the common
homogeneity sign. The zeroth order coefficient includes the angular term. -/
theorem separate (s c P Q H K : ℂ) (hk : K ≠ 0)
    (hp : K * (s * P + c * Q) + H = 0)
    (hm : -(K * (s * P + c * Q)) + H = 0) :
    s * P + c * Q = 0 ∧ H = 0 := by
  have hz : H = 0 := by linear_combination hp / 2 + hm / 2
  rw [hz, add_zero] at hp
  exact ⟨(mul_eq_zero.mp hp).resolve_left hk, hz⟩

/-- A nonzero tangential principal vector has a nonzero angular symbol. -/
theorem nonzero (s c P Q : ℂ) (hc : s ^ 2 + c ^ 2 = 1)
    (hr : s * P + c * Q = 0) (hne : P ≠ 0 ∨ Q ≠ 0) :
    c * P - s * Q ≠ 0 := by
  intro ht
  have hp : P = 0 := by linear_combination s * hr + c * ht - P * hc
  have hq : Q = 0 := by linear_combination c * hr - s * ht - Q * hc
  rcases hne with h | h
  · exact h hp
  · exact h hq

/-- In the next coefficient the unknown second far-field term drops out. -/
theorem next_coefficient (s c P Q H K P₁ Q₁ H₁ A B D : ℂ)
    (hr : s * P + c * Q = 0) (hh : H = 0)
    (hn : P * (s * (K * B - A) + c * D) + Q * (c * (K * B - A) - s * D)
        + H * B + K * s * P₁ * A + K * c * Q₁ * A + H₁ * A = 0) :
    (c * P - s * Q) * D + (K * (s * P₁ + c * Q₁) + H₁) * A = 0 := by
  linear_combination hn - (K * B - A) * hr - B * hh

/-- The separated equations do not force the axial component Q to vanish. -/
theorem angular_example (s c K : ℂ) :
    s * (s * c) + c * (-(s ^ 2)) = 0 ∧
    -K * (-(s ^ 2)) + -(K * s ^ 2) = 0 := by
  constructor <;> ring

end InverseScattering.MeridianSymbol
