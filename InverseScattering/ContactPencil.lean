module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Coefficient identities for a moving pencil of contact quadrics

The fixed parameter in a base derivative is the ambient point Z. This
distinction matters when recovering the constant of integration. The
geometric hypotheses and the divisibility argument remain paper inputs. -/

public section
set_option autoImplicit false

namespace InverseScattering

/-- The angular quartic is a quadratic in the square of the half-angle
parameter. Its discriminant cannot vanish at a nonscalar invertible point. -/
theorem contact_pencil_discriminant {m n : ℝ} (hm : m ≠ 0) (hne : m ≠ n) :
    (4 * m - 2 * n) ^ 2 - 4 * n * n ≠ 0 := by
  rw [show (4 * m - 2 * n) ^ 2 - 4 * n * n = 16 * m * (m - n) by ring]
  exact mul_ne_zero (mul_ne_zero (by norm_num) hm) (sub_ne_zero.mpr hne)

/-- Testing an affine one-form against the two independent linear
components of dQ leaves a single scalar multiplier. The coordinate
variables s,t are chosen to equal those two components. -/
theorem contact_pencil_common_multiple {a b c d e f g h : ℝ}
    (hpoly : ∀ s t r : ℝ,
      (a * s + b * t + c * r + d) * t = (e * s + f * t + g * r + h) * s) :
    b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 ∧ g = 0 ∧ h = 0 ∧ a = f := by
  have i := hpoly 1 0 0
  have j := hpoly (-1) 0 0
  have k := hpoly 0 1 0
  have l := hpoly 0 (-1) 0
  have p := hpoly 1 0 1
  have q := hpoly 0 1 1
  have u := hpoly 1 1 0
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- Vanishing of the base derivative of the integrated equation, after
using the first-order identities supplied by the geometric pencil. -/
theorem contact_pencil_constant {j B' K K' H' Q Q' : ℝ}
    (hb : B' = H' * Q + K * Q') (hk : K' = H' + j * Q') :
    B' - (K' * Q + K * Q') + j * Q * Q' = 0 := by
  rw [hb, hk]
  ring

/-- Write Q=s+r, where s=Z·Z is fixed during base differentiation and
r is affine in Z. The fixed part of K includes the quadratic term -j*s.
This determines the sign of the final quartic term. -/
theorem contact_pencil_quartic (B H j s r k : ℝ) :
    B - H * (s + r) - j * (s + r) ^ 2 / 2 - (-j * s + k) * (s + r) =
    j * s ^ 2 / 2 - k * s + (B - H * (s + r) - j * r ^ 2 / 2 - k * r) := by
  ring

end InverseScattering
