module

public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Factorial.DoubleFactorial
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal

/-! # Exact rational arithmetic for the truncated quartic pole sums -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

private abbrev PolePair := ℚ × ℚ

private noncomputable def poleComplex (z : PolePair) : ℂ := ⟨z.1, z.2⟩

private def poleAdd (z w : PolePair) : PolePair := (z.1 + w.1, z.2 + w.2)
private def poleSub (z w : PolePair) : PolePair := (z.1 - w.1, z.2 - w.2)
private def poleScale (a : ℚ) (z : PolePair) : PolePair := (a * z.1, a * z.2)
private def poleMul (z w : PolePair) : PolePair :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)
private def poleNormSq (z : PolePair) : ℚ := z.1 * z.1 + z.2 * z.2
private def poleDiv (z w : PolePair) : PolePair :=
  (z.1 * w.1 / poleNormSq w + z.2 * w.2 / poleNormSq w,
   z.2 * w.1 / poleNormSq w - z.1 * w.2 / poleNormSq w)

private theorem poleComplex_add (z w : PolePair) :
    poleComplex (poleAdd z w) = poleComplex z + poleComplex w := by
  apply Complex.ext <;> simp [poleAdd, poleComplex]

private theorem poleComplex_sub (z w : PolePair) :
    poleComplex (poleSub z w) = poleComplex z - poleComplex w := by
  apply Complex.ext <;> simp [poleSub, poleComplex]

private theorem poleComplex_scale (a : ℚ) (z : PolePair) :
    poleComplex (poleScale a z) = (a : ℂ) * poleComplex z := by
  rw [← Complex.ofReal_ratCast]
  apply Complex.ext <;> simp [poleScale, poleComplex, Complex.mul_re, Complex.mul_im]

private theorem poleComplex_mul (z w : PolePair) :
    poleComplex (poleMul z w) = poleComplex z * poleComplex w := by
  apply Complex.ext <;> simp [poleMul, poleComplex, Complex.mul_re, Complex.mul_im]

private theorem poleComplex_normSq (z : PolePair) :
    Complex.normSq (poleComplex z) = (poleNormSq z : ℝ) := by
  simp [poleNormSq, poleComplex, Complex.normSq_apply]

private theorem poleComplex_div (z w : PolePair) :
    poleComplex (poleDiv z w) = poleComplex z / poleComplex w := by
  apply Complex.ext <;>
    simp [poleDiv, Complex.div_re, Complex.div_im, poleNormSq, poleComplex]

private def poleZState : ℕ → PolePair × PolePair
  | 0 => ((1, 0), (1, -6))
  | n + 1 => ((poleZState n).2,
      poleSub (poleScale (2 * ((n : ℚ) + 1) + 1) (poleZState n).2)
        (poleScale 36 (poleZState n).1))

/-- The complex denominator sequence of the truncated pole calculation. -/
noncomputable def quarticPoleZ (n : ℕ) : ℂ := poleComplex (poleZState n).1

theorem quarticPoleZ_zero : quarticPoleZ 0 = 1 := by
  apply Complex.ext <;> norm_num [quarticPoleZ, poleZState, poleComplex]

theorem quarticPoleZ_one : quarticPoleZ 1 = 1 - 6 * Complex.I := by
  apply Complex.ext <;> norm_num [quarticPoleZ, poleZState, poleComplex, Complex.mul_re, Complex.mul_im]

theorem quarticPoleZ_succ_succ (n : ℕ) :
    quarticPoleZ (n + 2) = (2 * ((n : ℂ) + 1) + 1) * quarticPoleZ (n + 1) -
      36 * quarticPoleZ n := by
  change poleComplex (poleSub (poleScale (2 * ((n : ℚ) + 1) + 1) (poleZState n).2)
    (poleScale 36 (poleZState n).1)) = _
  rw [poleComplex_sub, poleComplex_scale, poleComplex_scale]
  simp [quarticPoleZ, poleZState]

set_option maxRecDepth 20000 in
private theorem poleZNormSq_ne_zero : ∀ j : Fin 19, poleNormSq (poleZState j.val).1 ≠ 0 := by
  decide +kernel

/-- Every denominator in the truncated sum is nonzero. -/
theorem quarticPoleZ_ne_zero_of_lt {n : ℕ} (hn : n < 19) : quarticPoleZ n ≠ 0 := by
  intro hz
  have hzero : (poleNormSq (poleZState n).1 : ℝ) = 0 := by
    rw [← poleComplex_normSq]
    change Complex.normSq (quarticPoleZ n) = 0
    simp [hz]
  exact poleZNormSq_ne_zero ⟨n, hn⟩ (Rat.cast_eq_zero.mp hzero)

private def polePow (z : PolePair) : ℕ → PolePair
  | 0 => (1, 0)
  | n + 1 => poleMul (polePow z n) z

private theorem poleComplex_pow (z : PolePair) (n : ℕ) :
    poleComplex (polePow z n) = poleComplex z ^ n := by
  induction n with
  | zero =>
    apply Complex.ext <;> norm_num [polePow, poleComplex]
  | succ n ih => rw [polePow, pow_succ, poleComplex_mul, ih]

private def poleTerm (σ : ℚ) (n : ℕ) : PolePair :=
  poleDiv (poleScale (2 * (n : ℚ) + 1) (polePow (0, 6 * σ) n)) (poleZState n).1

private theorem poleComplex_term (σ : ℚ) (n : ℕ) :
    poleComplex (poleTerm σ n) =
      (2 * (n : ℂ) + 1) * (6 * Complex.I * (σ : ℂ)) ^ n / quarticPoleZ n := by
  have h : poleComplex (0, 6 * σ) = 6 * Complex.I * (σ : ℂ) := by
    rw [← Complex.ofReal_ratCast]
    apply Complex.ext <;> simp [poleComplex, Complex.mul_re, Complex.mul_im]
  rw [poleTerm, poleComplex_div, poleComplex_scale, poleComplex_pow, h]
  simp [quarticPoleZ]

private def poleSum (σ : ℚ) : ℕ → PolePair
  | 0 => (0, 0)
  | n + 1 => poleAdd (poleSum σ n) (poleTerm σ n)

/-- The actual finite complex series through angular degree eighteen. -/
noncomputable def quarticPoleSum (σ : ℂ) : ℂ :=
  ∑ n ∈ Finset.range 19, (2 * (n : ℂ) + 1) * (6 * Complex.I * σ) ^ n / quarticPoleZ n

private theorem poleComplex_sum (σ : ℚ) (n : ℕ) :
    poleComplex (poleSum σ n) =
      ∑ j ∈ Finset.range n, (2 * (j : ℂ) + 1) * (6 * Complex.I * (σ : ℂ)) ^ j / quarticPoleZ j := by
  induction n with
  | zero =>
    apply Complex.ext <;> simp [poleSum, poleComplex]
  | succ n ih =>
    rw [poleSum, poleComplex_add, ih, poleComplex_term, Finset.sum_range_succ]

set_option maxRecDepth 20000 in
private theorem poleSum_pos_rat : (501 / 1000 : ℚ) ^ 2 < poleNormSq (poleSum 1 19) := by
  decide +kernel

set_option maxRecDepth 20000 in
private theorem poleSum_neg_rat : (501 / 1000 : ℚ) ^ 2 < poleNormSq (poleSum (-1) 19) := by
  decide +kernel

private theorem quarticPoleSum_bound_of_rat (σ : ℚ)
    (h : (501 / 1000 : ℚ) ^ 2 < poleNormSq (poleSum σ 19)) :
    (501 / 1000 : ℝ) ^ 2 < ‖quarticPoleSum (σ : ℂ)‖ ^ 2 := by
  have hc : (501 / 1000 : ℝ) ^ 2 < (poleNormSq (poleSum σ 19) : ℝ) := by
    simpa only [Rat.cast_pow, Rat.cast_div, Rat.cast_ofNat] using (Rat.cast_lt (K := ℝ)).2 h
  rw [← poleComplex_normSq, poleComplex_sum] at hc
  simpa only [quarticPoleSum, Complex.sq_norm] using hc

/-- The kernel-checked squared norm bound for the positive pole sum. -/
theorem quarticPoleSum_pos_bound : (501 / 1000 : ℝ) ^ 2 < ‖quarticPoleSum 1‖ ^ 2 := by
  simpa using quarticPoleSum_bound_of_rat 1 poleSum_pos_rat

/-- The kernel-checked squared norm bound for the negative pole sum. -/
theorem quarticPoleSum_neg_bound : (501 / 1000 : ℝ) ^ 2 < ‖quarticPoleSum (-1)‖ ^ 2 := by
  simpa using quarticPoleSum_bound_of_rat (-1) poleSum_neg_rat

/-- The factorial majorant beginning with angular degree nineteen. This is a scalar
majorant, separate from the estimates identifying it for a physical Hankel tail. -/
noncomputable def quarticPoleFactorialTail (n : ℕ) : ℝ :=
  (2 * (n : ℝ) + 39) * 6 ^ (n + 19) / (Nat.doubleFactorial (2 * n + 37) : ℝ)

private theorem quarticPoleFactorialTail_nonneg (n : ℕ) : 0 ≤ quarticPoleFactorialTail n := by
  unfold quarticPoleFactorialTail
  positivity

theorem quarticPoleFactorialTail_succ_le (n : ℕ) :
    quarticPoleFactorialTail (n + 1) ≤ quarticPoleFactorialTail n / 6 := by
  have hdf : (Nat.doubleFactorial (2 * n + 37) : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.doubleFactorial_pos (2 * n + 37)).ne'
  have hb : 0 < 2 * (n : ℝ) + 39 := by positivity
  have hratio : quarticPoleFactorialTail (n + 1) =
      quarticPoleFactorialTail n * (6 * (2 * (n : ℝ) + 41) / (2 * (n : ℝ) + 39) ^ 2) := by
    unfold quarticPoleFactorialTail
    rw [show 2 * (n + 1) + 37 = (2 * n + 37) + 2 by omega,
      Nat.doubleFactorial_add_two, show n + 1 + 19 = (n + 19) + 1 by omega, pow_succ]
    push_cast
    field_simp [hdf, hb.ne']
    ring
  have hr : 6 * (2 * (n : ℝ) + 41) / (2 * (n : ℝ) + 39) ^ 2 ≤ 1 / 6 := by
    apply (div_le_iff₀ (pow_pos hb _)).2
    nlinarith [sq_nonneg (n : ℝ), show 0 ≤ (n : ℝ) by positivity]
  rw [hratio]
  calc
    _ ≤ quarticPoleFactorialTail n * (1 / 6) :=
      mul_le_mul_of_nonneg_left hr (quarticPoleFactorialTail_nonneg n)
    _ = _ := by ring

/-- The entire factorial majorant for degrees at least nineteen is already below four
millionths. -/
theorem quarticPoleFactorialTail_tsum_lt :
    (∑' n : ℕ, quarticPoleFactorialTail n) < 1 / 250000 := by
  have hgeom : Summable (fun n : ℕ ↦ (1 / 6 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hpoint (n : ℕ) : quarticPoleFactorialTail n ≤ quarticPoleFactorialTail 0 * (1 / 6) ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      calc
        _ ≤ quarticPoleFactorialTail n / 6 := quarticPoleFactorialTail_succ_le n
        _ ≤ (quarticPoleFactorialTail 0 * (1 / 6) ^ n) / 6 :=
          div_le_div_of_nonneg_right ih (by norm_num)
        _ = _ := by rw [pow_succ]; ring
  have hupper := hgeom.mul_left (quarticPoleFactorialTail 0)
  have htail := Summable.of_nonneg_of_le quarticPoleFactorialTail_nonneg hpoint hupper
  calc
    _ ≤ ∑' n : ℕ, quarticPoleFactorialTail 0 * (1 / 6) ^ n :=
      htail.tsum_le_tsum hpoint hupper
    _ < _ := by
      rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
      have hd : Nat.doubleFactorial 37 = 8200794532637891559375 := by decide +kernel
      norm_num [quarticPoleFactorialTail, hd]

theorem quarticPoleFactorialTail_tsum_lt_one_thousandth :
    (∑' n : ℕ, quarticPoleFactorialTail n) < 1 / 1000 :=
  quarticPoleFactorialTail_tsum_lt.trans (by norm_num)

end InverseScattering
