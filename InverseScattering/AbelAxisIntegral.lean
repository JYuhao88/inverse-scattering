module

public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The leading regularized Abel integral -/

public section

open MeasureTheory Set
open scoped Interval

set_option autoImplicit false

namespace InverseScattering

/-- The exact antiderivative of the regularized Abel kernel on the
nonnegative real half-line. -/
theorem hasDerivAt_log_add_sqrt_abel {ε t : ℝ} (hε : 0 < ε) (ht : 0 ≤ t) :
    HasDerivAt (fun s : ℝ => Real.log (s + Real.sqrt (ε + s ^ 2)))
      (1 / Real.sqrt (ε + t ^ 2)) t := by
  have hrad : 0 < ε + t ^ 2 := add_pos_of_pos_of_nonneg hε (sq_nonneg _)
  have hsqrt : 0 < Real.sqrt (ε + t ^ 2) := Real.sqrt_pos.2 hrad
  have harg : 0 < t + Real.sqrt (ε + t ^ 2) := add_pos_of_nonneg_of_pos ht hsqrt
  have hquad : HasDerivAt (fun s : ℝ => ε + s ^ 2) (2 * t) t := by
    simpa using (hasDerivAt_pow 2 t).const_add ε
  have hbase : HasDerivAt (fun s : ℝ => s + Real.sqrt (ε + s ^ 2))
      (1 + 2 * t / (2 * Real.sqrt (ε + t ^ 2))) t := by
    convert (hasDerivAt_id t).add (hquad.sqrt hrad.ne') using 1
    funext s
    rw [Pi.add_apply, id_eq]
  convert hbase.log harg.ne' using 1
  field_simp [hsqrt.ne', harg.ne']
  ring

/-- Exact logarithmic form of twice the regularized leading Abel integral. -/
theorem two_mul_abel_axis_integral_eq_log {ε T : ℝ} (hε : 0 < ε) (hT : 0 ≤ T) :
    2 * (∫ t in 0..T, 1 / Real.sqrt (ε + t ^ 2)) =
      2 * Real.log (T + Real.sqrt (T ^ 2 + ε)) - Real.log ε := by
  have hsqrt : Continuous (fun t : ℝ => Real.sqrt (ε + t ^ 2)) :=
    Real.continuous_sqrt.comp (continuous_const.add (continuous_id.pow 2))
  have hcont : Continuous (fun t : ℝ => 1 / Real.sqrt (ε + t ^ 2)) :=
    continuous_const.div hsqrt fun t =>
      (Real.sqrt_pos.2 (add_pos_of_pos_of_nonneg hε (sq_nonneg t))).ne'
  have hint : (∫ t in 0..T, 1 / Real.sqrt (ε + t ^ 2)) =
      Real.log (T + Real.sqrt (ε + T ^ 2)) - Real.log (0 + Real.sqrt (ε + 0 ^ 2)) := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ (hcont.intervalIntegrable 0 T)
    rw [uIcc_of_le hT]
    exact fun t ht => hasDerivAt_log_add_sqrt_abel hε ht.1
  rw [hint, add_comm ε (T ^ 2)]
  simp only [zero_pow (by decide : 2 ≠ 0), add_zero, zero_add, Real.log_sqrt hε.le]
  ring

end InverseScattering
