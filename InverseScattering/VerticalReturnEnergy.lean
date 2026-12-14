module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Two derivative energy on a returning characteristic strip

All functions are real. The vertical energy uses the same weight as
the squared exponential rate. The upper endpoint is retained in both
estimates. The mixed equation, all source bounds, and passage to an
infinite vertical interval are separate analytic inputs.
-/

public noncomputable section

open MeasureTheory Set
open scoped Interval

set_option autoImplicit false

namespace InverseScattering

/-- The principal forcing paired with two vertical derivatives gives just
the endpoint terms. Completing the lower square does not require a bound
on the nonnegative slope b. -/
theorem verticalReturn_boundary_gap {a z l b D : ℝ} (haz : a ≤ z) (hb : 0 ≤ b)
    {u du f df : ℝ → ℝ}
    (hu : ∀ y ∈ Icc a z, HasDerivAt u (du y) y)
    (hf : ∀ y ∈ Icc a z, HasDerivAt df (l ^ 2 * f y) y)
    (hi : IntervalIntegrable (fun y => l ^ 2 * f y * u y + df y * du y) volume a z)
    (ha : df a = 4 * l ^ 3 * b * D) :
    -2 * l ^ 2 * b * (u a) ^ 2 +
        2 * (∫ y in a..z, l ^ 2 * f y * u y + df y * du y) ≤
      8 * l ^ 4 * b * D ^ 2 + 2 * df z * u z := by
  have he : (∫ y in a..z, l ^ 2 * f y * u y + df y * du y) =
      df z * u z - df a * u a := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ hi
    intro y hy
    rw [uIcc_of_le haz] at hy
    exact (hf y hy).mul (hu y hy)
  rw [he, ha]
  have hs : 0 ≤ 2 * l ^ 2 * b * (u a + 2 * l * D) ^ 2 := by positivity
  linarith only [hs]

/-- Sharp finite-interval trace inequality with the top endpoint present. -/
theorem verticalReturn_trace {a z l : ℝ} (haz : a ≤ z) {u du : ℝ → ℝ}
    (hu : ∀ y ∈ Icc a z, HasDerivAt u (du y) y)
    (hi : IntervalIntegrable (fun y => -(du y * (l * u y) + u y * (l * du y)))
        volume a z)
    (he : IntervalIntegrable (fun y => l ^ 2 * (u y) ^ 2 + (du y) ^ 2) volume a z) :
    l * (u a) ^ 2 ≤ l * (u z) ^ 2 +
      ∫ y in a..z, l ^ 2 * (u y) ^ 2 + (du y) ^ 2 := by
  have h := intervalIntegral.integral_mono_on haz hi he
    (fun y _ => by
      linarith only [sq_nonneg (du y + l * u y)])
  have ht : (∫ y in a..z, -(du y * (l * u y) + u y * (l * du y))) =
      -(u z * (l * u z)) - -(u a * (l * u a)) := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ hi
    intro y hy
    rw [uIcc_of_le haz] at hy
    exact ((hu y hy).mul ((hu y hy).const_mul l)).neg
  rw [ht] at h
  linarith only [h]

/-- Once the integrated energy is strictly below the cost of cancelling
the incident derivative, the actual derivative has a strict sign. -/
theorem verticalReturn_strict {l D u E : ℝ} (hl : 0 < l) (hD : 0 < D)
    (htrace : l * u ^ 2 ≤ E) (hgap : E < 4 * l ^ 3 * D ^ 2) :
    0 < 2 * l * D + u := by
  by_contra! hn
  have hp : 0 ≤ l * (-u - 2 * l * D) * (-u + 2 * l * D) :=
    mul_nonneg (mul_nonneg hl.le (by linarith only [hn]))
      (by linarith only [hn, mul_pos hl hD])
  linarith only [hp, htrace, hgap]

end InverseScattering
