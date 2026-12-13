module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Aperture energy and the displacement of a reflecting support

The first two lemmas work with squared norms and real pairings. The last
two use an orthonormal basis diagonalizing the positive shift on the common
tangent plane. The reference support derivative need not be diagonal in
that basis. This module only handles the algebraic steps.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- Completing the forward optical square, allowing an evaluation error.
Here F is the scattered mass, C the real pairing after a quarter turn,
and A the squared norm of the aperture density before scaling. -/
theorem aperture_optical {F A C s residual : ℝ} (h : F = 2 * s * C + residual) :
    F - 2 * s * C + s ^ 2 * A = s ^ 2 * A + residual := by
  rw [h]
  ring

/-- Domination also on the complement gives exact equality on every patch
when the reflected mass fills the optical bound. -/
theorem aperture_saturated {whole proj reflected localMass localPart : ℝ}
    (budget : whole ≤ proj) (cover : proj ≤ reflected)
    (inside : localPart ≤ localMass)
    (outside : reflected - localPart ≤ whole - localMass) :
    whole = proj ∧ reflected = proj ∧ localMass = localPart := by
  constructor
  · linarith
  constructor <;> linarith

/-- Along two supports on the same specular line, h = c t and
h' = -t c'. Thus the derivative of c h vanishes. -/
theorem aperture_support {h c t dh dc : ℝ} (line : h = c * t)
    (normal : dh = -t * dc) : dc * h + c * dh = 0 := by
  rw [line, normal]
  ring

/-- The derivative of the second support is the derivative of the
first plus t times diag(u,v). Only one diagonal entry of the second
matrix is needed to be nonnegative. The off-diagonal b is arbitrary. -/
theorem aperture_shift {a b c t u v : ℝ} (ha : 0 < a) (hu : 0 < u)
    (hv : 0 < v) (hc : 0 ≤ c + t * v)
    (area : (a + t * u) * (c + t * v) - b ^ 2 = a * c - b ^ 2) :
    t = 0 := by
  have h : t * (a * v + u * (c + t * v)) = 0 := by
    linarith only [area]
  exact (mul_eq_zero.mp h).resolve_right
    (ne_of_gt (add_pos_of_pos_of_nonneg (mul_pos ha hv) (mul_nonneg hu.le hc)))

end InverseScattering
