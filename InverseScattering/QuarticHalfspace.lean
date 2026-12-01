module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Clearance for the half-space continuation of a quartic wall -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The highest point of the real characteristic circle on the quartic stem is strictly
below the comparison source half-space. -/
theorem quarticHalfspace_stem_height_lt {r f B : ℝ} (hr : 0 < r) (hB : 0 ≤ B)
    (hf : f < 0) (hfr : -f < r ^ 2) (hsq : B ^ 2 = f ^ 2 - r ^ 2) :
    f + B < -(1 / 2 : ℝ) := by
  have hBf : B < -f := (sq_lt_sq₀ hB (by linarith only [hf])).mp (by
    rw [neg_sq, hsq]
    linarith only [sq_pos_of_pos hr])
  have hden : 0 < -f + B := by linarith only [hf, hB]
  have hfact : (f + B) * (-f + B) = -(r ^ 2) := by nlinarith only [hsq]
  apply (mul_lt_mul_iff_left₀ hden).mp
  rw [hfact]
  linarith only [hBf, hfr]

/-- A source height in the closed comparison half-space is beyond the characteristic
circle even when the source lies on the limiting plane. -/
theorem quarticHalfspace_stem_source_clearance {r f B y : ℝ}
    (hr : 0 < r) (hB : 0 ≤ B) (hf : f < 0) (hfr : -f < r ^ 2)
    (hsq : B ^ 2 = f ^ 2 - r ^ 2) (hy : -(1 / 2 : ℝ) ≤ y) :
    B ^ 2 < (y - f) ^ 2 := by
  have hheight := quarticHalfspace_stem_height_lt hr hB hf hfr hsq
  have hgap : B < y - f := by linarith only [hheight, hy]
  exact (sq_lt_sq₀ hB (hB.trans hgap.le)).mpr hgap

/-- The inverse-distance correction protects the principal part of the sector radicand
even when the coefficient `A` is on the boundary of the right half-plane. -/
theorem quarticHalfspace_sector_main_lower {z A : ℂ} (hz : 4 ≤ ‖z‖)
    (hsector : ‖z‖ / 2 ≤ z.re) (hA : 0 ≤ A.re) :
    ‖z‖ / 8 ≤ ‖(z ^ 2 - z) * (A + 1 / (z - 1))‖ := by
  let w := z - 1
  have hwre : ‖z‖ / 4 ≤ w.re := by
    dsimp only [w]
    rw [Complex.sub_re, Complex.one_re]
    linarith only [hz, hsector]
  have hw : 0 < ‖w‖ := by linarith only [hz, hwre, Complex.re_le_norm w]
  have hw_upper : ‖w‖ ≤ ‖z‖ + 1 := by
    simpa only [w, norm_one] using norm_sub_le z (1 : ℂ)
  have hw_ratio : ‖w‖ / 8 ≤ w.re := by linarith only [hw_upper, hwre, hz]
  have hRe : w.re / ‖w‖ ^ 2 ≤ ‖A + w⁻¹‖ := by
    have h := Complex.re_le_norm (A + w⁻¹)
    rw [Complex.add_re, Complex.inv_re, Complex.normSq_eq_norm_sq] at h
    linarith only [h, hA]
  have hprod : (1 / 8 : ℝ) ≤ ‖w‖ * ‖A + w⁻¹‖ := by
    apply (mul_le_mul_iff_left₀ hw).mp
    calc
      _ = ‖w‖ / 8 := by ring
      _ ≤ w.re := hw_ratio
      _ ≤ ‖A + w⁻¹‖ * ‖w‖ ^ 2 := (div_le_iff₀ (sq_pos_of_pos hw)).mp hRe
      _ = _ := by ring
  calc
    ‖z‖ / 8 = ‖z‖ * (1 / 8) := by ring
    _ ≤ ‖z‖ * (‖w‖ * ‖A + w⁻¹‖) := mul_le_mul_of_nonneg_left hprod (norm_nonneg z)
    _ = _ := by
      rw [show z ^ 2 - z = z * w by dsimp [w]; ring, one_div,
        Complex.norm_mul, Complex.norm_mul, mul_assoc]

/-- A quantitative lower bound for the squared distance throughout the large sector,
given an error bound in its quartic expansion. -/
theorem quarticHalfspace_sector_distance_lower {z A E : ℂ} (hz : 4 ≤ ‖z‖)
    (hsector : ‖z‖ / 2 ≤ z.re) (hA : 0 ≤ A.re) (hE : ‖E‖ ≤ ‖z‖ / 16) :
    ‖z‖ / 16 ≤ ‖(z ^ 2 - z) * (A + 1 / (z - 1)) + E‖ := by
  let q := (z ^ 2 - z) * (A + 1 / (z - 1))
  have htriangle : ‖q‖ - ‖q + E‖ ≤ ‖E‖ := by
    simpa only [sub_add_cancel_left, norm_neg] using norm_sub_norm_le q (q + E)
  have hmain : ‖z‖ / 8 ≤ ‖q‖ := quarticHalfspace_sector_main_lower hz hsector hA
  change ‖z‖ / 16 ≤ ‖q + E‖
  linarith only [htriangle, hE, hmain]

end InverseScattering
