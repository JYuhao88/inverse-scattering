module

public import InverseScattering.PeriodicIncidenceGap
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Numerical bounds for the odd thin-layer comparison -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Combining the half-layer energy estimate with the squared lift and
reflected Green bounds gives the explicit scattered amplitude estimate. -/
theorem norm_explicit_thin_mirror_scattered_le {k A δ L W G : ℝ} {s : ℂ}
    (hk : 0 < k) (hA : 0 ≤ A) (hδ : 0 ≤ δ) (hthin : k * δ ≤ 1 / 64)
    (hG : 0 ≤ G)
    (hcoercive : W ≤ (8 / 3) * L)
    (hlift : L ^ 2 ≤ 4 * Real.pi * A ^ 2 * δ * (5 + 8 * (k * δ) ^ 2))
    (hgreen : G ^ 2 ≤ (k ^ 2 * δ / Real.pi) * (5 + 18 * (k * δ) ^ 2))
    (hpair : ‖s‖ ≤ (5 / 4) * W * G) :
    ‖s‖ ≤ (135 / 4) * k * A * δ := by
  have hsmall := pow_le_pow_left₀ (mul_nonneg hk.le hδ) hthin 2
  have hcL : 5 + 8 * (k * δ) ^ 2 ≤ 81 / 16 := by norm_num at hsmall ⊢; linarith
  have hcG : 5 + 18 * (k * δ) ^ 2 ≤ 81 / 16 := by norm_num at hsmall ⊢; linarith
  have hLscale : L ≤ 9 / 2 * √Real.pi * A * √δ := by
    apply le_of_sq_le_sq _ (by positivity)
    calc
      _ ≤ 4 * Real.pi * A ^ 2 * δ * (81 / 16) :=
        hlift.trans (mul_le_mul_of_nonneg_left hcL (by positivity))
      _ = _ := by
        simp only [mul_pow, Real.sq_sqrt Real.pi_pos.le, Real.sq_sqrt hδ]
        ring
  have hGscale : G ≤ 9 / 4 * k * √(δ / Real.pi) := by
    apply le_of_sq_le_sq _ (by positivity)
    calc
      _ ≤ (k ^ 2 * δ / Real.pi) * (81 / 16) :=
        hgreen.trans (mul_le_mul_of_nonneg_left hcG (by positivity))
      _ = _ := by
        simp only [mul_pow, Real.sq_sqrt (div_nonneg hδ Real.pi_pos.le)]
        ring
  have hsqrt : √Real.pi * √(δ / Real.pi) = √δ := by
    rw [Real.sqrt_div hδ]
    field_simp
  calc
    ‖s‖ ≤ (5 / 4) * W * G := hpair
    _ ≤ (5 / 4) * ((8 / 3) * L) * G :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hcoercive (by norm_num)) hG
    _ ≤ (5 / 4) * ((8 / 3) * (9 / 2 * √Real.pi * A * √δ)) *
        (9 / 4 * k * √(δ / Real.pi)) :=
      mul_le_mul
        (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hLscale (by norm_num)) (by norm_num))
        hGscale hG (by positivity)
    _ = (135 / 4) * k * A * (√Real.pi * √(δ / Real.pi)) * √δ := by ring
    _ = _ := by rw [hsqrt, mul_assoc ((135 / 4 : ℝ) * k * A), ← pow_two, Real.sq_sqrt hδ]

/-- At the explicit dimensionless threshold, the scattered field lies
strictly below the normalized odd-incidence margin. -/
theorem norm_explicit_thin_mirror_scattered_lt_margin {k A δ : ℝ} {s : ℂ}
    (hk : 0 < k) (hthin : k ^ 2 * A * δ ≤ 1 / 64)
    (hscattered : ‖s‖ ≤ (135 / 4) * k * A * δ) :
    ‖s‖ < 2 * (1 / k) / Real.pi := by
  have hstrict : (135 / 256 : ℝ) < 2 / Real.pi := by
    apply (lt_div_iff₀ Real.pi_pos).mpr
    linarith only [Real.pi_lt_d2]
  have hnorm : k * ‖s‖ ≤ 135 / 256 := calc
    _ ≤ k * ((135 / 4) * k * A * δ) := mul_le_mul_of_nonneg_left hscattered hk.le
    _ = (135 / 4) * (k ^ 2 * A * δ) := by ring
    _ ≤ 135 / 256 := by linarith only [hthin]
  have hlt : ‖s‖ < (2 / Real.pi) / k :=
    (lt_div_iff₀ hk).mpr (by simpa only [mul_comm ‖s‖] using hnorm.trans_lt hstrict)
  convert hlt using 1
  ring

/-- The disk version of the dimensionless threshold can be used directly
with the physical odd incident field outside the periodic slabs. -/
theorem explicit_thin_mirror_periodic_total_ne_zero
    {k a δ a₀ z phase : ℝ} {s : ℂ} (hk : 0 < k) (ha₀ : 0 < a₀)
    (hthin : (k * δ) * max 1 (k * a) ≤ 1 / 64)
    (hscattered : ‖s‖ ≤ (135 / 4) * k * max (1 / k) a * δ)
    (hsep : ∀ m : ℤ, 1 / k ≤ |z - (m : ℝ) * (Real.pi / a₀)|) :
    Complex.exp ((phase : ℂ) * Complex.I) * (Real.sin (a₀ * z) / a₀ : ℝ) + s ≠ 0 := by
  have hscale : k * max (1 / k) a = max 1 (k * a) := by
    rw [mul_max_of_nonneg _ _ hk.le]
    field_simp
  have hthin' : k ^ 2 * max (1 / k) a * δ ≤ 1 / 64 := by
    convert hthin using 1
    rw [← hscale]
    ring
  exact odd_plane_incidence_add_ne_zero_of_periodic_separation ha₀
    (norm_explicit_thin_mirror_scattered_lt_margin hk hthin' hscattered) hsep

/-- A single entry point from the three half-layer norm estimates to the
nonvanishing certificate on every excluded plane. -/
theorem explicit_thin_mirror_periodic_total_ne_zero_of_norm_estimates
    {k a δ a₀ z phase L W G : ℝ} {s : ℂ}
    (hk : 0 < k) (hδ : 0 ≤ δ) (ha₀ : 0 < a₀)
    (hthin : (k * δ) * max 1 (k * a) ≤ 1 / 64)
    (hG : 0 ≤ G)
    (hcoercive : W ≤ (8 / 3) * L)
    (hlift : L ^ 2 ≤ 4 * Real.pi * (max (1 / k) a) ^ 2 * δ * (5 + 8 * (k * δ) ^ 2))
    (hgreen : G ^ 2 ≤ (k ^ 2 * δ / Real.pi) * (5 + 18 * (k * δ) ^ 2))
    (hpair : ‖s‖ ≤ (5 / 4) * W * G)
    (hsep : ∀ m : ℤ, 1 / k ≤ |z - (m : ℝ) * (Real.pi / a₀)|) :
    Complex.exp ((phase : ℂ) * Complex.I) * (Real.sin (a₀ * z) / a₀ : ℝ) + s ≠ 0 := by
  have hA : 0 ≤ max (1 / k) a := (one_div_nonneg.mpr hk.le).trans (le_max_left _ _)
  have hthin' : k * δ ≤ 1 / 64 := by
    calc
      _ = (k * δ) * 1 := (mul_one _).symm
      _ ≤ (k * δ) * max 1 (k * a) :=
        mul_le_mul_of_nonneg_left (le_max_left _ _) (mul_nonneg hk.le hδ)
      _ ≤ _ := hthin
  exact explicit_thin_mirror_periodic_total_ne_zero hk ha₀ hthin
    (norm_explicit_thin_mirror_scattered_le hk hA hδ hthin' hG hcoercive hlift hgreen hpair)
    hsep

end InverseScattering
