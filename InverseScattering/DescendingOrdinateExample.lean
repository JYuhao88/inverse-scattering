module

public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A descending characteristic ordinate on a concrete meridian -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

@[expose] def descendingOrdinateF (h : ℝ) : ℝ :=
  Real.sqrt (1 + h ^ 2) * (1 + 2 / (1 + 256 * h ^ 4))

@[expose] def descendingOrdinateX (h : ℝ) : ℝ :=
  descendingOrdinateF h - h

@[expose] def descendingOrdinateY (h : ℝ) : ℝ :=
  descendingOrdinateF h + h

theorem hasDerivAt_descendingOrdinateF (h : ℝ) :
    HasDerivAt descendingOrdinateF
      (h / Real.sqrt (1 + h ^ 2) *
        (1 + 2 * (1 - 1024 * h ^ 2 - 768 * h ^ 4) / (1 + 256 * h ^ 4) ^ 2)) h := by
  let S := Real.sqrt (1 + h ^ 2)
  let D := 1 + 256 * h ^ 4
  have hs : 0 < S := Real.sqrt_pos.mpr (by positivity)
  have hd : 0 < D := by dsimp [D]; positivity
  have hS : HasDerivAt (fun t : ℝ => Real.sqrt (1 + t ^ 2)) (h / S) h := by
    have hBase : HasDerivAt (fun t : ℝ => 1 + t ^ 2) (2 * h) h := by
      simpa using (hasDerivAt_pow 2 h).const_add 1
    apply (hBase.sqrt (by positivity)).congr_deriv
    change (2 * h) / (2 * S) = h / S
    field_simp [hs.ne']
  have hD : HasDerivAt (fun t : ℝ => 1 + 256 * t ^ 4) (1024 * h ^ 3) h := by
    apply (((hasDerivAt_pow 4 h).const_mul 256).const_add 1).congr_deriv
    norm_num
    ring
  have hQ : HasDerivAt (fun t : ℝ => 1 + 2 / (1 + 256 * t ^ 4))
      (-(2048 * h ^ 3) / D ^ 2) h := by
    apply (((hasDerivAt_const h (2 : ℝ)).div hD hd.ne').const_add 1).congr_deriv
    change (0 * D - 2 * (1024 * h ^ 3)) / D ^ 2 = -(2048 * h ^ 3) / D ^ 2
    congr 1
    ring
  apply (hS.mul hQ).congr_deriv
  change h / S * (1 + 2 / D) + S * (-(2048 * h ^ 3) / D ^ 2) =
    h / S * (1 + 2 * (1 - 1024 * h ^ 2 - 768 * h ^ 4) / D ^ 2)
  have hSq : S ^ 2 = 1 + h ^ 2 := Real.sq_sqrt (by positivity)
  have hTerm : S * (-(2048 * h ^ 3) / D ^ 2) =
      -(2048 * h ^ 3) * S ^ 2 / (S * D ^ 2) := by
    field_simp [hs.ne', hd.ne']
  rw [hTerm, hSq]
  field_simp [hs.ne', hd.ne']
  unfold D
  ring

theorem descendingOrdinateX_deriv_neg {h : ℝ} (hh : 0 ≤ h) :
    deriv descendingOrdinateX h < 0 := by
  let S := Real.sqrt (1 + h ^ 2)
  let D := 1 + 256 * h ^ 4
  let N := 1 - 1024 * h ^ 2 - 768 * h ^ 4
  have hD : 1 ≤ D := le_add_of_nonneg_right (by positivity)
  have hD₂ : 1 ≤ D ^ 2 := by nlinarith only [hD, sq_nonneg (D - 1)]
  have hS : 0 < S := Real.sqrt_pos.mpr (by positivity)
  have hS₁ : 1 ≤ S := by
    apply (Real.le_sqrt (by norm_num : (0 : ℝ) ≤ 1) (by positivity)).mpr
    nlinarith only [sq_nonneg h]
  have hratio : 0 ≤ h / S := div_nonneg hh hS.le
  have hd : HasDerivAt descendingOrdinateX (h / S * (1 + 2 * N / D ^ 2) - 1) h :=
    (hasDerivAt_descendingOrdinateF h).sub (hasDerivAt_id' h)
  rw [hd.deriv, sub_neg]
  rcases le_or_gt h (1 / 16) with hsmall | hlarge
  · have hN : N ≤ 1 := by dsimp [N]; nlinarith only [sq_nonneg h, pow_nonneg hh 4]
    have hfac : 1 + 2 * N / D ^ 2 ≤ 3 := by
      have hq : 2 * N / D ^ 2 ≤ 2 :=
        (div_le_iff₀ (by positivity : 0 < D ^ 2)).mpr (by linarith only [hN, hD₂])
      linarith only [hq]
    have hrs : h / S ≤ h :=
      (div_le_iff₀ hS).mpr (by nlinarith only [mul_nonneg hh (sub_nonneg.mpr hS₁)])
    calc
      h / S * (1 + 2 * N / D ^ 2) ≤ h / S * 3 := mul_le_mul_of_nonneg_left hfac hratio
      _ ≤ h * 3 := mul_le_mul_of_nonneg_right hrs (by norm_num)
      _ < 1 := by linarith only [hsmall]
  · have hN : N < 0 := by
      dsimp [N]
      have hsq : (1 / 16 : ℝ) ^ 2 ≤ h ^ 2 :=
        pow_le_pow_left₀ (by norm_num) hlarge.le 2
      nlinarith only [hsq, pow_nonneg hh 4]
    have hfac : 1 + 2 * N / D ^ 2 ≤ 1 := by
      have hq : 2 * N / D ^ 2 ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (by norm_num) hN.le)
          (sq_nonneg _)
      linarith only [hq]
    have hlt : h < S :=
      (Real.lt_sqrt hh).mpr (by linarith)
    calc
      h / S * (1 + 2 * N / D ^ 2) ≤ h / S * 1 := mul_le_mul_of_nonneg_left hfac hratio
      _ < 1 := by simpa only [mul_one] using (div_lt_one hS).mpr hlt

theorem descendingOrdinateX_strictAntiOn : StrictAntiOn descendingOrdinateX (Ici 0) := by
  apply strictAntiOn_of_deriv_neg (convex_Ici _)
  · intro h _
    exact ((hasDerivAt_descendingOrdinateF h).sub (hasDerivAt_id' h)).continuousAt.continuousWithinAt
  · intro h hh
    rw [interior_Ici] at hh
    exact descendingOrdinateX_deriv_neg (le_of_lt hh)

theorem descendingOrdinateY_at_zero : descendingOrdinateY 0 = 3 := by
  norm_num [descendingOrdinateY, descendingOrdinateF]

theorem descendingOrdinateY_at_quarter :
    descendingOrdinateY (1 / 4) = Real.sqrt 17 / 2 + 1 / 4 := by
  unfold descendingOrdinateY descendingOrdinateF
  norm_num
  have hs : Real.sqrt 16 = 4 := by
    rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : 0 ≤ (4 : ℝ))]
  rw [hs]
  ring

theorem descendingOrdinateY_descends :
    descendingOrdinateY (1 / 4) < descendingOrdinateY 0 := by
  rw [descendingOrdinateY_at_quarter, descendingOrdinateY_at_zero]
  have hs : Real.sqrt 17 < (11 / 2 : ℝ) :=
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  linarith only [hs]

theorem descendingOrdinateY_ge_one {h : ℝ} (hh : 0 ≤ h) :
    1 ≤ descendingOrdinateY h := by
  have hS : 1 ≤ Real.sqrt (1 + h ^ 2) := by
    apply (Real.le_sqrt (by norm_num : (0 : ℝ) ≤ 1) (by positivity)).mpr
    nlinarith only [sq_nonneg h]
  have hD : 1 ≤ 1 + 2 / (1 + 256 * h ^ 4) := le_add_of_nonneg_right (by positivity)
  have hF : 1 ≤ descendingOrdinateF h := by
    unfold descendingOrdinateF
    simpa only [one_mul] using mul_le_mul hS hD zero_le_one (Real.sqrt_nonneg _)
  exact hF.trans (le_add_of_nonneg_right hh)

theorem descendingOrdinateX_at_half_lt_one :
    descendingOrdinateX (1 / 2) < 1 := by
  unfold descendingOrdinateX descendingOrdinateF
  norm_num
  have hs : Real.sqrt (5 / 4) < (5 / 4 : ℝ) :=
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  norm_num at hs
  linarith only [hs]

end InverseScattering
