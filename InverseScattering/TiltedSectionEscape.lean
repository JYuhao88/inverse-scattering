module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # An off-equator characteristic curve on a convex quartic wall -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The real transverse projection exceeds the imaginary height by more than
two, for the tilted curve of the quartic wall with constants \(20,1,1/8\). -/
theorem tiltedQuartic_clearance {t : ℝ} (ht : 0 ≤ t) :
    t + 2 < Real.sqrt (18 + t ^ 2 / 4 + t ^ 4 / 8) := by
  have hrad : 0 ≤ 18 + t ^ 2 / 4 + t ^ 4 / 8 := by positivity
  have hs := Real.sq_sqrt hrad
  have hs0 := Real.sqrt_nonneg (18 + t ^ 2 / 4 + t ^ 4 / 8)
  have hquartic : (t + 2) ^ 2 < 18 + t ^ 2 / 4 + t ^ 4 / 8 := by
    nlinarith only [sq_nonneg (t - 2), sq_nonneg (t ^ 2 - 7)]
  by_contra! h
  have hmul := mul_nonneg (sub_nonneg.mpr h)
    (show 0 ≤ t + 2 + Real.sqrt (18 + t ^ 2 / 4 + t ^ 4 / 8) by positivity)
  nlinarith only [hmul, hquartic, hs]

/-- The complexified quartic equation along the tilted path, written using
\(s\) for the imaginary component of the axial coordinate. -/
theorem tiltedQuartic_wall_identity
    {z s c ell a f : ℝ} (hz : z ^ 2 = a ^ 2 + s ^ 2)
    (hf : f ^ 2 = c - 2 * a ^ 2 + 4 * ell * a ^ 2 * s ^ 2 + 4 * ell * s ^ 4) :
    ((2 * z ^ 2 + f ^ 2 - 2 * s ^ 2 : ℝ) : ℂ) =
      (c : ℂ) - (ell : ℂ) * (((z : ℂ) + (s : ℂ) * Complex.I) ^ 2 - (a : ℂ) ^ 2) ^ 2 := by
  have hzC : (z : ℂ) ^ 2 = (a : ℂ) ^ 2 + (s : ℂ) ^ 2 := by exact_mod_cast hz
  have hsq : ((z : ℂ) + (s : ℂ) * Complex.I) ^ 2 - (a : ℂ) ^ 2 =
      2 * (z : ℂ) * (s : ℂ) * Complex.I := by
    linear_combination hzC + (s : ℂ) ^ 2 * Complex.I_sq
  rw [hsq]
  have hr : 2 * z ^ 2 + f ^ 2 - 2 * s ^ 2 = c + 4 * ell * z ^ 2 * s ^ 2 := by
    linear_combination hf + (2 - 4 * ell * s ^ 2) * hz
  rw [hr]
  push_cast
  linear_combination 4 * (ell : ℂ) * (z : ℂ) ^ 2 * (s : ℂ) ^ 2 * Complex.I_sq

end InverseScattering
