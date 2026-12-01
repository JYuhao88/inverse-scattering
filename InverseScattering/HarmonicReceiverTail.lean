module

public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Summing degree-wise bounds for a spherical harmonic receiver -/

public section

open scoped BigOperators

namespace InverseScattering

/-- Exact dimension-weighted geometric series for squared receiver weights. -/
theorem hasSum_harmonicReceiver_weights :
    HasSum (fun l : ℕ => (2 * (l : ℝ) + 1) * (1 / 4 : ℝ) ^ l) (20 / 9 : ℝ) := by
  have hr : ‖(1 / 4 : ℝ)‖ < 1 := by norm_num
  have hlin := (hasSum_coe_mul_geometric_of_norm_lt_one hr).mul_left (2 : ℝ)
  have hgeo := hasSum_geometric_of_lt_one (show (0 : ℝ) ≤ 1 / 4 by norm_num)
    (show (1 / 4 : ℝ) < 1 by norm_num)
  convert hlin.add hgeo using 1
  · funext l
    ring
  · norm_num

theorem tsum_harmonicReceiver_weights :
    (∑' l : ℕ, (2 * (l : ℝ) + 1) * (1 / 4 : ℝ) ^ l) = 20 / 9 :=
  hasSum_harmonicReceiver_weights.tsum_eq

private theorem harmonicReceiverWeight_sq (l : ℕ) :
    (Real.sqrt (2 * (l : ℝ) + 1) * (1 / 2 : ℝ) ^ l) ^ 2 =
      (2 * (l : ℝ) + 1) * (1 / 4 : ℝ) ^ l := by
  rw [mul_pow, Real.sq_sqrt (by positivity), ← pow_mul, Nat.mul_comm l, pow_mul]
  norm_num

private theorem sum_receiver_norm_le_of_sq_budget
    {component : ℕ → ℂ} {w b : ℕ → ℝ} {C Q H : ℝ}
    (hC : 0 ≤ C) (hQ : 0 ≤ Q) (hH : 0 ≤ H)
    (hterm : ∀ l, ‖component l‖ ≤ C * w l * b l)
    (s : Finset ℕ) (hw : (∑ l ∈ s, w l ^ 2) ≤ Q ^ 2)
    (hs : (∑ l ∈ s, b l ^ 2) ≤ H ^ 2) :
    (∑ l ∈ s, ‖component l‖) ≤ C * Q * H := by
  calc
    _ ≤ ∑ l ∈ s, C * w l * b l := Finset.sum_le_sum fun l _ => hterm l
    _ = C * ∑ l ∈ s, w l * b l := by simp only [Finset.mul_sum, mul_assoc]
    _ ≤ C * (Real.sqrt (∑ l ∈ s, w l ^ 2) * Real.sqrt (∑ l ∈ s, b l ^ 2)) :=
      mul_le_mul_of_nonneg_left (Real.sum_mul_le_sqrt_mul_sqrt s w b) hC
    _ ≤ C * (Real.sqrt (Q ^ 2) * Real.sqrt (H ^ 2)) := by gcongr
    _ = _ := by rw [Real.sqrt_sq hQ, Real.sqrt_sq hH, mul_assoc]

private theorem sum_harmonicReceiver_norm_le
    {component : ℕ → ℂ} {b : ℕ → ℝ} {C H : ℝ} (hC : 0 ≤ C) (hH : 0 ≤ H)
    (hterm : ∀ l, ‖component l‖ ≤ C * (Real.sqrt (2 * (l : ℝ) + 1) *
      (1 / 2 : ℝ) ^ l) * b l)
    (s : Finset ℕ) (hs : (∑ l ∈ s, b l ^ 2) ≤ H ^ 2) :
    (∑ l ∈ s, ‖component l‖) ≤ C * (Real.sqrt 20 / 3) * H := by
  let w (l : ℕ) := Real.sqrt (2 * (l : ℝ) + 1) * (1 / 2 : ℝ) ^ l
  have hw : (∑ l ∈ s, w l ^ 2) ≤ 20 / 9 := by
    simp_rw [w, harmonicReceiverWeight_sq]
    exact hasSum_harmonicReceiver_weights.tsum_eq ▸
      hasSum_harmonicReceiver_weights.summable.sum_le_tsum s (fun l _ => by positivity)
  apply sum_receiver_norm_le_of_sq_budget hC (by positivity) hH hterm s _ hs
  rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 20)]
  norm_num
  exact hw

/-- A square-summable degree budget gives absolute convergence of the complex receiver
series and bounds the norm of its sum. Here \(q_l\) is the degree-wise propagation ratio. -/
theorem summable_norm_and_tsum_receiver_components_le_of_sq_budget
    {component : ℕ → ℂ} {q b : ℕ → ℝ} {C Q H : ℝ}
    (hC : 0 ≤ C) (hQ : 0 ≤ Q) (hH : 0 ≤ H)
    (hterm : ∀ l, ‖component l‖ ≤ C * Real.sqrt (2 * (l : ℝ) + 1) * q l * b l)
    (hq : Summable (fun l : ℕ => (2 * (l : ℝ) + 1) * q l ^ 2))
    (hqbudget : (∑' l : ℕ, (2 * (l : ℝ) + 1) * q l ^ 2) ≤ Q ^ 2)
    (hb : Summable (fun l : ℕ => b l ^ 2)) (hbudget : (∑' l : ℕ, b l ^ 2) ≤ H ^ 2) :
    Summable (fun l => ‖component l‖) ∧ ‖∑' l : ℕ, component l‖ ≤ C * Q * H := by
  let w (l : ℕ) := Real.sqrt (2 * (l : ℝ) + 1) * q l
  have w_sq (l : ℕ) : w l ^ 2 = (2 * (l : ℝ) + 1) * q l ^ 2 := by
    dsimp [w]
    rw [mul_pow, Real.sq_sqrt (by positivity)]
  have hbound (s : Finset ℕ) : (∑ l ∈ s, ‖component l‖) ≤ C * Q * H := by
    apply sum_receiver_norm_le_of_sq_budget hC hQ hH
      (w := w) (fun l => by simpa only [w, mul_assoc] using hterm l) s
    · simp_rw [w_sq]
      exact (hq.sum_le_tsum s (fun l _ => by positivity)).trans hqbudget
    · exact (hb.sum_le_tsum s (fun l _ => sq_nonneg (b l))).trans hbudget
  have hs := summable_of_sum_le (fun _ => norm_nonneg _) hbound
  exact ⟨hs, (norm_tsum_le_tsum_norm hs).trans (hs.tsum_le_of_sum_le hbound)⟩

/-- Uniform receiver bound for each finite set of harmonic degrees. -/
theorem norm_sum_harmonicReceiver_components_le
    {component : ℕ → ℂ} {b : ℕ → ℝ} {C H : ℝ} (hC : 0 ≤ C) (hH : 0 ≤ H)
    (hterm : ∀ l, ‖component l‖ ≤ C * (Real.sqrt (2 * (l : ℝ) + 1) *
      (1 / 2 : ℝ) ^ l) * b l)
    (s : Finset ℕ) (hs : (∑ l ∈ s, b l ^ 2) ≤ H ^ 2) :
    ‖∑ l ∈ s, component l‖ ≤ C * (Real.sqrt 20 / 3) * H :=
  (norm_sum_le s component).trans (sum_harmonicReceiver_norm_le hC hH hterm s hs)

/-- Absolute summability and the limiting receiver bound from the square-summable
degree amplitudes. -/
theorem summable_norm_and_tsum_harmonicReceiver_components_le
    {component : ℕ → ℂ} {b : ℕ → ℝ} {C H : ℝ} (hC : 0 ≤ C) (hH : 0 ≤ H)
    (hterm : ∀ l, ‖component l‖ ≤ C * (Real.sqrt (2 * (l : ℝ) + 1) *
      (1 / 2 : ℝ) ^ l) * b l)
    (hb : Summable (fun l : ℕ => b l ^ 2)) (hbudget : (∑' l : ℕ, b l ^ 2) ≤ H ^ 2) :
    Summable (fun l => ‖component l‖) ∧
      ‖∑' l : ℕ, component l‖ ≤ C * (Real.sqrt 20 / 3) * H := by
  have hfin (s : Finset ℕ) : (∑ l ∈ s, ‖component l‖) ≤ C * (Real.sqrt 20 / 3) * H :=
    sum_harmonicReceiver_norm_le hC hH hterm s <|
      (hb.sum_le_tsum s (fun l _ => sq_nonneg (b l))).trans hbudget
  have hsum := summable_of_sum_le (fun _ => norm_nonneg _) hfin
  exact ⟨hsum, (norm_tsum_le_tsum_norm hsum).trans (hsum.tsum_le_of_sum_le hfin)⟩


/-- Squared ratios in degrees 1, 2 and 3 for a radius ratio of three
and \(y=(ks)^2\le 9/16\). -/
theorem harmonicReceiver_low_mode_ratios {y : ℝ} (hy : 0 ≤ y) (hy' : y ≤ 9 / 16) :
    (y + 1 / 9) / (y + 1) ≤ 4 / 9 ∧
    (y ^ 2 + y / 3 + 1 / 9) / (y ^ 2 + 3 * y + 9) ≤ 1 / 12 ∧
    (y ^ 3 + 2 * y ^ 2 / 3 + 5 * y / 9 + 25 / 81) /
      (y ^ 3 + 6 * y ^ 2 + 45 * y + 225) ≤ 1 / 100 := by
  have h2 : y ^ 2 ≤ (9 / 16 : ℝ) ^ 2 := pow_le_pow_left₀ hy hy' 2
  have h3 : y ^ 3 ≤ (9 / 16 : ℝ) ^ 3 := pow_le_pow_left₀ hy hy' 3
  constructor
  · apply (div_le_iff₀ (by positivity)).2
    linarith
  constructor
  · apply (div_le_iff₀ (by positivity)).2
    nlinarith only [hy', h2]
  · apply (div_le_iff₀ (by positivity)).2
    nlinarith only [hy', h2, h3]

/-- Exact contribution of the dimension-weighted radius-three tail, starting
at degree four. -/
theorem hasSum_harmonicReceiver_radius_three_tail :
    HasSum (fun j : ℕ => (2 * ((j + 4 : ℕ) : ℝ) + 1) * (1 / 9 : ℝ) ^ (j + 4))
      (37 / 23328 : ℝ) := by
  have hr : ‖(1 / 9 : ℝ)‖ < 1 := by norm_num
  have hlin := (hasSum_coe_mul_geometric_of_norm_lt_one hr).mul_left (2 : ℝ)
  have hgeo := (hasSum_geometric_of_lt_one (show (0 : ℝ) ≤ 1 / 9 by norm_num)
    (show (1 / 9 : ℝ) < 1 by norm_num)).mul_left (9 : ℝ)
  convert (hlin.add hgeo).mul_right ((1 / 9 : ℝ) ^ 4) using 1
  · funext j
    push_cast
    rw [pow_add]
    ring
  · norm_num

theorem tsum_harmonicReceiver_radius_three_tail :
    (∑' j : ℕ, (2 * ((j + 4 : ℕ) : ℝ) + 1) * (1 / 9 : ℝ) ^ (j + 4)) = 37 / 23328 :=
  hasSum_harmonicReceiver_radius_three_tail.tsum_eq

/-- The bounded exponential factor used in the high-degree propagation estimate. -/
theorem harmonicReceiver_exp_nine_quarters_lt_ten :
    Real.exp (9 / 4 : ℝ) < 10 := by
  have h1 : Real.exp 1 < (68 / 25 : ℝ) :=
    Real.exp_one_lt_d9.trans (by norm_num)
  have hq : Real.exp (1 / 4 : ℝ) ≤ (4 / 3 : ℝ) := by
    convert Real.exp_bound_div_one_sub_of_interval
      (show (0 : ℝ) ≤ 1 / 4 by norm_num) (show (1 / 4 : ℝ) < 1 by norm_num) using 1
    norm_num
  rw [show (9 / 4 : ℝ) = 1 + 1 + 1 / 4 by norm_num, Real.exp_add, Real.exp_add]
  calc
    _ ≤ (68 / 25 : ℝ) * (68 / 25 : ℝ) * (4 / 3 : ℝ) := by
      gcongr
    _ < 10 := by norm_num

theorem harmonicReceiver_radius_three_tail_budget :
    (100 : ℝ) * (∑' j : ℕ, (2 * ((j + 4 : ℕ) : ℝ) + 1) * (1 / 9 : ℝ) ^ (j + 4)) <
      1 / 6 := by
  rw [tsum_harmonicReceiver_radius_three_tail]
  norm_num

theorem harmonicReceiver_low_mode_and_tail_budget :
    (1 : ℝ) + 3 * (4 / 9) + 5 / 12 + 7 / 100 + 1 / 6 < (7 / 4 : ℝ) ^ 2 := by
  norm_num


/-- Combining the four low degrees with the geometric high-degree majorant
gives the strict squared receiver budget. The sequence contains squared ratios. -/
theorem harmonicReceiver_summable_and_tsum_radius_three_budget
    (q : ℕ → ℝ) (hq : ∀ l, 0 ≤ q l) (h0 : q 0 ≤ 1) (h1 : q 1 ≤ 4 / 9)
    (h2 : q 2 ≤ 1 / 12) (h3 : q 3 ≤ 1 / 100)
    (htail : ∀ j : ℕ, q (j + 4) ≤ Real.exp (9 / 4) ^ 2 * (1 / 9 : ℝ) ^ (j + 4)) :
    Summable (fun l : ℕ => (2 * (l : ℝ) + 1) * q l) ∧
      (∑' l : ℕ, (2 * (l : ℝ) + 1) * q l) < (7 / 4 : ℝ) ^ 2 := by
  let f (l : ℕ) := (2 * (l : ℝ) + 1) * q l
  let w (j : ℕ) := (2 * ((j + 4 : ℕ) : ℝ) + 1) * (1 / 9 : ℝ) ^ (j + 4)
  have hmaj (j : ℕ) : f (j + 4) ≤ 100 * w j := by
    have h100 : Real.exp (9 / 4) ^ 2 ≤ 100 := by
      calc
        _ ≤ (10 : ℝ) ^ 2 := pow_le_pow_left₀ (Real.exp_pos _).le
          harmonicReceiver_exp_nine_quarters_lt_ten.le 2
        _ = _ := by norm_num
    dsimp [f, w]
    calc
      _ ≤ (2 * ((j + 4 : ℕ) : ℝ) + 1) * (Real.exp (9 / 4) ^ 2 * (1 / 9 : ℝ) ^ (j + 4)) :=
        mul_le_mul_of_nonneg_left (htail j) (by positivity)
      _ ≤ (2 * ((j + 4 : ℕ) : ℝ) + 1) * (100 * (1 / 9 : ℝ) ^ (j + 4)) := by gcongr
      _ = _ := by ring
  have hw : Summable (fun j => 100 * w j) :=
    hasSum_harmonicReceiver_radius_three_tail.summable.mul_left 100
  have hs : Summable (fun j => f (j + 4)) :=
    Summable.of_nonneg_of_le (fun j => mul_nonneg (by positivity) (hq (j + 4))) hmaj hw
  have hsum : Summable f := (summable_nat_add_iff 4).mp hs
  have hst : (∑' j : ℕ, f (j + 4)) < 1 / 6 := by
    apply (hs.tsum_le_tsum hmaj hw).trans_lt
    rw [tsum_mul_left]
    exact harmonicReceiver_radius_three_tail_budget
  have hfirst : (∑ l ∈ Finset.range 4, f l) ≤ 1 + 3 * (4 / 9) + 5 / 12 + 7 / 100 := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, f]
    norm_num
    linarith only [h0, h1, h2, h3]
  refine ⟨hsum, ?_⟩
  change (∑' l : ℕ, f l) < _
  rw [← hsum.sum_add_tsum_nat_add 4]
  exact (add_lt_add_of_le_of_lt hfirst hst).trans harmonicReceiver_low_mode_and_tail_budget


/-- The strict squared receiver budget, without the accompanying summability result. -/
theorem harmonicReceiver_tsum_radius_three_budget
    (q : ℕ → ℝ) (hq : ∀ l, 0 ≤ q l) (h0 : q 0 ≤ 1) (h1 : q 1 ≤ 4 / 9)
    (h2 : q 2 ≤ 1 / 12) (h3 : q 3 ≤ 1 / 100)
    (htail : ∀ j : ℕ, q (j + 4) ≤ Real.exp (9 / 4) ^ 2 * (1 / 9 : ℝ) ^ (j + 4)) :
    (∑' l : ℕ, (2 * (l : ℝ) + 1) * q l) < (7 / 4 : ℝ) ^ 2 :=
  (harmonicReceiver_summable_and_tsum_radius_three_budget q hq h0 h1 h2 h3 htail).2

end InverseScattering
