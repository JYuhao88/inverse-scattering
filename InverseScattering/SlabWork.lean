module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Outgoing work on a slab and projected distance jets

Scalar steps in the tangential Fourier and concentration arguments.
The differential identities, Sobolev estimates and limiting arguments are
analytic inputs, outside the scope of this module.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Rotating the propagating work retains control uniformly as the vertical
wave number goes to zero. No division by the wave number is needed. -/
theorem slabWork_rotated {a D β E N B : ℝ} (ha : 0 ≤ a) (hD : 0 ≤ D)
    (hb : 0 ≤ β) (hb' : β ≤ 1) (he : 0 ≤ E) (ht : 0 ≤ B)
    (hi : N ≤ a * E + D * B) :
    (1 - a) * E + β * B ≤ E - β ^ 2 * N + (D + 1) * (β * B) := by
  have hsq : β ^ 2 ≤ β := by nlinarith only [mul_nonneg hb (sub_nonneg.mpr hb')]
  have h1 := mul_le_mul_of_nonneg_right (hsq.trans hb') (mul_nonneg ha he)
  have h2 := mul_le_mul_of_nonneg_right hsq (mul_nonneg hD ht)
  have h3 := mul_le_mul_of_nonneg_left hi (sq_nonneg β)
  linarith only [h1, h2, h3]

/-- A positive vertical gap gives contraction of the inner mass under a
cutoff. A material fraction of the outer mass must lie in the collar. -/
theorem slabWork_collar {gap cost inner outer : ℝ} (hg : 0 < gap)
    (hc : cost ≤ gap) (hm : inner ≤ outer)
    (h : gap * inner ≤ cost * (outer - inner)) : 2 * inner ≤ outer := by
  have h' := h.trans (mul_le_mul_of_nonneg_right hc (sub_nonneg.mpr hm))
  exact le_of_mul_le_mul_left (by linarith only [h']) hg

/-- For a nonflat source, an observation with prescribed first two
distance derivatives lies on an explicit projected line. -/
theorem slabWork_jet {u v r κ a b : ℝ}
    (hu : u = -a * r) (hv : b * r = 1 - a ^ 2 - κ * v) :
    b * u - a * κ * v = -a * (1 - a ^ 2) := by
  rw [hu]
  linarith only [congrArg (fun t : ℝ => a * t) hv]

/-- The simultaneous zero of curvature and second derivative forces
axial alignment, including the zero coefficient case of the line test. -/
theorem slabWork_axial {u v z r a : ℝ} (hu : u = -a * r)
    (hr : r ^ 2 = u ^ 2 + v ^ 2 + z ^ 2) (ha : 1 - a ^ 2 = 0) :
    v = 0 ∧ z = 0 := by
  have h : v ^ 2 + z ^ 2 = 0 := by
    rw [hu, mul_pow, neg_sq] at hr
    linarith only [hr, congrArg (fun t : ℝ => t * r ^ 2) ha]
  constructor <;> nlinarith [sq_nonneg v, sq_nonneg z]

end InverseScattering
