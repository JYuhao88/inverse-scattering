module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Uniform integrability of the azimuthal square-root singularity -/

public section

open MeasureTheory Set
open scoped Interval

set_option autoImplicit false

namespace InverseScattering

private theorem integral_halfPower_nonneg {a b : ℝ} :
    (∫ x in a..b, x ^ (-(1 / 2) : ℝ)) = 2 * (Real.sqrt b - Real.sqrt a) := by
  rw [integral_rpow (Or.inl (by norm_num : -1 < -(1 / 2 : ℝ)))]
  rw [show -(1 / 2 : ℝ) + 1 = 1 / 2 by norm_num, ← Real.sqrt_eq_rpow, ← Real.sqrt_eq_rpow]
  ring

private theorem shiftedHalfPower_left {a b y : ℝ} (hab : a ≤ b) (hy : y ≤ a) :
    IntervalIntegrable (fun x => |x - y| ^ (-(1 / 2) : ℝ)) volume a b ∧
    (∫ x in a..b, |x - y| ^ (-(1 / 2) : ℝ)) =
      2 * (Real.sqrt (b - y) - Real.sqrt (a - y)) := by
  have heq : EqOn (fun x => (x - y) ^ (-(1 / 2) : ℝ))
      (fun x => |x - y| ^ (-(1 / 2) : ℝ)) [[a, b]] := by
    rw [uIcc_of_le hab]
    intro x hx
    simp only [abs_of_nonneg (sub_nonneg.mpr (hy.trans hx.1))]
  have hi : IntervalIntegrable (fun x : ℝ => x ^ (-(1 / 2) : ℝ)) volume (a - y) (b - y) :=
    intervalIntegral.intervalIntegrable_rpow' (by norm_num)
  have hi' := hi.comp_sub_right y
  rw [sub_add_cancel, sub_add_cancel] at hi'
  refine ⟨hi'.congr (heq.mono uIoc_subset_uIcc), ?_⟩
  rw [intervalIntegral.integral_congr heq.symm,
    intervalIntegral.integral_comp_sub_right (f := fun t : ℝ => t ^ (-(1 / 2) : ℝ))]
  exact integral_halfPower_nonneg

private theorem shiftedHalfPower_right {a b y : ℝ} (hab : a ≤ b) (hy : b ≤ y) :
    IntervalIntegrable (fun x => |x - y| ^ (-(1 / 2) : ℝ)) volume a b ∧
    (∫ x in a..b, |x - y| ^ (-(1 / 2) : ℝ)) =
      2 * (Real.sqrt (y - a) - Real.sqrt (y - b)) := by
  have heq : EqOn (fun x => (y - x) ^ (-(1 / 2) : ℝ))
      (fun x => |x - y| ^ (-(1 / 2) : ℝ)) [[a, b]] := by
    rw [uIcc_of_le hab]
    intro x hx
    simp only [abs_of_nonpos (sub_nonpos.mpr (hx.2.trans hy)), neg_sub]
  have hi : IntervalIntegrable (fun x : ℝ => x ^ (-(1 / 2) : ℝ)) volume (y - b) (y - a) :=
    intervalIntegral.intervalIntegrable_rpow' (by norm_num)
  have hi' := hi.comp_sub_left y
  rw [sub_sub_cancel, sub_sub_cancel] at hi'
  refine ⟨hi'.symm.congr (heq.mono uIoc_subset_uIcc), ?_⟩
  rw [intervalIntegral.integral_congr heq.symm,
    intervalIntegral.integral_comp_sub_left (f := fun t : ℝ => t ^ (-(1 / 2) : ℝ))]
  exact integral_halfPower_nonneg

private theorem sqrt_sub_sqrt_le_sqrt_sub {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v) :
    Real.sqrt v - Real.sqrt u ≤ Real.sqrt (v - u) := by
  have h := (sq_le_sq₀ (Real.sqrt_nonneg v)
    (add_nonneg (Real.sqrt_nonneg u) (Real.sqrt_nonneg (v - u)))).mp (by
      nlinarith [Real.sq_sqrt hu, Real.sq_sqrt (hu.trans huv),
        Real.sq_sqrt (sub_nonneg.mpr huv),
        mul_nonneg (Real.sqrt_nonneg u) (Real.sqrt_nonneg (v - u))])
  linarith only [h]

/-- The half-power singularity at an arbitrary point is integrable on the
interval, with a bound independent of the location of the singularity. -/
theorem integral_shiftedHalfPower_le {a b y : ℝ} (hab : a ≤ b) :
    IntervalIntegrable (fun x => |x - y| ^ (-(1 / 2) : ℝ)) volume a b ∧
    (∫ x in a..b, |x - y| ^ (-(1 / 2) : ℝ)) ≤ 2 * Real.sqrt (2 * (b - a)) := by
  have hLen : Real.sqrt (b - a) ≤ Real.sqrt (2 * (b - a)) :=
    Real.sqrt_le_sqrt (by linarith only [hab])
  by_cases hlo : y ≤ a
  · obtain ⟨hi, he⟩ := shiftedHalfPower_left hab hlo
    have hs := sqrt_sub_sqrt_le_sqrt_sub (sub_nonneg.mpr hlo)
      (sub_le_sub_right hab y)
    rw [show b - y - (a - y) = b - a by ring] at hs
    exact ⟨hi, by rw [he]; linarith only [hs, hLen]⟩
  · by_cases hhi : b ≤ y
    · obtain ⟨hi, he⟩ := shiftedHalfPower_right hab hhi
      have hs := sqrt_sub_sqrt_le_sqrt_sub (sub_nonneg.mpr hhi)
        (sub_le_sub_left hab y)
      rw [show y - a - (y - b) = b - a by ring] at hs
      exact ⟨hi, by rw [he]; linarith only [hs, hLen]⟩
    · have hay : a ≤ y := (lt_of_not_ge hlo).le
      have hyb : y ≤ b := (lt_of_not_ge hhi).le
      obtain ⟨hil, hel⟩ := shiftedHalfPower_right hay (le_refl y)
      obtain ⟨hir, her⟩ := shiftedHalfPower_left hyb (le_refl y)
      have hsum : Real.sqrt (y - a) + Real.sqrt (b - y) ≤ Real.sqrt (2 * (b - a)) := by
        apply (sq_le_sq₀
          (add_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)) (Real.sqrt_nonneg _)).mp
        rw [Real.sq_sqrt (mul_nonneg (by norm_num) (sub_nonneg.mpr hab))]
        nlinarith [Real.sq_sqrt (sub_nonneg.mpr hay), Real.sq_sqrt (sub_nonneg.mpr hyb),
          sq_nonneg (Real.sqrt (y - a) - Real.sqrt (b - y))]
      refine ⟨hil.trans hir, ?_⟩
      rw [← intervalIntegral.integral_add_adjacent_intervals hil hir, hel, her,
        sub_self y, Real.sqrt_zero, sub_zero, sub_zero]
      linarith only [hsum]

/-- A reciprocal trace bound of order (1/sqrt{kR}) turns a nonzero
tested response into a trace-distance lower bound of order (sqrt{kR}). -/
theorem trace_distance_ge_sqrt_frequency_radius
    {k R C signal response testNorm distance : ℝ}
    (hk : 0 < k) (hR : 0 < R) (hC : 0 < C) (hd : 0 ≤ distance)
    (hSignal : signal ≤ response) (hPair : response ≤ testNorm * distance)
    (hTest : testNorm ≤ C / Real.sqrt (k * R)) :
    signal / C * Real.sqrt (k * R) ≤ distance := by
  have hs : 0 < Real.sqrt (k * R) := Real.sqrt_pos.mpr (mul_pos hk hR)
  have h : signal ≤ C / Real.sqrt (k * R) * distance :=
    hSignal.trans (hPair.trans (mul_le_mul_of_nonneg_right hTest hd))
  rw [div_mul_eq_mul_div] at h ⊢
  have hmul : signal * Real.sqrt (k * R) ≤ C * distance := (le_div_iff₀ hs).mp h
  exact (div_le_iff₀ hC).mpr (by simpa only [mul_comm C distance] using hmul)

end InverseScattering
