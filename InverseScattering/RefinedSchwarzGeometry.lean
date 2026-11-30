module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Algebraic geometry checks for the refined Schwarz continuation -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- Squared bilinear distance from a Schwarz-coordinate point to a real source.
The parameter `c` is the cosine of the relative azimuth. -/
@[expose] def refinedSchwarzDistanceSq (x y ρ z c : ℝ) : ℂ :=
  (((x - y) / 2 : ℝ) * Complex.I - (z : ℂ)) ^ 2 +
    (((x + y) / 2 : ℝ) : ℂ) ^ 2 + (ρ : ℂ) ^ 2 -
    (((x + y) * ρ * c : ℝ) : ℂ)

theorem refinedSchwarzDistanceSq_re (x y ρ z c : ℝ) :
    (refinedSchwarzDistanceSq x y ρ z c).re =
      x * y + ρ ^ 2 - (x + y) * ρ * c + z ^ 2 := by
  unfold refinedSchwarzDistanceSq
  simp only [pow_two, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.mul_re,
    Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    mul_zero, mul_one, zero_sub, sub_zero, add_zero]
  ring

theorem refinedSchwarzDistanceSq_re_lower {x y ρ z c : ℝ}
    (hxy : 0 ≤ x + y) (hρ : 0 ≤ ρ) (hc : c ≤ 1) :
    (x - ρ) * (y - ρ) + z ^ 2 ≤ (refinedSchwarzDistanceSq x y ρ z c).re := by
  rw [refinedSchwarzDistanceSq_re]
  have h := mul_le_mul_of_nonneg_left hc (mul_nonneg hxy hρ)
  nlinarith only [h]

theorem refinedSchwarzDistanceSq_im (x y ρ z c : ℝ) :
    (refinedSchwarzDistanceSq x y ρ z c).im = (y - x) * z := by
  unfold refinedSchwarzDistanceSq
  simp only [pow_two, Complex.sub_re, Complex.sub_im, Complex.add_im, Complex.mul_re,
    Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    mul_zero, mul_one, zero_mul, zero_sub, sub_zero, add_zero]
  ring

/-- Slit avoidance in the exterior quadrant requires only the equatorial
radius bound. Off the diagonal, a source away from the equator gives
a nonreal squared distance. -/
theorem refinedSchwarzDistanceSq_mem_slitPlane {R x y ρ z c : ℝ}
    (hR : 0 ≤ R) (hx : R < x) (hy : R < y)
    (hρ₀ : 0 ≤ ρ) (hρ : z = 0 → ρ ≤ R) (hc : c ≤ 1) :
    refinedSchwarzDistanceSq x y ρ z c ∈ Complex.slitPlane := by
  have hxy : 0 ≤ x + y := by linarith only [hR, hx, hy]
  have hLower := refinedSchwarzDistanceSq_re_lower hxy hρ₀ hc (z := z)
  rw [Complex.mem_slitPlane_iff]
  by_cases hz : z = 0
  · left
    have hm := mul_pos (sub_pos.mpr ((hρ hz).trans_lt hx)) (sub_pos.mpr ((hρ hz).trans_lt hy))
    exact (add_pos_of_pos_of_nonneg hm (sq_nonneg z)).trans_le hLower
  by_cases hEq : x = y
  · subst x
    left
    rw [← pow_two] at hLower
    exact (add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hz)).trans_le hLower
  · right
    rw [refinedSchwarzDistanceSq_im]
    exact mul_ne_zero (sub_ne_zero.mpr (Ne.symm hEq)) hz

/-- In the mixed-sign case the positive factor is strictly below eight,
while the negative factor has magnitude at most `z² / 8`. -/
private theorem refinedSchwarz_mixed_lower {R x y ρ z : ℝ}
    (hx : x < R + 8) (hy : R < y) (hρ : ρ ≤ R + z ^ 2 / 8)
    (hz : z ≠ 0) (hpx : 0 ≤ x - ρ) (hny : y - ρ < 0) :
    -z ^ 2 < (x - ρ) * (y - ρ) := by
  have hbound : x - ρ < 8 := by linarith only [hx, hy, hny]
  have hlow : -(z ^ 2 / 8) ≤ y - ρ := by linarith only [hy, hρ]
  have hp := mul_le_mul_of_nonneg_left hlow hpx
  have hpos : 0 < z ^ 2 / 8 := div_pos (sq_pos_of_ne_zero hz) (by norm_num)
  have hn := mul_lt_mul_of_pos_right hbound hpos
  nlinarith only [hp, hn]

theorem refinedSchwarz_product_add_sq_pos {R x y ρ z : ℝ}
    (hx : R < x) (hy : R < y) (hX : x < R + 8) (hY : y < R + 8)
    (hρ : ρ ≤ R + z ^ 2 / 8) :
    0 < (x - ρ) * (y - ρ) + z ^ 2 := by
  by_cases hz : z = 0
  · have hρR : ρ ≤ R := by simpa [hz] using hρ
    simpa [hz] using mul_pos (sub_pos.mpr (hρR.trans_lt hx)) (sub_pos.mpr (hρR.trans_lt hy))
  have hzsq := sq_pos_of_ne_zero hz
  by_cases hxρ : 0 ≤ x - ρ <;> by_cases hyρ : 0 ≤ y - ρ
  · exact add_pos_of_nonneg_of_pos (mul_nonneg hxρ hyρ) hzsq
  · have h := refinedSchwarz_mixed_lower hX hy hρ hz hxρ (lt_of_not_ge hyρ)
    linarith only [h]
  · have h := refinedSchwarz_mixed_lower hY hx hρ hz hyρ (lt_of_not_ge hxρ)
    rw [mul_comm (y - ρ) (x - ρ)] at h
    linarith only [h]
  · exact add_pos_of_nonneg_of_pos
      (mul_nonneg_of_nonpos_of_nonpos (le_of_not_ge hxρ) (le_of_not_ge hyρ)) hzsq

theorem refinedSchwarzDistanceSq_re_pos {R x y ρ z c : ℝ}
    (hR : 0 ≤ R) (hx : R < x) (hy : R < y) (hX : x < R + 8) (hY : y < R + 8)
    (hρ₀ : 0 ≤ ρ) (hρ : ρ ≤ R + z ^ 2 / 8) (hc : c ≤ 1) :
    0 < (refinedSchwarzDistanceSq x y ρ z c).re := by
  exact (refinedSchwarz_product_add_sq_pos hx hy hX hY hρ).trans_le
    (refinedSchwarzDistanceSq_re_lower (by linarith only [hR, hx, hy]) hρ₀ hc)

/-- First derivative formulas for the parametrization `(r(t)/t, r(t)*t)`. -/
theorem hasDerivAt_refinedSchwarz_coordinates {r : ℝ → ℝ} {p t : ℝ}
    (hr : HasDerivAt r p t) (ht : t ≠ 0) :
    HasDerivAt (fun τ => r τ / τ) ((p * t - r t) / t ^ 2) t ∧
      HasDerivAt (fun τ => r τ * τ) (p * t + r t) t := by
  constructor
  · simpa using hr.fun_div (hasDerivAt_id t) ht
  · have hmul := hr.mul (hasDerivAt_id t)
    have hfun : r * (id : ℝ → ℝ) = (fun τ : ℝ => r τ * τ) := by
      funext τ
      rfl
    rw [hfun] at hmul
    simpa only [id_eq, mul_one] using hmul

/-- At a common radius, independent radial derivatives are equivalent to
different graph slopes if both horizontal derivatives are nonzero. -/
theorem refinedSchwarz_slope_ne_iff {r t p q : ℝ}
    (hr : 0 < r) (ht : 0 < t)
    (hp : (p * t - r) / t ^ 2 ≠ 0) (hq : (q * t - r) / t ^ 2 ≠ 0) :
    (p * t + r) / ((p * t - r) / t ^ 2) ≠ (q * t + r) / ((q * t - r) / t ^ 2) ↔ p ≠ q := by
  have hdet : (p * t + r) * ((q * t - r) / t ^ 2) -
      (q * t + r) * ((p * t - r) / t ^ 2) = (2 * r / t) * (q - p) := by
    field_simp [ht.ne']
    ring
  constructor
  · intro h he
    exact h (by rw [he])
  · intro h he
    have hcross := (div_eq_div_iff hp hq).1 he
    have hz : (2 * r / t) * (q - p) = 0 := by rw [← hdet, hcross, sub_self]
    have hcoef : 2 * r / t ≠ 0 := by positivity
    exact h (sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hcoef)).symm

/-- Since the characteristic coordinates are `(i*x, -i*y)`, their slopes
have the opposite sign from the real graph slopes. The ratio of two
distinct positive graph slopes cannot be a root of unity. -/
theorem refinedSchwarz_characteristic_ratio_pow_ne_one {u v : ℝ} {m : ℕ}
    (hu : 0 < u) (hv : 0 < v) (hne : u ≠ v) (hm : 0 < m) :
    ((-(u : ℂ)) / (-(v : ℂ))) ^ m ≠ 1 := by
  intro h
  have hnorm := congrArg norm h
  simp only [norm_pow, norm_div, norm_neg, Complex.norm_real, Real.norm_eq_abs,
    abs_of_pos hu, abs_of_pos hv, norm_one] at hnorm
  have hdiv := (pow_left_inj₀ (div_nonneg hu.le hv.le) zero_le_one hm.ne').1
    (by simpa only [one_pow] using hnorm)
  exact hne (by simpa only [one_mul] using (div_eq_iff hv.ne').1 hdiv)

end InverseScattering
