module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Alternating radiation tests for the two-mode plane

The input to the detector is the bilinear far-field identity. This file
checks its polarization, an oriented lower bound, and the exact zero
criterion without division by either a directional or a spectral gap.
-/

public section
set_option autoImplicit false
open scoped InnerProductSpace
namespace InverseScattering

/-- Polarization of a real symmetric radiation pairing. The off-diagonal
entries of the mixed translation block need not be equal. -/
theorem radiation_frame_im (a b : ℂ) (r s t u : ℝ) :
    ((star a * a * (r : ℂ) + star a * b * (s : ℂ) +
      star b * a * (t : ℂ) + star b * b * (u : ℂ))).im =
      (a.re * b.im - b.re * a.im) * (s - t) := by
  simp only [Complex.mul_im, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im]
  ring

/-- Imaginary part in an ordered pair of real translation directions. -/
theorem radiation_multiplier_im (k u v y z : ℝ) (A : ℂ) :
    (star (Complex.I * k * ((u : ℂ) - Complex.I * y) * A) *
      (Complex.I * k * ((v : ℂ) - Complex.I * z) * A)).im =
      k ^ 2 * (y * v - u * z) * (A.re ^ 2 + A.im ^ 2) := by
  simp only [Complex.star_def, Complex.conj_re, Complex.conj_im,
    Complex.mul_im, Complex.mul_re, Complex.sub_im, Complex.sub_re,
    Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im]
  ring

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Evaluate on (Y,X). The estimate is oriented and works for either
ordering of the real mode basis, with the corresponding signed δ. -/
theorem radiation_skew_lower (H : E → E → ℝ) (X Y M : E) (k t δ : ℝ)
    (hk : 0 < k) (hm : ‖M‖ ≤ t) (ho : ⟪Y, X⟫_ℝ = 0)
    (he : ∀ b c, δ * H b c = k ^ 3 *
      (⟪Y, b⟫_ℝ * ⟪M - t • X, c⟫_ℝ - ⟪Y, c⟫_ℝ * ⟪M - t • X, b⟫_ℝ)) :
    k ^ 3 * ‖Y‖ ^ 2 * t * ‖X‖ * (‖X‖ - 1) ≤ -(δ * H Y X) := by
  have hmx := (le_abs_self ⟪M, X⟫_ℝ).trans ((abs_real_inner_le_norm M X).trans
    (mul_le_mul_of_nonneg_right hm (norm_nonneg X)))
  rw [he, ho, zero_mul, sub_zero, real_inner_self_eq_norm_sq, inner_sub_left,
    real_inner_smul_left, real_inner_self_eq_norm_sq]
  linarith only [mul_le_mul_of_nonneg_left hmx (by positivity : 0 ≤ k ^ 3 * ‖Y‖ ^ 2)]

/-- A real-axis test on the full two-mode plane. -/
theorem radiation_skew_zero_iff (H : E → E → ℝ) (X Y M : E) (k t δ : ℝ)
    (hk : 0 < k) (ht : 0 < t) (hd : δ ≠ 0) (hm : ‖M‖ ≤ t)
    (ho : ⟪Y, X⟫_ℝ = 0) (hn : ‖X‖ ^ 2 = 1 + ‖Y‖ ^ 2)
    (he : ∀ b c, δ * H b c = k ^ 3 *
      (⟪Y, b⟫_ℝ * ⟪M - t • X, c⟫_ℝ - ⟪Y, c⟫_ℝ * ⟪M - t • X, b⟫_ℝ)) :
    (∀ b c, H b c = 0) ↔ Y = 0 := by
  constructor
  · intro h
    by_contra hy
    have hy' := norm_pos_iff.mpr hy
    have hx : 1 < ‖X‖ := by
      by_contra! hx'
      nlinarith only [hn, mul_nonneg (sub_nonneg.mpr hx') (norm_nonneg X),
        sq_pos_of_pos hy']
    have hx' : 0 < ‖X‖ := zero_lt_one.trans hx
    have hp := sub_pos.mpr hx
    have hlt : 0 < k ^ 3 * ‖Y‖ ^ 2 * t * ‖X‖ * (‖X‖ - 1) := by positivity
    have hle := radiation_skew_lower H X Y M k t δ hk hm ho he
    rw [h, mul_zero, neg_zero] at hle
    exact (not_lt_of_ge hle) hlt
  · rintro rfl b c
    have h := he b c
    simp only [inner_zero_left, zero_mul, sub_zero, mul_zero] at h
    exact (mul_eq_zero.mp h).resolve_left hd

/-- In the change of sign of the commutator, the curvature terms and
the two purely imaginary phase derivatives do not contribute. -/
theorem radiation_motion_bracket (δ Ω bracket pair : ℝ)
    (hv : pair = -2 * δ * Ω) (hb : pair = bracket / 2) :
    δ * Ω = -(bracket / 4) := by
  linarith

end InverseScattering
