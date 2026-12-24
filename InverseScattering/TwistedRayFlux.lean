module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Algebra in the outgoing two-source flux for a twisting field of straight
lines. The geometric and PDE hypotheses are supplied in twist-1338.md. -/

public section
open scoped ComplexConjugate
set_option autoImplicit false

namespace InverseScattering.TwistedRayFlux

/-- Both tangential traces use the same complex derivative A+iT. -/
theorem twist (A T : ℝ) (B : ℂ) :
    (((A : ℂ) + Complex.I * (T : ℂ)) * (B + conj B)).re =
      2 * A * B.re := by
  simp [Complex.mul_re]
  ring

/-- Curvature contribution after the twist cancellation. -/
theorem curvature (z b q : ℂ) (hb : (1-q*z)*b = 1) :
    (1-z)*b - (1+q*z^2)*b^2 = -(1+q)*z*b^2 := by
  calc
    _ = (1-z)*b*((1-q*z)*b) - (1+q*z^2)*b^2 := by rw [hb, mul_one]
    _ = _ := by ring

/-- Differential inequality for the angle gap along any source ray.
Here s is the threshold (Q-1)/(Q+1) and t is its ray derivative. -/
theorem angle (a c s t : ℝ) (ht : t ≤ (1-s)*a*(1+c)) :
    -a*(1+c)*(c-s) ≤ a*(1-c^2) - t := by
  linarith only [ht]

/-- Dissipation for each pair of consecutive moments. -/
theorem adjacent (a h l x y : ℝ) (hh : 0 ≤ h) (hu : h ≤ 2*a)
    (hl : l^2 ≤ (2*a-h)*h) :
    -(2*a-h)*x^2 + 2*l*x*y - h*y^2 ≤ 0 := by
  rcases hh.eq_or_lt with he|hp
  · subst h
    have hz : l = 0 := by nlinarith only [hl]
    subst l
    linarith only [mul_nonneg hu (sq_nonneg x)]
  · apply le_of_mul_le_mul_left _ hp
    linarith only [sq_nonneg (l*x-h*y),
      mul_le_mul_of_nonneg_right hl (sq_nonneg x)]

/-- At a point of the explicit congruence, D = r^2 + a^2 cos^2 θ and
E = r^2+a^2. Here g is the squared norm of the gradient of r. -/
theorem weight (r D E g : ℝ) (h : D*g = E) :
    D*(2*r)^2*g - 2*r*(2*r)*E = 0 := by
  calc
    _ = 4*r^2*(D*g-E) := by ring
    _ = 0 := by rw [h, sub_self, mul_zero]

end InverseScattering.TwistedRayFlux
