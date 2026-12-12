module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Complex axial continuation and the transverse barrier

For a source at transverse separation ρ and longitudinal offset b, write
(a + i c)² = ρ² + (b + i t)². No sign for the square root is imposed.
In the cutoff lemma, r and u refer to the transverse and longitudinal
coordinates of a source attaining the minimum modulus of the squared distance.
-/

public section

set_option autoImplicit false

namespace InverseScattering

theorem axialSource_identity {ρ b t a c : ℝ}
    (hre : a ^ 2 - c ^ 2 = ρ ^ 2 + b ^ 2 - t ^ 2) (him : a * c = b * t) :
    (t ^ 2 - c ^ 2) * (t ^ 2 + a ^ 2) = t ^ 2 * ρ ^ 2 := by
  linear_combination t ^ 2 * hre - (a * c + b * t) * him

theorem axialSource_no_gain {ρ b t a c : ℝ}
    (hre : a ^ 2 - c ^ 2 = ρ ^ 2 + b ^ 2 - t ^ 2) (him : a * c = b * t) :
    |c| ≤ |t| ∧ a ^ 2 ≤ ρ ^ 2 + b ^ 2 := by
  have h : c ^ 2 ≤ t ^ 2 := by
    by_cases h0 : t ^ 2 + a ^ 2 = 0
    · nlinarith [sq_nonneg ρ, sq_nonneg b]
    have hp : 0 < t ^ 2 + a ^ 2 :=
      lt_of_le_of_ne (by positivity) (Ne.symm h0)
    have hn : 0 ≤ (t ^ 2 - c ^ 2) * (t ^ 2 + a ^ 2) := by
      rw [axialSource_identity hre him]
      positivity
    exact sub_nonneg.mp (nonneg_of_mul_nonneg_left hn hp)
  exact ⟨sq_le_sq.mp h, by linarith⟩

theorem axialSource_cutoff {δ D r u t b : ℝ}
    (hδ : 0 < δ) (hD : 0 ≤ D) (hr : δ ≤ r) (hr' : r ≤ D + δ)
    (hd : |b - u| ≤ D)
    (hRe : |r ^ 2 + u ^ 2 - t ^ 2| ≤ δ ^ 2 / 2)
    (hIm : |2 * u * t| ≤ δ ^ 2 / 2) :
    δ ≤ Real.sqrt 2 * |t| ∧ t ^ 2 ≤ 2 * (D + δ) ^ 2 ∧ |b| ≤ D + δ := by
  have ht : δ ^ 2 ≤ 2 * t ^ 2 := by
    nlinarith [(abs_le.mp hRe).2, sq_nonneg u]
  have ht' : δ ≤ Real.sqrt 2 * |t| := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow, Real.sq_sqrt (by norm_num), sq_abs]
    exact ht
  have hw : δ ≤ 2 * |t| := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow, sq_abs]
    nlinarith [sq_nonneg t]
  rw [abs_mul, abs_mul, abs_of_pos (show (0:ℝ) < 2 by norm_num)] at hIm
  have hu : |u| ≤ δ / 2 := by
    apply le_of_mul_le_mul_left _ hδ
    nlinarith [mul_le_mul_of_nonneg_right hw (abs_nonneg u)]
  have hu2 := pow_le_pow_left₀ (abs_nonneg u) hu 2
  rw [sq_abs] at hu2
  refine ⟨ht', ?_, ?_⟩
  · nlinarith [(abs_le.mp hRe).1, pow_le_pow_left₀ (le_trans hδ.le hr) hr' 2]
  · calc
      |b| = |b - u + u| := by rw [sub_add_cancel]
      _ ≤ |b - u| + |u| := abs_add_le _ _
      _ ≤ D + δ := by linarith

theorem axialSource_barrier {δ D ρ b t a c : ℝ}
    (hδ : 0 < δ) (hD : 0 ≤ D)
    (hr : δ ≤ ρ) (hr' : ρ ≤ D + δ)
    (ht : δ ≤ Real.sqrt 2 * |t|) (ht' : t ^ 2 ≤ 2 * (D + δ) ^ 2)
    (hb : |b| ≤ D + δ)
    (hre : a ^ 2 - c ^ 2 = ρ ^ 2 + b ^ 2 - t ^ 2) (him : a * c = b * t) :
    δ ^ 3 / (8 * Real.sqrt 2 * (D + δ) ^ 2) ≤ |t| - |c| := by
  obtain ⟨hct, ha⟩ := axialSource_no_gain hre him
  have hp : 0 < |t| := by
    by_contra! h
    have := mul_nonpos_of_nonneg_of_nonpos (Real.sqrt_nonneg 2) h
    linarith
  have hR : 0 < D + δ := by positivity
  have hr2 := pow_le_pow_left₀ (le_trans hδ.le hr) hr' 2
  have hb2 := pow_le_pow_left₀ (abs_nonneg b) hb 2
  rw [sq_abs] at hb2
  have h4 : t ^ 2 + a ^ 2 ≤ 4 * (D + δ) ^ 2 := by linarith
  have hId : (|t| - |c|) * ((|t| + |c|) * (t ^ 2 + a ^ 2)) = t ^ 2 * ρ ^ 2 := by
    rw [← mul_assoc, mul_comm (|t| - |c|), ← sq_sub_sq, sq_abs, sq_abs, axialSource_identity hre him]
  have hMain : δ ^ 2 * |t| ≤ (|t| - |c|) * (8 * (D + δ) ^ 2) := by
    apply le_of_mul_le_mul_right _ hp
    calc
      _ = t ^ 2 * δ ^ 2 := by rw [mul_assoc, ← sq, sq_abs, mul_comm]
      _ ≤ t ^ 2 * ρ ^ 2 := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ hδ.le hr 2) (sq_nonneg t)
      _ = _ := hId.symm
      _ ≤ (|t| - |c|) * ((2 * |t|) * (4 * (D + δ) ^ 2)) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul (by linarith) h4 (by positivity) (by positivity)) (sub_nonneg.mpr hct)
      _ = _ := by ring
  apply (div_le_iff₀ (by positivity : 0 < 8 * Real.sqrt 2 * (D + δ) ^ 2)).2
  calc
    δ ^ 3 = δ ^ 2 * δ := by ring
    _ ≤ δ ^ 2 * (Real.sqrt 2 * |t|) := mul_le_mul_of_nonneg_left ht (sq_nonneg δ)
    _ = Real.sqrt 2 * (δ ^ 2 * |t|) := by ring
    _ ≤ Real.sqrt 2 * ((|t| - |c|) * (8 * (D + δ) ^ 2)) :=
      mul_le_mul_of_nonneg_left hMain (Real.sqrt_nonneg _)
    _ = _ := by ring

/-- Convert the upper estimate for the normalized source integral to an exclusion. -/
theorem axialSource_threshold {δ k M g loss : ℝ}
    (hδ : 0 < δ) (hk : 0 < k) (hM : 0 ≤ M) (hloss : g ≤ loss)
    (hIntegral : 1 ≤ Real.sqrt 2 * M / δ * Real.exp (-k * loss))
    (hStrict : Real.sqrt 2 * M < δ * Real.exp (k * g)) : False := by
  have he : Real.exp (-k * loss) ≤ (Real.exp (k * g))⁻¹ := by
    rw [← Real.exp_neg]
    exact Real.exp_le_exp.mpr (by nlinarith)
  have h1 := hIntegral.trans (mul_le_mul_of_nonneg_left he (by positivity))
  rw [← div_eq_mul_inv] at h1
  have h2 := (le_div_iff₀ (Real.exp_pos _)).mp h1
  have h3 := (le_div_iff₀ hδ).mp h2
  linarith


/-- The loss used for a fixed tube clearance is monotone, even with D = 0. -/
theorem axialSource_monotone {δ D x : ℝ} (hx : 0 < x) (hD : 0 ≤ D) (hxδ : x ≤ δ) :
    x ^ 3 / (8 * Real.sqrt 2 * (D + x) ^ 2) ≤
      δ ^ 3 / (8 * Real.sqrt 2 * (D + δ) ^ 2) := by
  have hδ := lt_of_lt_of_le hx hxδ
  have hratio : x / (D + x) ≤ δ / (D + δ) := by
    apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
    nlinarith
  have he := pow_le_pow_left₀ (by positivity : 0 ≤ x / (D + x)) hratio 2
  have hm := mul_le_mul hxδ he (sq_nonneg _) hδ.le
  have h := div_le_div_of_nonneg_right hm
    (by positivity : (0:ℝ) ≤ 8 * Real.sqrt 2)
  calc
    _ = x * (x / (D + x)) ^ 2 / (8 * Real.sqrt 2) := by field_simp
    _ ≤ δ * (δ / (D + δ)) ^ 2 / (8 * Real.sqrt 2) := h
    _ = _ := by field_simp

/-- At a putative cutoff source (r,u), the normalized contribution from
any source (ρ,b), multiplied by the total mass M, is strictly less than 1. -/
theorem axialSource_exclusion {x δ D k M r u t ρ b a c : ℝ}
    (hx : 0 < x) (hxδ : x ≤ δ) (hD : 0 ≤ D) (hk : 0 < k) (hM : 0 ≤ M)
    (hr : δ ≤ r) (hr' : r ≤ D + δ) (hd : |b - u| ≤ D)
    (hRe : |r ^ 2 + u ^ 2 - t ^ 2| ≤ δ ^ 2 / 2)
    (hIm : |2 * u * t| ≤ δ ^ 2 / 2)
    (hρ : δ ≤ ρ) (hρ' : ρ ≤ D + δ)
    (hre : a ^ 2 - c ^ 2 = ρ ^ 2 + b ^ 2 - t ^ 2) (him : a * c = b * t)
    (hStrict : Real.sqrt 2 * M <
      x * Real.exp (k * (x ^ 3 / (8 * Real.sqrt 2 * (D + x) ^ 2)))) :
    Real.sqrt 2 * M / δ * Real.exp (-k * (|t| - |c|)) < 1 := by
  have hδ := lt_of_lt_of_le hx hxδ
  obtain ⟨ht, ht', hb⟩ := axialSource_cutoff hδ hD hr hr' hd hRe hIm
  have hloss := (axialSource_monotone hx hD hxδ).trans
    (axialSource_barrier hδ hD hρ hρ' ht ht' hb hre him)
  apply lt_of_not_ge
  intro h
  have h' := h.trans (mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_left (by positivity) hx hxδ) (Real.exp_pos _).le)
  exact axialSource_threshold hx hk hM hloss h' hStrict

/-- Loss of control of a complex incident wave is bounded by a multiplicative
factor exp(k y (D + R)).  The first disjunct is escape through the outer
cutoff, and the second is failure of the strict root barrier at support H. -/
theorem axialSource_imaginary_lower {k y D R m H loss : ℝ}
    (hk : 0 < k) (hy : 0 ≤ y) (hD : 0 ≤ D) (hR : 0 < R) (hm : 0 < m) (hH : 0 < H)
    (hescape : 2 ≤ Real.exp (k * y * (D + R)) ∨
      H * Real.exp (k * loss) ≤ Real.sqrt 2 * m * Real.exp (k * y * (D + R))) :
    max 0 (min (Real.log 2) (Real.log (H / (Real.sqrt 2 * m)) + k * loss)) /
      (k * (D + R)) ≤ y := by
  have hp : 0 < Real.sqrt 2 * m := by positivity
  apply (div_le_iff₀ (by positivity : 0 < k * (D + R))).mpr
  rw [show y * (k * (D + R)) = k * y * (D + R) by ring]
  refine max_le (by positivity) ?_
  rcases hescape with h | h
  · apply min_le_of_left_le
    simpa only [Real.log_exp] using Real.log_le_log (by norm_num : (0:ℝ) < 2) h
  · apply min_le_of_right_le
    have h' : H / (Real.sqrt 2 * m) * Real.exp (k * loss) ≤
        Real.exp (k * y * (D + R)) := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hp]
      simpa only [mul_comm (Real.sqrt 2 * m)] using h
    have hh := Real.log_le_log (by positivity) h'
    rw [Real.log_mul (by positivity) (by positivity), Real.log_exp, Real.log_exp] at hh
    exact hh

/-- Transfer a nonnegative lower bound on |Im z| to the calibrated gap.
The geometric and PDE hypotheses enter through the last two inequalities. -/
theorem axialSource_gap_lower {G C x y b : ℝ} (hC : 0 ≤ C) (hb : 0 ≤ b)
    (hxy : x ^ 2 = 1 + y ^ 2) (hlower : b ≤ y)
    (hgap : C * (x ^ 2 * y ^ 2) ≤ G) :
    C * ((1 + b ^ 2) * b ^ 2) ≤ G := by
  have hs := pow_le_pow_left₀ hb hlower 2
  apply le_trans _ hgap
  apply mul_le_mul_of_nonneg_left _ hC
  rw [hxy]
  exact mul_le_mul (by linarith) hs (by positivity) (by positivity)

end InverseScattering
