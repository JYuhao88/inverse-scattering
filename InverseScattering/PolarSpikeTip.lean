module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A uniform exponential lower bound for a polar spike -/

public section

set_option autoImplicit false

namespace InverseScattering

private theorem sq_div_two_le_cosh_sub_one {t : ℝ} (ht : 0 ≤ t) :
    t ^ 2 / 2 ≤ Real.cosh t - 1 := by
  have hhalf : 0 ≤ t / 2 := div_nonneg ht (by norm_num)
  have hsinh : t / 2 ≤ Real.sinh (t / 2) := Real.self_le_sinh_iff.mpr hhalf
  have hsq : (t / 2) ^ 2 ≤ Real.sinh (t / 2) ^ 2 := by
    exact pow_le_pow_left₀ hhalf hsinh 2
  have hcosh : Real.cosh t = 1 + 2 * Real.sinh (t / 2) ^ 2 := by
    calc
      Real.cosh t = Real.cosh (2 * (t / 2)) := by
        congr 1
        ring
      _ = 1 + 2 * Real.sinh (t / 2) ^ 2 := by
        rw [Real.cosh_two_mul, Real.cosh_sq]
        ring
  rw [hcosh]
  nlinarith only [hsq]

/-- The quadratic expression retained in the lower bound for the spike profile. -/
theorem polarSpikeTip_quadratic_lower {n t : ℝ} (hn : 0 < n) (ht : 0 ≤ t) :
    2 * Real.exp (n * t ^ 2 / 4 - t) ≤
      (1 + Real.exp (n * (Real.cosh t - 1))) * Real.exp (-t) := by
  let a := n * (Real.cosh t - 1)
  have ha : n * t ^ 2 / 4 ≤ a / 2 := by
    dsimp [a]
    nlinarith only [mul_le_mul_of_nonneg_left (sq_div_two_le_cosh_sub_one ht) hn.le]
  have ham : 2 * Real.exp (a / 2) ≤ 1 + Real.exp a := by
    have hexp : Real.exp a = Real.exp (a / 2) * Real.exp (a / 2) := by
      rw [← Real.exp_add]
      congr 1
      ring
    rw [hexp]
    nlinarith only [sq_nonneg (Real.exp (a / 2) - 1)]
  calc
    2 * Real.exp (n * t ^ 2 / 4 - t) ≤ 2 * Real.exp (a / 2 - t) := by
      exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (sub_le_sub_right ha t))
        (by norm_num)
    _ = (2 * Real.exp (a / 2)) * Real.exp (-t) := by rw [sub_eq_add_neg, Real.exp_add, mul_assoc]
    _ ≤ (1 + Real.exp a) * Real.exp (-t) :=
      mul_le_mul_of_nonneg_right ham (Real.exp_pos _).le

/-- Uniform strict lower bound on the exponential polar-tip profile. -/
theorem polarSpikeTip_profile_lower {n t : ℝ} (hn : 0 < n) (ht : 0 ≤ t) :
    2 * Real.exp (-1 / n) <
      (1 + Real.exp (n * (Real.cosh t - 1))) * Real.exp (-t) := by
  rcases ht.eq_or_lt with ht | ht
  · subst t
    have hneg : -1 / n < (0 : ℝ) := div_neg_of_neg_of_pos (by norm_num) hn
    have hexp : Real.exp (-1 / n) < 1 := Real.exp_lt_one_iff.mpr hneg
    rw [Real.cosh_zero, sub_self, mul_zero, neg_zero, Real.exp_zero, mul_one]
    linarith only [hexp]
  let a := n * (Real.cosh t - 1)
  have hpos : 0 < a := mul_pos hn (sub_pos.mpr (Real.one_lt_cosh.mpr ht.ne'))
  have hExp : 1 < Real.exp (a / 2) := by
    simpa using Real.exp_lt_exp.mpr (half_pos hpos)
  have ham : 2 * Real.exp (a / 2) < 1 + Real.exp a := by
    have hs : 0 < (Real.exp (a / 2) - 1) ^ 2 := pow_pos (sub_pos.mpr hExp) 2
    have hexp : Real.exp a = Real.exp (a / 2) * Real.exp (a / 2) := by
      rw [← Real.exp_add]
      congr 1
      ring
    rw [hexp]
    nlinarith only [hs]
  have hq : -1 / n ≤ n * t ^ 2 / 4 - t := by
    rw [div_le_iff₀ hn]
    nlinarith only [sq_nonneg (n * t - 2)]
  have ha : n * t ^ 2 / 4 ≤ a / 2 := by
    dsimp [a]
    nlinarith only [mul_le_mul_of_nonneg_left (sq_div_two_le_cosh_sub_one ht.le) hn.le]
  calc
    2 * Real.exp (-1 / n) ≤ 2 * Real.exp (a / 2 - t) := by
      exact mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.mpr (hq.trans (sub_le_sub_right ha t))) (by norm_num)
    _ = (2 * Real.exp (a / 2)) * Real.exp (-t) := by rw [sub_eq_add_neg, Real.exp_add, mul_assoc]
    _ < (1 + Real.exp a) * Real.exp (-t) :=
      mul_lt_mul_of_pos_right ham (Real.exp_pos _)

/-- The cap above the axial threshold lies within distance `6 / n` of the tip,
expressed using its squared radial and angular contributions. -/
theorem polarSpikeTip_cap_distance_sq {n r μ : ℝ} (hn : 4 ≤ n) (hr : 0 < r)
    (hr₂ : r ≤ 2) (hμ : μ ≤ 1) (hwall : r ≤ 1 + Real.exp (-n * (1 - μ)))
    (hheight : 2 * Real.exp (-1 / n) < r * μ) :
    (2 - r) ^ 2 + 4 * r * (1 - μ) < (6 / n) ^ 2 := by
  have hn₀ : 0 < n := by linarith
  let s := 1 / n
  let x := n * (1 - μ)
  have hs : 0 < s := one_div_pos.mpr hn₀
  have hs₄ : s ≤ 1 / 4 := by
    dsimp [s]
    exact one_div_le_one_div_of_le (by norm_num) hn
  have hx : 0 ≤ x := mul_nonneg hn₀.le (sub_nonneg.mpr hμ)
  have hrμ : r * μ ≤ r := by
    simpa using mul_le_mul_of_nonneg_left hμ hr.le
  have hExp : 1 - s < Real.exp (-1 / n) := by
    rw [neg_div]
    exact Real.one_sub_lt_exp_neg hs.ne'
  have hRad : 2 - 2 * s < r := by linarith only [hExp, hheight, hrμ]
  have hwall' : r ≤ 1 + Real.exp (-x) := by simpa [x, neg_mul] using hwall
  have hgap : 1 - 2 * s < Real.exp (-x) := by linarith only [hwall', hRad]
  have hbound : x < 4 * s := by
    by_contra! hcontra
    have hprod : 1 ≤ (1 - 2 * s) * (1 + x) := by
      have h1 : 0 ≤ (1 - 2 * s) * (x - 4 * s) :=
        mul_nonneg (by linarith only [hs₄]) (sub_nonneg.mpr hcontra)
      have h2 : 0 ≤ s * (1 - 4 * s) := mul_nonneg hs.le (by linarith only [hs₄])
      nlinarith only [h1, h2]
    have hExpProd : Real.exp (-x) * (1 + x) ≤ 1 := by
      have h := mul_le_mul_of_nonneg_left (Real.add_one_le_exp x) (Real.exp_pos (-x)).le
      rwa [add_comm x, ← Real.exp_add, neg_add_cancel, Real.exp_zero] at h
    exact (not_lt_of_ge hExpProd)
      (hprod.trans_lt (mul_lt_mul_of_pos_right hgap (by linarith only [hx])))
  have hns : n * s = 1 := by dsimp [s]; field_simp
  have hsx : s * x = 1 - μ := by
    dsimp only [x]
    rw [← mul_assoc, mul_comm s n, hns, one_mul]
  have hangle : 1 - μ < 4 * s ^ 2 := by
    calc
      1 - μ = s * x := hsx.symm
      _ < s * (4 * s) := mul_lt_mul_of_pos_left hbound hs
      _ = 4 * s ^ 2 := by ring
  have hradSq : (2 - r) ^ 2 < (2 * s) ^ 2 :=
    (sq_lt_sq₀ (sub_nonneg.mpr hr₂) (by positivity)).2 (by linarith only [hRad])
  have hangSq : 4 * r * (1 - μ) < 32 * s ^ 2 := by
    calc
      4 * r * (1 - μ) ≤ 8 * (1 - μ) :=
        mul_le_mul_of_nonneg_right (by linarith only [hr₂]) (sub_nonneg.mpr hμ)
      _ < 8 * (4 * s ^ 2) := mul_lt_mul_of_pos_left hangle (by norm_num)
      _ = 32 * s ^ 2 := by ring
  have hScale : 6 / n = 6 * s := by dsimp [s]; ring
  rw [hScale]
  nlinarith only [hradSq, hangSq]

end InverseScattering
