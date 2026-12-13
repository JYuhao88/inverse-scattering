module

public import InverseScattering.RadiationSkew
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The transverse quadratic pencil and its relation to radiation skew

Here C is the directional radiation energy minus the incident angular
second moment. All integral identities are hypotheses. The algebra uses
the same real phase pair for every direction on the two walls.
-/

public section
set_option autoImplicit false
open scoped InnerProductSpace
namespace InverseScattering

/-- Completing the polarized second moment without dividing by intensity. -/
theorem transverse_complete (t xb xc yb yc mb mc C : ℝ)
    (h : C = t * (xb * xc + yb * yc) - (mb * xc + mc * xb)) :
    t * C + mb * mc = (mb - t * xb) * (mc - t * xc) + t ^ 2 * yb * yc := by
  rw [h]
  ring

/-- Each two-direction Gram determinant is the square of the corresponding
alternating datum up to the explicit intensity and wavenumber factors. -/
theorem transverse_minor (t a b c d k h : ℝ)
    (hs : h = k ^ 3 * (c * b - d * a)) :
    k ^ 6 * ((a * a + t ^ 2 * c * c) * (b * b + t ^ 2 * d * d) -
      (a * b + t ^ 2 * c * d) ^ 2) = t ^ 2 * h ^ 2 := by
  rw [hs]
  ring

/-- A transverse restriction in the physical basis is zero or indefinite. -/
theorem transverse_trace (x y m t a b c : ℝ)
    (he : a + c = t * (x ^ 2 + y ^ 2) - 2 * m * x)
    (hx : x = 0) (hy : y = 0) :
    a * c - b ^ 2 < 0 ∨ (a = 0 ∧ b = 0 ∧ c = 0) := by
  subst x y
  have hc : c = -a := by linarith
  rw [hc]
  by_cases ha : a = 0
  · by_cases hb : b = 0
    · right
      simp [ha, hb]
    · left
      nlinarith [sq_pos_of_ne_zero hb]
  · left
    nlinarith [sq_pos_of_ne_zero ha, sq_nonneg b]

/-- Strict positivity on the real modes suffices even for a complex
direction whenever the test vector is real and transverse to both parts. -/
theorem transverse_obstruction {V : Type*} [Zero V] (Q : V → ℝ)
    (u v : V) (hu : u ≠ 0) (hv : v ≠ 0)
    (hp : ∀ f, f ≠ 0 → 0 < Q f)
    (x y m t : ℝ) (hx : x = 0) (hy : y = 0)
    (he : Q u + Q v = t * (x ^ 2 + y ^ 2) - 2 * m * x) : False := by
  subst x y
  linarith only [he, hp u hu, hp v hv]

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Vanishing of every real principal minor detects reality of the
stable direction. The two physical Gram identities are inputs. -/
theorem transverse_real_iff (H U : E → E → ℝ) (X Y M : E) (k t δ : ℝ)
    (hk : 0 < k) (ht : 0 < t) (hd : δ ≠ 0) (hm : ‖M‖ ≤ t)
    (ho : ⟪Y, X⟫_ℝ = 0) (hn : ‖X‖ ^ 2 = 1 + ‖Y‖ ^ 2)
    (he : ∀ b c, δ * H b c = k ^ 3 *
      (⟪Y, b⟫_ℝ * ⟪M - t • X, c⟫_ℝ - ⟪Y, c⟫_ℝ * ⟪M - t • X, b⟫_ℝ))
    (hg : ∀ b c, U b c = ⟪M - t • X, b⟫_ℝ * ⟪M - t • X, c⟫_ℝ +
      t ^ 2 * ⟪Y, b⟫_ℝ * ⟪Y, c⟫_ℝ) :
    (∀ b c, U b b * U c c - U b c ^ 2 = 0) ↔ Y = 0 := by
  have hminor (b c : E) :
      k ^ 6 * (U b b * U c c - U b c ^ 2) = t ^ 2 * (δ * H b c) ^ 2 := by
    rw [hg, hg c c, hg b c]
    exact transverse_minor t _ _ _ _ k _ (he b c)
  rw [← radiation_skew_zero_iff H X Y M k t δ hk ht hd hm ho hn he]
  constructor
  · intro hu b c
    have h := hminor b c
    rw [hu, mul_zero] at h
    by_contra hh
    have hne : t ^ 2 * (δ * H b c) ^ 2 ≠ 0 :=
      mul_ne_zero (pow_ne_zero _ ht.ne') (pow_ne_zero _ (mul_ne_zero hd hh))
    exact hne h.symm
  · intro hh b c
    have h := hminor b c
    rw [hh, mul_zero, zero_pow (by decide : 2 ≠ 0), mul_zero] at h
    exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hk.ne')

end InverseScattering
