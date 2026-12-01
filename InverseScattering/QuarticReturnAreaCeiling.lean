module

public import InverseScattering.QuarticVisibleCap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # The optimized return-area certificate and the larger visible quartic cap -/

public section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- With the optimized geometric prefactor and pressure inputs, the certified area is
strictly below \(1/49\). -/
theorem quarticReturnAreaCert_lt {areaCert factor X D : ℝ} (hX₀ : 0 ≤ X)
    (hfactor : factor ≤ 9 / 8) (hX : X < 1 / 15) (hD : 21 / 40 < D)
    (hcert : Real.sqrt areaCert ≤ factor * X / D) :
    areaCert < 1 / 49 := by
  have hD₀ : 0 < D := lt_trans (by norm_num) hD
  have hprod : factor * X < (9 / 8 : ℝ) * (1 / 15) :=
    (mul_le_mul_of_nonneg_right hfactor hX₀).trans_lt
      (mul_lt_mul_of_pos_left hX (by norm_num))
  have hquot : factor * X / D < 1 / 7 := (div_lt_iff₀ hD₀).2 (by linarith)
  have hroot : Real.sqrt areaCert < 1 / 7 := hcert.trans_lt hquot
  have hs := (Real.sqrt_lt' (by norm_num : (0 : ℝ) < 1 / 7)).1 hroot
  nlinarith

theorem quarticReturnAreaMargin_two_six_sevenths :
    quarticVisibleCapMargin 2 (6 / 7) = -2 / 147 := by
  norm_num [quarticVisibleCapMargin]

/-- Every point of the radial band remains outside the strict cone-margin test
when the height parameter is at least two. -/
theorem quarticReturnAreaMargin_band_le {h r : ℝ} (hh : 2 ≤ h) (hr : 6 / 7 ≤ r) :
    quarticVisibleCapMargin h r ≤ -2 / 147 := by
  let r₀ : ℝ := 6 / 7
  have hr₀ : 0 < r₀ := by norm_num [r₀]
  have hInv := one_div_le_one_div_of_le hr₀ hr
  have hSq := pow_le_pow_left₀ hr₀.le hr 2
  calc
    quarticVisibleCapMargin h r ≤ quarticVisibleCapMargin h r₀ := by
      apply sub_nonpos.mp
      calc
        quarticVisibleCapMargin h r - quarticVisibleCapMargin h r₀ =
            (1 - 2 * h) * (r ^ 2 - r₀ ^ 2) +
              h * (1 / r - 1 / r₀) - 3 * h * (r - r₀) := by
          unfold quarticVisibleCapMargin
          ring
        _ ≤ 0 := by
          have h₁ := mul_nonpos_of_nonpos_of_nonneg
            (by linarith : 1 - 2 * h ≤ 0) (sub_nonneg.mpr hSq)
          have h₂ := mul_nonpos_of_nonneg_of_nonpos
            (by linarith : 0 ≤ h) (sub_nonpos.mpr hInv)
          have h₃ : 0 ≤ 3 * h * (r - r₀) :=
            mul_nonneg (by linarith : 0 ≤ 3 * h) (sub_nonneg.mpr hr)
          exact sub_nonpos.mpr ((add_nonpos h₁ h₂).trans h₃)
    _ ≤ -2 / 147 := by
      norm_num [quarticVisibleCapMargin, r₀]
      linarith

theorem quarticReturnAreaDensity_lower {r : ℝ} (hr : r ≤ 1) :
    2 * r + 2 * r ^ 2 ≤ quarticVisibleCapAreaDensity r := by
  apply sub_nonneg.mp
  calc
    quarticVisibleCapAreaDensity r - (2 * r + 2 * r ^ 2) =
        2 * r ^ 2 * (1 - r) := by
      unfold quarticVisibleCapAreaDensity
      ring
    _ ≥ 0 := mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) (sub_nonneg.mpr hr)

theorem quarticReturnAreaDensity_bound {r : ℝ} (hr₀ : 6 / 7 ≤ r) (hr₁ : r ≤ 1) :
    (7 / 4 : ℝ) ^ 2 < quarticVisibleCapAreaDensity r := by
  have hs := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 6 / 7) hr₀ 2
  have hp : (7 / 4 : ℝ) ^ 2 < 2 * r + 2 * r ^ 2 := by linarith
  exact hp.trans_le (quarticReturnAreaDensity_lower hr₁)

/-- The radial band from \(6/7\) to the south pole has area strictly greater than \(\pi/2\)
in the meridional parametrization, including the factor \(2\pi\). -/
theorem quarticReturnAreaBand_gt :
    Real.pi / 2 <
      2 * Real.pi * (∫ r in (6 : ℝ) / 7..1, Real.sqrt (quarticVisibleCapAreaDensity r)) := by
  have hab : (6 : ℝ) / 7 < 1 := by norm_num
  have hcont : Continuous (fun r : ℝ ↦ Real.sqrt (quarticVisibleCapAreaDensity r)) := by
    unfold quarticVisibleCapAreaDensity
    fun_prop
  have hpoint : ∀ r ∈ Icc ((6 : ℝ) / 7) 1,
      (7 / 4 : ℝ) < Real.sqrt (quarticVisibleCapAreaDensity r) := by
    intro r hr
    exact (Real.lt_sqrt (by norm_num)).2 (quarticReturnAreaDensity_bound hr.1 hr.2)
  have hint := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    (f := fun _ : ℝ ↦ (7 / 4 : ℝ)) hab continuous_const.continuousOn hcont.continuousOn
    (fun r hr ↦ (hpoint r ⟨hr.1.le, hr.2⟩).le)
    ⟨6 / 7, ⟨le_rfl, hab.le⟩, hpoint _ ⟨le_rfl, hab.le⟩⟩
  have hconst : (∫ _ : ℝ in (6 : ℝ) / 7..1, (7 / 4 : ℝ)) = 1 / 4 := by
    norm_num [intervalIntegral.integral_const, smul_eq_mul]
  rw [hconst] at hint
  have hmul := mul_lt_mul_of_pos_left hint (by linarith [Real.pi_pos] : 0 < 2 * Real.pi)
  linarith

end InverseScattering
