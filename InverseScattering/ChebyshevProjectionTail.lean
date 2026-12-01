module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Algebra.Polynomial

/-! # Angular projection bounds from Chebyshev approximation -/

public section

open Set MeasureTheory
open scoped BigOperators Polynomial

namespace InverseScattering

/-- The actual Chebyshev factor is bounded by one throughout the interval. -/
theorem norm_chebyshev_eval_le_one {x : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1) (n : ℕ) :
    ‖(Polynomial.Chebyshev.T ℝ (n : ℤ)).eval x‖ ≤ 1 := by
  rw [← Real.cos_arccos hx.1 hx.2, Polynomial.Chebyshev.T_real_cos]
  exact Real.abs_cos_le_one _

/-- A geometric coefficient bound gives a uniform bound for the actual Chebyshev tail. -/
theorem norm_sub_chebyshev_partial_sum_le {f : ℝ → ℂ} {a : ℕ → ℂ} {M r : ℝ}
    (hr : 0 ≤ r) (hr₁ : r < 1)
    (ha : ∀ n, ‖a n‖ ≤ M * r ^ n)
    (hsum : ∀ x ∈ Icc (-1 : ℝ) 1,
      HasSum (fun n : ℕ => ((Polynomial.Chebyshev.T ℝ (n : ℤ)).eval x) • a n) (f x))
    (l : ℕ) {x : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1) :
    ‖f x - ∑ n ∈ Finset.range l,
      ((Polynomial.Chebyshev.T ℝ (n : ℤ)).eval x) • a n‖ ≤ M * r ^ l / (1 - r) := by
  let c (n : ℕ) : ℂ := ((Polynomial.Chebyshev.T ℝ (n : ℤ)).eval x) • a n
  have hc (n : ℕ) : ‖c n‖ ≤ M * r ^ n := by
    change ‖((Polynomial.Chebyshev.T ℝ (n : ℤ)).eval x) • a n‖ ≤ _
    rw [norm_smul]
    exact (mul_le_of_le_one_left (norm_nonneg _) (norm_chebyshev_eval_le_one hx n)).trans (ha n)
  have hcSum : HasSum c (f x) := hsum x hx
  have hsplit : (∑ n ∈ Finset.range l, c n) + (∑' n : ℕ, c (n + l)) = f x := by
    rw [hcSum.summable.sum_add_tsum_nat_add l, hcSum.tsum_eq]
  have hremainder : f x - ∑ n ∈ Finset.range l, c n = ∑' n : ℕ, c (n + l) := by
    rw [← hsplit, add_sub_cancel_left]
  have hmajor (n : ℕ) : ‖c (n + l)‖ ≤ (M * r ^ l) * r ^ n := by
    calc
      _ ≤ M * r ^ (n + l) := hc _
      _ = _ := by rw [add_comm n l, pow_add, mul_assoc]
  have hgeom := (summable_geometric_of_lt_one hr hr₁).mul_left (M * r ^ l)
  have hnorm := Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hmajor hgeom
  change ‖f x - ∑ n ∈ Finset.range l, c n‖ ≤ _
  rw [hremainder]
  calc
    _ ≤ ∑' n : ℕ, ‖c (n + l)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' n : ℕ, (M * r ^ l) * r ^ n := hnorm.tsum_le_tsum hmajor hgeom
    _ = _ := by rw [tsum_mul_left, tsum_geometric_of_lt_one hr hr₁, div_eq_mul_inv]

/-- A normalized zonal projection is bounded by the uniform approximation error times
its dimension factor. Orthogonality and the unit kernel bound are explicit inputs. -/
theorem norm_zonal_projection_le_of_uniform_error {l : ℕ} {f g : ℝ → ℂ}
    {P : ℝ → ℝ} {e : ℝ} (hf : ContinuousOn f (Icc (-1 : ℝ) 1))
    (hg : ContinuousOn g (Icc (-1 : ℝ) 1)) (hP : ContinuousOn P (Icc (-1 : ℝ) 1))
    (hunit : ∀ x ∈ Icc (-1 : ℝ) 1, ‖P x‖ ≤ 1)
    (horth : (∫ x in (-1 : ℝ)..1, P x • g x) = 0)
    (herr : ∀ x ∈ Icc (-1 : ℝ) 1, ‖f x - g x‖ ≤ e) :
    ‖(((2 * (l : ℝ) + 1) / 2) : ℝ) • (∫ x in (-1 : ℝ)..1, P x • f x)‖ ≤
      (2 * (l : ℝ) + 1) * e := by
  have hI (h : ℝ → ℂ) (hh : ContinuousOn h (Icc (-1 : ℝ) 1)) :
      IntervalIntegrable (fun x => P x • h x) volume (-1) 1 := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le (show (-1 : ℝ) ≤ 1 by norm_num)]
    exact hP.smul hh
  have hrel : (∫ x in (-1 : ℝ)..1, P x • (f x - g x)) =
      (∫ x in (-1 : ℝ)..1, P x • f x) := by
    simp only [smul_sub]
    rw [intervalIntegral.integral_sub (hI f hf) (hI g hg), horth, sub_zero]
  have hb : ‖∫ x in (-1 : ℝ)..1, P x • (f x - g x)‖ ≤ e * 2 := by
    have h := intervalIntegral.norm_integral_le_of_norm_le_const
      (a := (-1 : ℝ)) (b := (1 : ℝ)) (f := fun x => P x • (f x - g x))
      (C := e) (fun x hx => by
        have hx' : x ∈ Icc (-1 : ℝ) 1 := by
          simpa [uIcc_of_le (show (-1 : ℝ) ≤ 1 by norm_num)] using uIoc_subset_uIcc hx
        rw [norm_smul]
        exact (mul_le_of_le_one_left (norm_nonneg _) (hunit x hx')).trans (herr x hx'))
    convert h using 1
    norm_num
  rw [← hrel, norm_smul, Real.norm_of_nonneg (by positivity)]
  calc
    _ ≤ ((2 * (l : ℝ) + 1) / 2) * (e * 2) := mul_le_mul_of_nonneg_left hb (by positivity)
    _ = _ := by ring


/-- Chebyshev coefficients with geometric decay yield the same decay of the orthogonal
projection, up to the angular dimension factor. -/
theorem norm_zonal_projection_le_of_chebyshev_tail {f : ℝ → ℂ} {a : ℕ → ℂ}
    {P : ℝ → ℝ} {M r : ℝ} (l : ℕ)
    (hf : ContinuousOn f (Icc (-1 : ℝ) 1)) (hP : ContinuousOn P (Icc (-1 : ℝ) 1))
    (hunit : ∀ x ∈ Icc (-1 : ℝ) 1, ‖P x‖ ≤ 1)
    (horth : ∀ p : ℝ[X], p.natDegree < l →
      (∫ x in (-1 : ℝ)..1, P x * p.eval x) = 0)
    (hr : 0 ≤ r) (hr₁ : r < 1)
    (ha : ∀ n, ‖a n‖ ≤ M * r ^ n)
    (hsum : ∀ x ∈ Icc (-1 : ℝ) 1,
      HasSum (fun n : ℕ => ((Polynomial.Chebyshev.T ℝ (n : ℤ)).eval x) • a n) (f x)) :
    ‖(((2 * (l : ℝ) + 1) / 2) : ℝ) • (∫ x in (-1 : ℝ)..1, P x • f x)‖ ≤
      (2 * (l : ℝ) + 1) * (M * r ^ l / (1 - r)) := by
  let T (n : ℕ) := Polynomial.Chebyshev.T ℝ (n : ℤ)
  let g (x : ℝ) := ∑ n ∈ Finset.range l, (T n).eval x • a n
  have hc (n : ℕ) : Continuous (fun x => (T n).eval x • a n) :=
    (T n).continuous.smul continuous_const
  have hg : ContinuousOn g (Icc (-1 : ℝ) 1) :=
    (continuous_finsetSum _ fun n _ => hc n).continuousOn
  refine norm_zonal_projection_le_of_uniform_error hf hg hP hunit ?_ ?_
  · change (∫ x in (-1 : ℝ)..1, P x • ∑ n ∈ Finset.range l, (T n).eval x • a n) = 0
    simp only [Finset.smul_sum, smul_smul]
    rw [intervalIntegral.integral_finsetSum]
    · apply Finset.sum_eq_zero
      intro n hn
      rw [intervalIntegral.integral_smul_const, horth (T n), zero_smul]
      simpa [T, Polynomial.Chebyshev.natDegree_T] using Finset.mem_range.mp hn
    · intro n _
      apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le (show (-1 : ℝ) ≤ 1 by norm_num)]
      exact (hP.mul (T n).continuous.continuousOn).smul continuousOn_const
  · exact fun x hx => norm_sub_chebyshev_partial_sum_le hr hr₁ ha hsum l hx

end InverseScattering
