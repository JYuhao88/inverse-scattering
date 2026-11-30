module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact clearance of the folded polynomial meridian

The normalized characteristic coordinate is
`x(h) = sqrt ((1 + h²) * (1 + h⁴ / 4)) - h`.
The polynomial certificate below locates its minimum on the entire outgoing and returning path.
-/

public section

namespace InverseScattering

/-- The first characteristic coordinate on the complex polynomial meridian. -/
noncomputable def foldedMeridianX (h : ℝ) : ℝ :=
  Real.sqrt ((1 + h ^ 2) * (1 + h ^ 4 / 4)) - h

/-- The exact difference of squares at normalized height `u = h / sqrt (2/3)`. -/
theorem foldedMeridian_factor (u : ℝ) :
    (1 + (Real.sqrt (2 / 3) * u) ^ 2) * (1 + (Real.sqrt (2 / 3) * u) ^ 4 / 4) -
      (Real.sqrt (2 / 3) * u + (2 / 3) * Real.sqrt (2 / 3)) ^ 2 =
      (u - 1) ^ 2 * (2 * u ^ 4 + 4 * u ^ 3 + 9 * u ^ 2 + 14 * u + 19) / 27 := by
  have hb : (Real.sqrt ((2 : ℝ) / 3)) ^ 2 = 2 / 3 := Real.sq_sqrt (by norm_num)
  rw [mul_pow, hb, show (Real.sqrt ((2 : ℝ) / 3) * u) ^ 4 = (2 / 3) ^ 2 * u ^ 4 by
    rw [show (4 : ℕ) = 2 * 2 by decide, pow_mul, mul_pow, hb]
    ring]
  rw [show Real.sqrt ((2 : ℝ) / 3) * u + (2 / 3) * Real.sqrt (2 / 3) =
    Real.sqrt (2 / 3) * (u + 2 / 3) by ring, mul_pow, hb]
  ring

/-- The whole folded path has positive clearance, with equality at the unique fold height. -/
theorem foldedMeridian_clearance {h : ℝ} (hh : 0 ≤ h) :
    (2 / 3) * Real.sqrt (2 / 3) ≤ foldedMeridianX h ∧
      (foldedMeridianX h = (2 / 3) * Real.sqrt (2 / 3) ↔ h = Real.sqrt (2 / 3)) := by
  let b := Real.sqrt ((2 : ℝ) / 3)
  let u := h / b
  have hb : 0 < b := Real.sqrt_pos.2 (by norm_num)
  have hu : 0 ≤ u := div_nonneg hh hb.le
  have hbu : b * u = h := by dsimp [u]; field_simp
  have hpoly : 0 < 2 * u ^ 4 + 4 * u ^ 3 + 9 * u ^ 2 + 14 * u + 19 := by positivity
  have hfac := foldedMeridian_factor u
  change (1 + (b * u) ^ 2) * (1 + (b * u) ^ 4 / 4) - (b * u + (2 / 3) * b) ^ 2 =
    _ at hfac
  rw [hbu] at hfac
  let f := Real.sqrt ((1 + h ^ 2) * (1 + h ^ 4 / 4))
  have hf : 0 ≤ f := Real.sqrt_nonneg _
  have hfSq : f ^ 2 = (1 + h ^ 2) * (1 + h ^ 4 / 4) := Real.sq_sqrt (by positivity)
  have hrhs : 0 ≤ h + (2 / 3) * b := by positivity
  rw [← hfSq] at hfac
  have hsq : (h + (2 / 3) * b) ^ 2 ≤ f ^ 2 := by
    rw [← sub_nonneg, hfac]
    positivity
  have hle := (sq_le_sq₀ hrhs hf).1 hsq
  change (2 / 3) * b ≤ f - h ∧ (f - h = (2 / 3) * b ↔ h = b)
  constructor
  · linarith
  · constructor
    · intro hEq
      have hSame : f = h + (2 / 3) * b := by linarith
      rw [hSame, sub_self] at hfac
      have hs : (u - 1) ^ 2 = 0 := by
        have hzero : (u - 1) ^ 2 * (2 * u ^ 4 + 4 * u ^ 3 + 9 * u ^ 2 + 14 * u + 19) = 0 := by
          linarith
        exact (mul_eq_zero.mp hzero).resolve_right hpoly.ne'
      have huOne : u = 1 := by nlinarith
      simpa [huOne] using hbu.symm
    · intro hEq
      have huOne : u = 1 := by rw [show u = h / b from rfl, hEq, div_self hb.ne']
      rw [huOne, sub_self, zero_pow (by decide : 2 ≠ 0), zero_mul, zero_div] at hfac
      have hSame := (sq_le_sq₀ hf hrhs).1 (sub_eq_zero.mp hfac).le
      linarith

end InverseScattering
