module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Four sections of a straight tube

The gaps between consecutive sections are a, b, c. The inputs are the two
modal equations along a sequence of positive exponents tending to infinity.
The analytic continuation and the choice of this sequence are external.
-/

public section

open Filter Topology Real

set_option autoImplicit false

namespace InverseScattering.TubeRatio

/-- Eliminate the two modal amplitudes from the third and fourth trace equations. -/
theorem eliminate {A B C D u v x y z w : ℝ}
    (hu : u ≠ 0) (hAD : A * D ≠ 0) (hyz : y * z ≠ 0)
    (h₃ : A * u * x + B * v * y = 0)
    (h₄ : C * u * z + D * v * w = 0) :
    x * w / (y * z) = C * B / (A * D) := by
  apply (div_eq_div_iff hyz hAD).2
  apply mul_left_cancel₀ hu
  linear_combination D * w * h₃ - B * y * h₄

/-- The exact excess of the numerator over the denominator. -/
theorem sinh_difference (x y z : ℝ) :
    sinh (x + y) * sinh (y + z) - sinh y * sinh (x + y + z) =
      sinh x * sinh z := by
  calc
    _ = sinh x * sinh z * (cosh y ^ 2 - sinh y ^ 2) := by
      simp only [sinh_add, cosh_add]
      ring
    _ = _ := by rw [cosh_sq_sub_sinh_sq, mul_one]

/-- With strictly ordered sections the ratio is strictly greater than one. -/
theorem one_lt_ratio {a b c m : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hm : 0 < m) :
    1 < sinh ((a + b) * m) * sinh ((b + c) * m) /
      (sinh (b * m) * sinh ((a + b + c) * m)) := by
  have hp := mul_pos (sinh_pos_iff.mpr (mul_pos hb hm))
    (sinh_pos_iff.mpr (mul_pos (add_pos (add_pos ha hb) hc) hm))
  rw [lt_div_iff₀ hp, one_mul, ← sub_pos]
  simp only [add_mul, sinh_difference]
  exact mul_pos (sinh_pos_iff.mpr (mul_pos ha hm)) (sinh_pos_iff.mpr (mul_pos hc hm))

private theorem rescale (x m : ℝ) :
    1 - exp (-(x + x) * m) = 2 * exp (-(x * m)) * sinh (x * m) := by
  rw [sinh_eq]
  calc
    _ = exp (-(x * m)) * exp (x * m) - exp (-(x * m)) * exp (-(x * m)) := by
      rw [← exp_add, ← exp_add, neg_add_cancel, exp_zero]
      rw [show -(x + x) * m = -(x * m) + -(x * m) by ring]
    _ = _ := by ring

private theorem rescale_pair (x y m : ℝ) :
    (1 - exp (-(x + x) * m)) * (1 - exp (-(y + y) * m)) =
      (4 * exp (-((x + y) * m))) * (sinh (x * m) * sinh (y * m)) := by
  rw [rescale, rescale, show -((x + y) * m) = -(x * m) + -(y * m) by ring, exp_add]
  ring

/-- The common exponential factor cancels for the two pairs of lengths. -/
theorem ratio_tendsto {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    {μ : ℕ → ℝ} (hμ : Tendsto μ atTop atTop) :
    Tendsto (fun n => sinh ((a + b) * μ n) * sinh ((b + c) * μ n) /
      (sinh (b * μ n) * sinh ((a + b + c) * μ n))) atTop (𝓝 1) := by
  have lim (x : ℝ) (hx : 0 < x) :
      Tendsto (fun n => 1 - exp (-(x + x) * μ n)) atTop (𝓝 1) := by
    have h : Tendsto (fun n => exp (-(x + x) * μ n)) atTop (𝓝 0) :=
      tendsto_exp_atBot.comp (hμ.const_mul_atTop_of_neg (neg_lt_zero.mpr (add_pos hx hx)))
    simpa only [sub_zero] using h.const_sub 1
  have hnum := (lim _ (add_pos ha hb)).mul (lim _ (add_pos hb hc))
  have hden := (lim _ hb).mul (lim _ (add_pos (add_pos ha hb) hc))
  have hlim := hnum.div hden (mul_ne_zero one_ne_zero one_ne_zero)
  rw [one_mul, div_one] at hlim
  refine hlim.congr' (Eventually.of_forall fun n => ?_)
  simp only [Pi.div_apply]
  rw [rescale_pair, rescale_pair, show a + b + (b + c) = b + (a + b + c) by ring]
  exact mul_div_mul_left _ _ (mul_ne_zero (by norm_num : (4 : ℝ) ≠ 0) (exp_pos _).ne')

/-- Along an unbounded modal sequence the same two trace equations cannot hold. -/
theorem no_four_sections {a b c A B C D : ℝ} {μ u v : ℕ → ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hAD : A * D ≠ 0)
    (hμ : Tendsto μ atTop atTop) (hm : ∀ n, 0 < μ n) (hu : ∀ n, u n ≠ 0)
    (h₃ : ∀ n, A * u n * sinh ((a + b) * μ n) + B * v n * sinh (b * μ n) = 0)
    (h₄ : ∀ n, C * u n * sinh ((a + b + c) * μ n) + D * v n * sinh ((b + c) * μ n) = 0) :
    False := by
  have heq (n : ℕ) := eliminate (hu n) hAD
    (mul_pos (sinh_pos_iff.mpr (mul_pos hb (hm n)))
      (sinh_pos_iff.mpr (mul_pos (add_pos (add_pos ha hb) hc) (hm n)))).ne'
    (h₃ n) (h₄ n)
  have hone : 1 = C * B / (A * D) :=
    tendsto_nhds_unique_of_forall (ratio_tendsto ha hb hc hμ) tendsto_const_nhds heq
  exact (one_lt_ratio ha hb hc (hm 0)).ne (hone.trans (heq 0).symm)

end InverseScattering.TubeRatio
