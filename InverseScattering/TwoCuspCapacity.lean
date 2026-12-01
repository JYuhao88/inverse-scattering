module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Exact local clearance and geometry for two finite cusp probes -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- At height (s+ieta-it^3), the vanishing radicand in the explicit wall
has a third-order factor and a nonzero unit at (t=0). -/
theorem twoCusp_height_radicand (s η t : ℂ) :
    ((s + Complex.I * η - Complex.I * t ^ 3 - s) ^ 2 + η ^ 2) =
      t ^ 3 * (2 * η - t ^ 3) := by
  linear_combination (η ^ 2 - 2 * η * t ^ 3 + t ^ 6) * Complex.I_mul_I

/-- The square-root factor multiplying the cusp coefficient cannot vanish. -/
theorem twoCusp_baseRadicand_re {s η : ℝ} (hs : s ^ 2 = 1) :
    (4 - ((s : ℂ) + Complex.I * (η : ℂ)) ^ 2).re = 3 + η ^ 2 := by
  simp only [pow_two, Complex.sub_re, Complex.add_re, Complex.mul_re,
    Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re,
    Complex.I_im, zero_mul, one_mul, mul_zero, sub_zero, zero_add, add_zero]
  norm_num
  nlinarith only [hs]

/-- At each marked real height the explicit radius is greater than (5/2),
uniformly in the chosen positive cusp offset. -/
theorem twoCusp_mark_radius_gt (η : ℝ) :
    (5 / 2 : ℝ) < √(3 : ℝ) *
      (1 + (η ^ (2 : ℕ)) ^ (2 / 3 : ℝ) + (4 + η ^ (2 : ℕ)) ^ (2 / 3 : ℝ)) := by
  have hroot : (3 / 2 : ℝ) < √(3 : ℝ) := by
    apply (sq_lt_sq₀ (by norm_num) (Real.sqrt_nonneg _)).mp
    rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]
    norm_num
  have hfirst := Real.rpow_nonneg (sq_nonneg η) (2 / 3 : ℝ)
  have hSecond := Real.one_le_rpow
    (show (1 : ℝ) ≤ 4 + η ^ (2 : ℕ) by nlinarith only [sq_nonneg η])
    (show (0 : ℝ) ≤ 2 / 3 by norm_num)
  have hBracket : (2 : ℝ) ≤
      1 + (η ^ (2 : ℕ)) ^ (2 / 3 : ℝ) + (4 + η ^ (2 : ℕ)) ^ (2 / 3 : ℝ) := by
    linarith only [hfirst, hSecond]
  nlinarith only [hroot, mul_le_mul_of_nonneg_left hBracket (Real.sqrt_nonneg (3 : ℝ))]

/-- The component estimates for the real square-root factor and the two
fractional factors keep the full meridian displacement inside (1/16). -/
theorem twoCusp_path_displacement {F F₀ B B₀ C C₀ : ℂ}
    (hF : ‖F - F₀‖ < 2 * (1 / 1024 : ℝ)) (hF₀ : ‖F₀‖ < 2)
    (hBracket : ‖1 + B + C‖ < 5)
    (hB : ‖B - B₀‖ ≤ 1 / 1024) (hC : ‖C - C₀‖ ≤ 5 / 1024) :
    ‖F * (1 + B + C) - F₀ * (1 + B₀ + C₀)‖ + (1 / 1024 : ℝ) < 1 / 16 := by
  have hdiff : F * (1 + B + C) - F₀ * (1 + B₀ + C₀) =
      (F - F₀) * (1 + B + C) + F₀ * ((B - B₀) + (C - C₀)) := by ring
  rw [hdiff]
  have hleft : ‖(F - F₀) * (1 + B + C)‖ ≤ 10 / 1024 := by
    rw [norm_mul]
    nlinarith only [mul_le_mul hF.le hBracket.le (norm_nonneg _) (by positivity : 0 ≤ 2 * (1 / 1024 : ℝ))]
  have hright : ‖F₀ * ((B - B₀) + (C - C₀))‖ ≤ 12 / 1024 := by
    rw [norm_mul]
    have hsum : ‖(B - B₀) + (C - C₀)‖ ≤ 6 / 1024 := by
      linarith only [norm_add_le (B - B₀) (C - C₀), hB, hC]
    nlinarith only [mul_le_mul hF₀.le hsum (norm_nonneg _) (by norm_num : (0 : ℝ) ≤ 2)]
  linarith only [norm_add_le ((F - F₀) * (1 + B + C))
    (F₀ * ((B - B₀) + (C - C₀))), hleft, hright]

/-- A scalar meridian displacement of at most one quarter of the real source
distance keeps the squared complex distance uniformly in the right half-plane. -/
theorem twoCusp_source_radicand_clearance {a b c d : ℝ} {u v : ℂ}
    (hd : 0 < d) (hsource : d ^ 2 = a ^ 2 + b ^ 2 + c ^ 2)
    (hpath : ‖u‖ + ‖v‖ ≤ d / 4) :
    (7 / 16 : ℝ) * d ^ 2 ≤
      (((a : ℂ) + u) ^ 2 + ((b : ℂ) + v) ^ 2 + (c : ℂ) ^ 2).re := by
  have ha : |a| ≤ d := by
    apply (sq_le_sq₀ (abs_nonneg _) hd.le).mp
    rw [sq_abs]
    nlinarith only [hsource, sq_nonneg b, sq_nonneg c]
  have hb : |b| ≤ d := by
    apply (sq_le_sq₀ (abs_nonneg _) hd.le).mp
    rw [sq_abs]
    nlinarith only [hsource, sq_nonneg a, sq_nonneg c]
  have hdifference : ((↑a + u) ^ 2 + (↑b + v) ^ 2 + (↑c : ℂ) ^ 2) - (d : ℂ) ^ 2 =
      2 * (a : ℂ) * u + 2 * (b : ℂ) * v + u ^ 2 + v ^ 2 := by
    have hre := congrArg Complex.ofReal hsource
    push_cast at hre
    linear_combination -hre
  have hnorm : ‖2 * (a : ℂ) * u + 2 * (b : ℂ) * v + u ^ 2 + v ^ 2‖ ≤
      2 * d * (‖u‖ + ‖v‖) + (‖u‖ + ‖v‖) ^ 2 := by
    calc
      _ ≤ ‖2 * (a : ℂ) * u‖ + ‖2 * (b : ℂ) * v‖ + ‖u ^ 2‖ + ‖v ^ 2‖ := by
        have h₁ := norm_add_le (2 * (a : ℂ) * u) (2 * (b : ℂ) * v)
        have h₂ := norm_add_le (2 * (a : ℂ) * u + 2 * (b : ℂ) * v) (u ^ 2)
        have h₃ := norm_add_le (2 * (a : ℂ) * u + 2 * (b : ℂ) * v + u ^ 2) (v ^ 2)
        linarith only [h₁, h₂, h₃]
      _ ≤ _ := by
        simp only [norm_mul, norm_pow, Complex.norm_two, Complex.norm_real, Real.norm_eq_abs]
        nlinarith only [mul_le_mul_of_nonneg_right ha (norm_nonneg u),
          mul_le_mul_of_nonneg_right hb (norm_nonneg v),
          mul_nonneg (norm_nonneg u) (norm_nonneg v)]
  have hnorm' : ‖2 * (a : ℂ) * u + 2 * (b : ℂ) * v + u ^ 2 + v ^ 2‖ ≤
      (9 / 16 : ℝ) * d ^ 2 := by
    have hnonneg : 0 ≤ ‖u‖ + ‖v‖ := add_nonneg (norm_nonneg _) (norm_nonneg _)
    have hsq := (sq_le_sq₀ hnonneg (by positivity : 0 ≤ d / 4)).2 hpath
    linarith only [hnorm, hsq, mul_le_mul_of_nonneg_left hpath (by positivity : 0 ≤ 2 * d)]
  rw [← hdifference] at hnorm'
  have him := (Complex.abs_re_le_norm _).trans hnorm'
  have hdreal : ((d : ℂ) ^ 2).re = d ^ 2 := by
    rw [← Complex.ofReal_pow, Complex.ofReal_re]
  rw [Complex.sub_re, hdreal] at him
  linarith only [(abs_le.mp him).1]

/-- Two observed ray hits give a projection disk of definite radius in at
least one of the horizontal-annulus or vertical-rectangle constructions. -/
theorem twoCusp_projection_disk_radius {m M zLow zHigh : ℝ}
    (hM : 9 / 4 ≤ M) (hz : 3 / 2 ≤ zHigh - zLow) :
    (3 / 4 : ℝ) ≤ (M - m) / 2 ∨
      (3 / 4 : ℝ) ≤ min m ((zHigh - zLow) / 2) := by
  by_cases hm : m < 3 / 4
  · left
    linarith only [hM, hm]
  · right
    exact le_min (le_of_not_gt hm) (by linarith only [hz])

end InverseScattering
