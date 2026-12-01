module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Exact geometric estimates on the inner quartic at \(c=1\) -/

public section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- The largest possible radial extent of the outer quartic at \(c=1\). -/
@[expose] noncomputable def quarticVisibleCapOuterRadius : ℝ := 1 + Real.sqrt 2

/-- The meridional cone-test expression at radial coordinate \(r\) and height parameter \(h\). -/
@[expose] noncomputable def quarticVisibleCapMargin (h r : ℝ) : ℝ :=
  1 + r ^ 2 + h * (2 + 1 / r - 2 * r ^ 2 - 3 * r)

/-- The height of the \(c=1\) inner quartic in its radial parametrization. -/
@[expose] def quarticVisibleCapHeight (r : ℝ) : ℝ := 1 - r - r ^ 2

/-- The square of the inner quartic's meridional surface-area density, omitting
the azimuthal factor. -/
@[expose] def quarticVisibleCapAreaDensity (r : ℝ) : ℝ := 4 * r ^ 2 - 2 * r ^ 3 + 2 * r

theorem quarticVisibleCapOuterRadius_lt : quarticVisibleCapOuterRadius < 49 / 20 := by
  have hs : Real.sqrt 2 < 29 / 20 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  unfold quarticVisibleCapOuterRadius
  linarith

theorem quarticVisibleCapMargin_five_sixths (h : ℝ) :
    quarticVisibleCapMargin h (5 / 6) = 61 / 36 - 31 * h / 45 := by
  unfold quarticVisibleCapMargin
  ring

/-- The rational upper estimate on the outer radius leaves a strict margin of \(1/150\). -/
theorem quarticVisibleCapMargin_five_sixths_gt :
    1 / 150 < quarticVisibleCapMargin quarticVisibleCapOuterRadius (5 / 6) := by
  rw [quarticVisibleCapMargin_five_sixths]
  linarith [quarticVisibleCapOuterRadius_lt]

theorem quarticVisibleCapMargin_five_sixths_pos :
    0 < quarticVisibleCapMargin quarticVisibleCapOuterRadius (5 / 6) :=
  lt_trans (by norm_num) quarticVisibleCapMargin_five_sixths_gt

theorem quarticVisibleCapHeight_five_sixths :
    quarticVisibleCapHeight (5 / 6) = -19 / 36 := by
  norm_num [quarticVisibleCapHeight]

theorem quarticVisibleCapAreaDensity_le_four {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    quarticVisibleCapAreaDensity r ≤ 4 := by
  have hfactor : 4 - quarticVisibleCapAreaDensity r = (1 - r) * (4 + 2 * r - 2 * r ^ 2) := by
    unfold quarticVisibleCapAreaDensity
    ring
  have hinner : 0 ≤ 4 + 2 * r - 2 * r ^ 2 := by
    nlinarith [mul_nonneg hr0 (sub_nonneg.mpr hr1)]
  apply sub_nonneg.mp
  rw [hfactor]
  exact mul_nonneg (sub_nonneg.mpr hr1) hinner

theorem quarticVisibleCapAreaDensity_sub_factor (r : ℝ) :
    (1 + r) ^ 2 - quarticVisibleCapAreaDensity r = (1 - r) ^ 2 * (1 + 2 * r) := by
  unfold quarticVisibleCapAreaDensity
  ring

theorem quarticVisibleCapAreaDensity_le_sq {r : ℝ} (hr : 0 ≤ r) :
    quarticVisibleCapAreaDensity r ≤ (1 + r) ^ 2 := by
  apply sub_nonneg.mp
  rw [quarticVisibleCapAreaDensity_sub_factor]
  exact mul_nonneg (sq_nonneg _) (by linarith)

theorem quarticVisibleCapSqrtAreaDensity_lt {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1) :
    Real.sqrt (quarticVisibleCapAreaDensity r) < 1 + r := by
  apply (Real.sqrt_lt' (by linarith)).2
  apply sub_pos.mp
  rw [quarticVisibleCapAreaDensity_sub_factor]
  exact mul_pos (pow_pos (sub_pos.mpr hr1) _) (by linarith)

theorem quarticVisibleCapAreaDensity_geometry (r : ℝ) :
    quarticVisibleCapAreaDensity r =
      r ^ 2 * (1 + (-1 - 2 * r) ^ 2) -
        2 * r * quarticVisibleCapHeight r * (-1 - 2 * r) := by
  unfold quarticVisibleCapAreaDensity quarticVisibleCapHeight
  ring

/-- The strict cap area bound in the radial parametrization, including the azimuthal factor. -/
theorem quarticVisibleCapArea_lt :
    2 * Real.pi * (∫ r in (5 : ℝ) / 6..1, Real.sqrt (quarticVisibleCapAreaDensity r)) <
      23 * Real.pi / 36 := by
  have hab : (5 : ℝ) / 6 < 1 := by norm_num
  have hcont : Continuous (fun r : ℝ ↦ Real.sqrt (quarticVisibleCapAreaDensity r)) := by
    unfold quarticVisibleCapAreaDensity
    fun_prop
  have hcont' : Continuous (fun r : ℝ ↦ 1 + r) := by fun_prop
  have hint := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    hab hcont.continuousOn hcont'.continuousOn (fun r hr ↦ by
      have hr0 : 0 ≤ r := (by norm_num : (0 : ℝ) ≤ 5 / 6).trans hr.1.le
      exact Real.sqrt_le_iff.mpr ⟨by linarith, quarticVisibleCapAreaDensity_le_sq hr0⟩)
    ⟨5 / 6, ⟨le_rfl, hab.le⟩, quarticVisibleCapSqrtAreaDensity_lt (by norm_num) hab⟩
  have hlinear : (∫ r in (5 : ℝ) / 6..1, 1 + r) = 23 / 72 := by
    calc
      _ = (∫ _ : ℝ in (5 : ℝ) / 6..1, (1 : ℝ)) + ∫ r in (5 : ℝ) / 6..1, r :=
        intervalIntegral.integral_add (continuous_const.intervalIntegrable _ _)
          (continuous_id.intervalIntegrable _ _)
      _ = _ := by
        rw [intervalIntegral.integral_const, integral_id]
        norm_num [smul_eq_mul]
  rw [hlinear] at hint
  have hpos : 0 < 2 * Real.pi := by linarith [Real.pi_pos]
  have hmul := mul_lt_mul_of_pos_left hint hpos
  linarith

end InverseScattering
