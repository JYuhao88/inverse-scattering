module

public import Mathlib.Analysis.Complex.Norm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The sharp characteristic source radius on a complex radial meridian -/

public section

set_option autoImplicit false

namespace InverseScattering

private theorem normSq_ge_characteristic_circle
    {u₁ u₂ v₁ v₂ w₁ w₂ w₃ : ℝ}
    (hOrth : w₁ * v₁ + w₂ * v₂ = 0)
    (hLen : w₁ ^ 2 + w₂ ^ 2 + w₃ ^ 2 = v₁ ^ 2 + v₂ ^ 2)
    (hDet : 0 ≤ u₁ * v₂ - u₂ * v₁) :
    u₁ ^ 2 + u₂ ^ 2 + v₁ ^ 2 + v₂ ^ 2 - 2 * (u₁ * v₂ - u₂ * v₁) ≤
      (u₁ + w₁) ^ 2 + (u₂ + w₂) ^ 2 + w₃ ^ 2 := by
  have hDot : -(u₁ * v₂ - u₂ * v₁) ≤ u₁ * w₁ + u₂ * w₂ := by
    by_cases hV : 0 < v₁ ^ 2 + v₂ ^ 2
    · have hCross : -(v₁ ^ 2 + v₂ ^ 2) ≤ w₁ * v₂ - w₂ * v₁ := by
        nlinarith only [hLen, sq_nonneg (w₁ + v₂), sq_nonneg (w₂ - v₁), sq_nonneg w₃]
      have hIdentity :
          (u₁ * w₁ + u₂ * w₂) * (v₁ ^ 2 + v₂ ^ 2) =
            (u₁ * v₂ - u₂ * v₁) * (w₁ * v₂ - w₂ * v₁) := by
        calc
          _ = (u₁ * v₂ - u₂ * v₁) * (w₁ * v₂ - w₂ * v₁) +
                (u₁ * v₁ + u₂ * v₂) * (w₁ * v₁ + w₂ * v₂) := by ring
          _ = _ := by rw [hOrth, mul_zero, add_zero]
      apply le_of_mul_le_mul_right _ hV
      rw [hIdentity, neg_mul, ← mul_neg]
      exact mul_le_mul_of_nonneg_left hCross hDet
    · have hOne : w₁ = 0 := (pow_eq_zero_iff (by decide : (2 : ℕ) ≠ 0)).mp
        (le_antisymm (by linarith [sq_nonneg w₂, sq_nonneg w₃]) (sq_nonneg w₁))
      have hTwo : w₂ = 0 := (pow_eq_zero_iff (by decide : (2 : ℕ) ≠ 0)).mp
        (le_antisymm (by linarith [sq_nonneg w₁, sq_nonneg w₃]) (sq_nonneg w₂))
      simpa only [hOne, hTwo, mul_zero, add_zero, neg_nonpos] using hDet
  nlinarith only [hDot, hLen]

/-- Complex bilinear squared distance from \((rC,irS,0)\) to the real
source \((x,y,z)\) in an orthonormal frame. -/
@[expose] def radialMeridianSquaredDistance (r : ℂ) (C S x y z : ℝ) : ℂ :=
  (r * (C : ℂ) - (x : ℂ)) ^ 2 +
    (r * (S : ℂ) * Complex.I - (y : ℂ)) ^ 2 + (z : ℂ) ^ 2

/-- Every real characteristic source on a complex radial meridian is at
least \(\lVert r\rVert |C-S|\) from its center. -/
theorem radialMeridian_normSq_le_of_squaredDistance_eq_zero
    {r : ℂ} {C S x y z : ℝ} (hC : 0 ≤ C) (hS : 0 ≤ S)
    (hZero : radialMeridianSquaredDistance r C S x y z = 0) :
    ‖r‖ ^ 2 * (C - S) ^ 2 ≤ x ^ 2 + y ^ 2 + z ^ 2 := by
  have hLen : (x - r.re * C) ^ 2 + (y + r.im * S) ^ 2 + z ^ 2 =
      (r.im * C) ^ 2 + (r.re * S) ^ 2 := by
    have hRe := congrArg Complex.re hZero
    simp only [radialMeridianSquaredDistance, pow_two, Complex.add_re,
      Complex.mul_re, Complex.mul_im, Complex.sub_re, Complex.sub_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.zero_re, mul_zero, mul_one,
      sub_zero, zero_add, add_zero] at hRe
    linarith only [hRe]
  have hOrth : (x - r.re * C) * (r.im * C) + (y + r.im * S) * (r.re * S) = 0 := by
    have hIm := congrArg Complex.im hZero
    simp only [radialMeridianSquaredDistance, pow_two, Complex.add_im,
      Complex.mul_re, Complex.mul_im, Complex.sub_re, Complex.sub_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.zero_im, mul_zero, mul_one,
      sub_zero, zero_mul, zero_add, add_zero] at hIm
    linarith only [hIm]
  have hDet : 0 ≤ (r.re * C) * (r.re * S) - (-(r.im * S)) * (r.im * C) := by
    have hIdentity :
        (r.re * C) * (r.re * S) - (-(r.im * S)) * (r.im * C) =
          (r.re ^ 2 + r.im ^ 2) * C * S := by ring
    rw [hIdentity]
    positivity
  have hBound :=
    normSq_ge_characteristic_circle (u₁ := r.re * C) (u₂ := -(r.im * S)) hOrth hLen hDet
  rw [Complex.sq_norm, Complex.normSq_apply]
  nlinarith only [hBound]

/-- The displayed real source attains the characteristic radius. -/
theorem radialMeridian_closestSource_squaredDistance_eq_zero
    (r : ℂ) (C S : ℝ) :
    radialMeridianSquaredDistance r C S (r.re * (C - S)) (r.im * (C - S)) 0 = 0 := by
  apply Complex.ext
  · simp only [radialMeridianSquaredDistance, pow_two, Complex.add_re, Complex.mul_re,
      Complex.mul_im, Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.zero_re]
    ring
  · simp only [radialMeridianSquaredDistance, pow_two, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.zero_im]
    ring

/-- A closed centered ball in the source variables meets the characteristic
circle exactly at or above the sharp radius. -/
theorem radialMeridian_exists_source_iff
    {r : ℂ} {C S ρ : ℝ} (hC : 0 ≤ C) (hS : 0 ≤ S) :
    (∃ x y z : ℝ, x ^ 2 + y ^ 2 + z ^ 2 ≤ ρ ^ 2 ∧
      radialMeridianSquaredDistance r C S x y z = 0) ↔
    ‖r‖ ^ 2 * (C - S) ^ 2 ≤ ρ ^ 2 := by
  constructor
  · rintro ⟨x, y, z, hBall, hZero⟩
    exact (radialMeridian_normSq_le_of_squaredDistance_eq_zero hC hS hZero).trans hBall
  · intro hRadius
    refine ⟨r.re * (C - S), r.im * (C - S), 0, ?_,
      radialMeridian_closestSource_squaredDistance_eq_zero r C S⟩
    rw [Complex.sq_norm, Complex.normSq_apply] at hRadius
    nlinarith only [hRadius]

/-- On a Laurent meridian at modulus \(s \ge 1\), a source strictly below
the radius \(\lVert r\rVert/s\) cannot be characteristic. -/
theorem radialMeridian_squaredDistance_ne_zero_of_source_normSq_lt
    {r : ℂ} {s x y z : ℝ} (hs : 1 ≤ s)
    (hSource : x ^ 2 + y ^ 2 + z ^ 2 < ‖r‖ ^ 2 / s ^ 2) :
    radialMeridianSquaredDistance r ((s + s⁻¹) / 2) ((s - s⁻¹) / 2) x y z ≠ 0 := by
  have hsPos : 0 < s := zero_lt_one.trans_le hs
  have hC : 0 ≤ (s + s⁻¹) / 2 := by positivity
  have hS : 0 ≤ (s - s⁻¹) / 2 :=
    div_nonneg (sub_nonneg.mpr ((inv_le_one_of_one_le₀ hs).trans hs)) (by positivity)
  intro hZero
  have h := radialMeridian_normSq_le_of_squaredDistance_eq_zero hC hS hZero
  have hDiff : (s + s⁻¹) / 2 - (s - s⁻¹) / 2 = s⁻¹ := by ring
  rw [hDiff, inv_pow, ← div_eq_mul_inv] at h
  exact hSource.not_ge h

end InverseScattering
