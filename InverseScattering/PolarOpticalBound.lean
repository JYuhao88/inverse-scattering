module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Optical and alternating-series bounds for the two-pole test

The premise on b comes from Cauchy--Schwarz and the angular moments.
The other two lemmas test the leading truncation of each parity after
the incidence has been shown to be equatorial.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- If M is the normalized mean power and b bounds the nonconstant
part of the forward value, the optical theorem forces (2K)^2 < 7.5. -/
theorem polar_optical_window (M b K : ℝ)
    (hm : 1 ≤ M) (hk : 0 < K) (hb : 11 * b^2 ≤ 21 * (M - 1))
    (hopt : K * M ≤ 1 + b) :
    (2 * K)^2 < 15 / 2 := by
  have hc : K < 15 / 11 := by
    by_contra! h
    have hl : 15 * M - 11 ≤ 11 * b := by
      nlinarith only [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ M by linarith), hopt]
    have hsq := pow_le_pow_left₀ (show 0 ≤ 15 * M - 11 by linarith) hl 2
    nlinarith only [hsq, hb, sq_nonneg (450 * M - 561)]
  nlinarith only [hc, hk, mul_pos (sub_pos.mpr hc) (show 0 < 15 / 11 + K by linarith)]

/-- The even-degree imaginary part divided by its argument, through
the negative cubic in the squared argument. -/
theorem polar_even_truncation (n u : ℝ) (hn : 6 ≤ n) (hu : 0 ≤ u)
    (hx : u ≤ 15 / 2) :
    0 < (n + 1) - (n - 2) * u / 6 + (n - 4) * u^2 / 120 -
      (n - 6) * u^3 / 5040 := by
  have hv : 0 ≤ 8 - u := by linarith
  have hw : 0 ≤ 12 - u := by linarith
  have ht : 0 < n + 1 := by linarith
  have hp : 0 < (n + 1) *
      (496 + 360 * (8 - u) + 18 * (8 - u)^2 + (8 - u)^3) / 5040 +
      u * (12 - u) / 24 + u^3 / 720 := by positivity
  linear_combination hp

/-- The odd-degree real part starts with these two terms. -/
theorem polar_odd_truncation (n u : ℝ) (hn : 3 ≤ n) (hu : 0 < u)
    (hx : u ≤ 15 / 2) :
    -(n - 1) * u / 2 + (n - 3) * u^2 / 24 < 0 := by
  have ht : 0 ≤ n - 3 := by linarith
  have hw : 0 < 12 - u := by linarith
  have hp : 0 < u + (n - 3) * u * (12 - u) / 24 := by positivity
  linear_combination hp

end InverseScattering
