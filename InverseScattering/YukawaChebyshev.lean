module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Positive tripling for the Yukawa polynomial filter -/

public noncomputable section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- The normalized sine defining the filter, with its value at the origin. -/
@[expose] def yukawaChebyshevD (n : ℕ) (x : ℝ) : ℝ :=
  if x = 0 then 1 else Real.sin ((n : ℝ) * Real.arcsin x) / ((n : ℝ) * x)

/-- The filter with its regularized odd-degree value at the origin. -/
@[expose] def yukawaChebyshevR (n : ℕ) (x : ℝ) : ℝ :=
  if x = 0 then ((n : ℝ) ^ 2 - 1) / 3 else (1 - yukawaChebyshevD n x ^ 2) / x ^ 2

private theorem sin_triple (t : ℝ) :
    Real.sin (3 * t) = 3 * Real.sin t - 4 * Real.sin t ^ 3 := by
  rw [show 3 * t = 2 * t + t by ring, Real.sin_add, Real.sin_two_mul,
    Real.cos_two_mul_eq_one_sub]
  rw [show 2 * Real.sin t * Real.cos t * Real.cos t =
    2 * Real.sin t * Real.cos t ^ 2 by ring, Real.cos_sq']
  ring

/-- The normalized trigonometric filter satisfies the sine tripling recurrence. -/
theorem yukawaChebyshevD_triple {n : ℕ} (hn : n ≠ 0) (x : ℝ) :
    yukawaChebyshevD (3 * n) x =
      yukawaChebyshevD n x * (1 - 4 * ((n : ℝ) ^ 2 * x ^ 2 * yukawaChebyshevD n x ^ 2) / 3) := by
  by_cases hx : x = 0
  · simp [hx, yukawaChebyshevD]
  · have hnR : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
    simp only [yukawaChebyshevD, ite_eq_right hx, Nat.cast_mul, Nat.cast_ofNat]
    rw [mul_assoc (3 : ℝ), sin_triple]
    field_simp

/-- The exact increment is a product of a fourth power and a bounded factor. -/
theorem yukawaChebyshevR_triple_sub {n : ℕ} (hn : n ≠ 0) (x : ℝ) :
    yukawaChebyshevR (3 * n) x - yukawaChebyshevR n x =
      (8 / 3 : ℝ) * (n : ℝ) ^ 2 * yukawaChebyshevD n x ^ 4 *
        (1 - (2 / 3 : ℝ) * ((n : ℝ) ^ 2 * x ^ 2 * yukawaChebyshevD n x ^ 2)) := by
  by_cases hx : x = 0
  · subst x
    simp [yukawaChebyshevR, yukawaChebyshevD]
    ring
  · simp only [yukawaChebyshevR, ite_eq_right hx]
    rw [yukawaChebyshevD_triple hn]
    field_simp
    ring

/-- The factor in the increment is positive for the actual trigonometric filter. -/
theorem yukawaChebyshevD_phase_sq_le_one {n : ℕ} (hn : n ≠ 0) (x : ℝ) :
    (n : ℝ) ^ 2 * x ^ 2 * yukawaChebyshevD n x ^ 2 ≤ 1 := by
  by_cases hx : x = 0
  · simp [hx]
  · have hnR : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
    have hD : (n : ℝ) * x * yukawaChebyshevD n x =
        Real.sin ((n : ℝ) * Real.arcsin x) := by
      rw [yukawaChebyshevD, ite_eq_right hx, mul_div_cancel₀ _ (mul_ne_zero hnR hx)]
    rw [show (n : ℝ) ^ 2 * x ^ 2 * yukawaChebyshevD n x ^ 2 =
        ((n : ℝ) * x * yukawaChebyshevD n x) ^ 2 by ring, hD]
    nlinarith [Real.sin_sq_add_cos_sq ((n : ℝ) * Real.arcsin x),
      sq_nonneg (Real.cos ((n : ℝ) * Real.arcsin x))]

/-- A tripling step is nondecreasing wherever the phase square is at most one. -/
theorem yukawaChebyshevR_triple_mono_of_phase_sq_le {n : ℕ} (hn : n ≠ 0) {x : ℝ}
    (hx : (n : ℝ) ^ 2 * x ^ 2 * yukawaChebyshevD n x ^ 2 ≤ 1) :
    yukawaChebyshevR n x ≤ yukawaChebyshevR (3 * n) x := by
  apply sub_nonneg.mp
  rw [yukawaChebyshevR_triple_sub hn]
  have hfactor : 0 ≤ 1 - (2 / 3 : ℝ) * ((n : ℝ) ^ 2 * x ^ 2 *
      yukawaChebyshevD n x ^ 2) := by linarith only [hx]
  positivity

/-- Tripling the order cannot decrease the filter. -/
theorem yukawaChebyshevR_triple_mono {n : ℕ} (hn : n ≠ 0) (x : ℝ) :
    yukawaChebyshevR n x ≤ yukawaChebyshevR (3 * n) x :=
  yukawaChebyshevR_triple_mono_of_phase_sq_le hn (yukawaChebyshevD_phase_sq_le_one hn x)

private theorem abs_sin_nat_mul_bound (j : ℕ) (t : ℝ) :
    |Real.sin ((j : ℝ) * t)| ≤ (j : ℝ) * |Real.sin t| := by
  induction j with
  | zero => simp
  | succ j ih =>
      rw [Nat.cast_succ, add_mul, one_mul]
      apply (Real.abs_sin_add_le _ _).trans
      simpa only [add_mul, one_mul] using add_le_add ih (le_refl |Real.sin t|)

/-- The normalized sine has modulus at most one on the spectral interval. -/
theorem abs_yukawaChebyshevD_le_one {n : ℕ} (hn : 0 < n) {x : ℝ}
    (hlo : -1 ≤ x) (hhi : x ≤ 1) : |yukawaChebyshevD n x| ≤ 1 := by
  by_cases hx : x = 0
  · simp [hx, yukawaChebyshevD]
  · have hnR : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
    have hden : 0 < (n : ℝ) * |x| := mul_pos hnR (abs_pos.mpr hx)
    rw [yukawaChebyshevD, ite_eq_right hx, abs_div, abs_mul, abs_of_nonneg hnR.le,
      div_le_iff₀ hden, one_mul]
    simpa only [Real.sin_arcsin hlo hhi] using abs_sin_nat_mul_bound n (Real.arcsin x)

/-- The odd filter is nonnegative throughout the spectral interval. -/
theorem yukawaChebyshevR_nonneg {n : ℕ} (hn : 0 < n) {x : ℝ}
    (hlo : -1 ≤ x) (hhi : x ≤ 1) : 0 ≤ yukawaChebyshevR n x := by
  by_cases hx : x = 0
  · have hnR : (1 : ℝ) ≤ n := by exact_mod_cast hn
    rw [yukawaChebyshevR, ite_eq_left hx]
    exact div_nonneg (sub_nonneg.mpr (by nlinarith)) (by norm_num)
  · obtain ⟨hl, hu⟩ := abs_le.mp (abs_yukawaChebyshevD_le_one hn hlo hhi)
    rw [yukawaChebyshevR, ite_eq_right hx]
    apply div_nonneg _ (sq_nonneg x)
    nlinarith [mul_nonneg (sub_nonneg.mpr hu) (by linarith : 0 ≤ 1 + yukawaChebyshevD n x)]

private theorem sin_odd_mul_sum (m : ℕ) (t : ℝ) :
    Real.sin ((2 * (m : ℝ) + 1) * t) =
      Real.sin t * (2 * (m : ℝ) + 1 -
        4 * ∑ j ∈ Finset.range m, Real.sin (((j : ℝ) + 1) * t) ^ 2) := by
  induction m with
  | zero => simp
  | succ m ih =>
      rw [Nat.cast_succ, Finset.sum_range_succ]
      have hdiff := @Real.sin_sub_sin ((2 * ((m : ℝ) + 1) + 1) * t)
        ((2 * (m : ℝ) + 1) * t)
      rw [show (((2 * ((m : ℝ) + 1) + 1) * t - (2 * (m : ℝ) + 1) * t) / 2) = t by ring,
        show (((2 * ((m : ℝ) + 1) + 1) * t + (2 * (m : ℝ) + 1) * t) / 2) =
          2 * (((m : ℝ) + 1) * t) by ring, Real.cos_two_mul_eq_one_sub, ih] at hdiff
      linarith only [hdiff]

private theorem sum_succ_squares (m : ℕ) :
    (∑ j ∈ Finset.range m, ((j : ℝ) + 1) ^ 2) =
      (m : ℝ) * ((m : ℝ) + 1) * (2 * (m : ℝ) + 1) / 6 := by
  induction m with
  | zero => simp
  | succ m ih => rw [Finset.sum_range_succ, ih, Nat.cast_succ]; ring

/-- The odd sine filter has the finite-sum cap attained by its value at zero. -/
theorem yukawaChebyshevR_odd_le_cap (m : ℕ) {x : ℝ}
    (hlo : -1 ≤ x) (hhi : x ≤ 1) :
    yukawaChebyshevR (2 * m + 1) x ≤ (((2 * m + 1 : ℕ) : ℝ) ^ 2 - 1) / 3 := by
  by_cases hx : x = 0
  · rw [yukawaChebyshevR, ite_eq_left hx]
  · let n : ℕ := 2 * m + 1
    let N : ℝ := n
    have hn : 0 < n := Nat.succ_pos _
    have hN : 0 < N := Nat.cast_pos.mpr hn
    let S := ∑ j ∈ Finset.range m, Real.sin (((j : ℝ) + 1) * Real.arcsin x) ^ 2
    have hcast : N = 2 * (m : ℝ) + 1 := by simp [N, n]
    have hD : yukawaChebyshevD n x = (N - 4 * S) / N := by
      have hs : Real.sin (N * Real.arcsin x) = x * (N - 4 * S) := by
        rw [hcast]
        simpa only [S, Real.sin_arcsin hlo hhi] using sin_odd_mul_sum m (Real.arcsin x)
      rw [yukawaChebyshevD, ite_eq_right hx]
      change Real.sin (N * Real.arcsin x) / (N * x) = _
      rw [hs]
      field_simp
    have hsum :
        S ≤ (m : ℝ) * ((m : ℝ) + 1) * (2 * (m : ℝ) + 1) / 6 * x ^ 2 := by
      unfold S
      rw [← sum_succ_squares, Finset.sum_mul]
      apply Finset.sum_le_sum
      intro j _
      have h := abs_sin_nat_mul_bound (j + 1) (Real.arcsin x)
      rw [Nat.cast_succ, Real.sin_arcsin hlo hhi] at h
      have hsq := pow_le_pow_left₀ (abs_nonneg _) h 2
      simpa only [mul_pow, sq_abs] using hsq
    have hsmall : 1 - yukawaChebyshevD n x ≤ (N ^ 2 - 1) / 6 * x ^ 2 := by
      have heq : 1 - (N - 4 * S) / N = 4 * S / N := by
        calc
          _ = N / N - (N - 4 * S) / N := by rw [div_self hN.ne']
          _ = _ := by rw [← sub_div, sub_sub_cancel]
      rw [hD, heq]
      apply (div_le_iff₀ hN).2
      rw [hcast]
      nlinarith only [hsum]
    obtain ⟨hl, hu⟩ := abs_le.mp (abs_yukawaChebyshevD_le_one hn hlo hhi)
    change yukawaChebyshevR n x ≤ (N ^ 2 - 1) / 3
    rw [yukawaChebyshevR, ite_eq_right hx, div_le_iff₀ (sq_pos_of_ne_zero hx)]
    calc
      _ = (1 - yukawaChebyshevD n x) * (1 + yukawaChebyshevD n x) := by ring
      _ ≤ (1 - yukawaChebyshevD n x) * 2 :=
        mul_le_mul_of_nonneg_left (by linarith only [hu]) (sub_nonneg.mpr hu)
      _ ≤ _ := by
        convert mul_le_mul_of_nonneg_right hsmall (by norm_num : (0 : ℝ) ≤ 2) using 1; ring

/-- The sequence of ternary filter orders is pointwise monotone. -/
theorem yukawaChebyshevR_monotone_ternary {n : ℕ} (hn : n ≠ 0) (x : ℝ) :
    Monotone (fun j : ℕ => yukawaChebyshevR (n * 3 ^ j) x) := by
  apply monotone_nat_of_le_succ
  intro j
  have hdegree : n * 3 ^ (j + 1) = 3 * (n * 3 ^ j) := by
    rw [pow_succ]
    ac_rfl
  change yukawaChebyshevR (n * 3 ^ j) x ≤ yukawaChebyshevR (n * 3 ^ (j + 1)) x
  rw [hdegree]
  exact yukawaChebyshevR_triple_mono (mul_ne_zero hn (pow_ne_zero _ (by decide))) x

/-- Away from zero, the normalized sine is bounded by the reciprocal phase scale. -/
theorem yukawaChebyshevD_sq_le_inv {n : ℕ} (hn : n ≠ 0) {x : ℝ} (hx : x ≠ 0) :
    yukawaChebyshevD n x ^ 2 ≤ 1 / ((n : ℝ) ^ 2 * x ^ 2) := by
  have hnR : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  apply (le_div_iff₀ (mul_pos (sq_pos_of_ne_zero hnR) (sq_pos_of_ne_zero hx))).2
  rw [mul_comm]
  exact yukawaChebyshevD_phase_sq_le_one hn x

/-- Off the origin the filter stays below the target (1/x^2). -/
theorem yukawaChebyshevR_le_inv {n : ℕ} {x : ℝ} (hx : x ≠ 0) :
    yukawaChebyshevR n x ≤ 1 / x ^ 2 := by
  rw [yukawaChebyshevR, ite_eq_right hx]
  exact div_le_div_of_nonneg_right (sub_le_self _ (sq_nonneg _)) (sq_nonneg x)

end InverseScattering
