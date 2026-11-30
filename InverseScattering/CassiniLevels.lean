module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Exact geometry of monomial Cassini levels -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- On the imaginary characteristic pair, this is the positive solution
of the reflected level equation. The real walls use even degree. -/
@[expose] def cassiniSchwarzRadius (degree : ℕ) (c L x : ℝ) : ℝ :=
  (c + L ^ 2 / (x ^ degree - c)) ^ ((degree : ℝ)⁻¹)

theorem cassiniSchwarzRadius_level_eq {degree : ℕ} {c L x : ℝ}
    (hDegree : degree ≠ 0) (hc : 0 ≤ c) (hx : c < x ^ degree) :
    (x ^ degree - c) * (cassiniSchwarzRadius degree c L x ^ degree - c) = L ^ 2 := by
  have hden : 0 < x ^ degree - c := sub_pos.mpr hx
  have hbase : 0 ≤ c + L ^ 2 / (x ^ degree - c) :=
    add_nonneg hc (div_nonneg (sq_nonneg _) hden.le)
  rw [cassiniSchwarzRadius, Real.rpow_inv_natCast_pow hbase hDegree, add_sub_cancel_left,
    mul_comm, div_mul_cancel₀ _ hden.ne']

theorem cassiniSchwarzRadius_strictAntiOn {degree : ℕ} {c L : ℝ}
    (hDegree : degree ≠ 0) (hc : 0 ≤ c) (hL : L ≠ 0) :
    StrictAntiOn (cassiniSchwarzRadius degree c L) {x : ℝ | 0 ≤ x ∧ c < x ^ degree} := by
  intro x hx y hy hxy
  have hxPos : 0 < x ^ degree - c := sub_pos.mpr hx.2
  have hyPos : 0 < y ^ degree - c := sub_pos.mpr hy.2
  have hPow : x ^ degree < y ^ degree := pow_lt_pow_left₀ hxy hx.1 hDegree
  have hFrac : L ^ 2 / (y ^ degree - c) < L ^ 2 / (x ^ degree - c) :=
    div_lt_div_of_pos_left (sq_pos_of_ne_zero hL) hxPos (sub_lt_sub_right hPow _)
  unfold cassiniSchwarzRadius
  exact Real.rpow_lt_rpow (add_nonneg hc (div_nonneg (sq_nonneg _) hyPos.le))
    (add_lt_add_right hFrac _) (inv_pos.mpr (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hDegree)))

/-- The analytic wall equation at two different positive levels of the same
polynomial cannot hold at a common affine characteristic pair. -/
theorem cassini_distinct_levels_no_complex_intersection {P : ℂ → ℂ} {L₁ L₂ : ℝ}
    (hL₁ : 0 ≤ L₁) (hL : L₁ < L₂) :
    ¬ ∃ s t : ℂ, P s * P t = (L₁ : ℂ) ^ 2 ∧ P s * P t = (L₂ : ℂ) ^ 2 := by
  rintro ⟨s, t, hs, ht⟩
  have heq : L₁ ^ 2 = L₂ ^ 2 := by exact_mod_cast hs.symm.trans ht
  exact (pow_lt_pow_left₀ hL hL₁ (by decide : (2 : ℕ) ≠ 0)).ne heq

/-- The physical quadratic Cassini sublevel. -/
@[expose] def quadraticCassini (c L : ℝ) : Set ℂ := {ζ | ‖ζ ^ 2 + (c : ℂ)‖ < L}

theorem quadraticCassini_closed_level_inside {c L₁ L₂ : ℝ} (hL : L₁ < L₂) :
    {ζ : ℂ | ‖ζ ^ 2 + (c : ℂ)‖ ≤ L₁} ⊆ quadraticCassini c L₂ :=
  fun _ h => lt_of_le_of_lt h hL

theorem quadraticCassini_common_foci :
    Complex.I ∈ quadraticCassini 1 2 ∧ -Complex.I ∈ quadraticCassini 1 2 ∧
      Complex.I ∈ quadraticCassini 1 4 ∧ -Complex.I ∈ quadraticCassini 1 4 := by
  norm_num [quadraticCassini, Complex.I_sq, even_two.neg_pow]

/-- The quadratic wall crosses the positive imaginary axis at
`i sqrt(c+L)`; its lower equator follows by evenness. -/
theorem quadraticCassini_equator {c L : ℝ} (hc : 0 ≤ c) (hL : 0 ≤ L) :
    ‖(Complex.I * (Real.sqrt (c + L) : ℂ)) ^ 2 + (c : ℂ)‖ = L := by
  have hSq : (Real.sqrt (c + L)) ^ 2 = c + L := Real.sq_sqrt (add_nonneg hc hL)
  rw [mul_pow, Complex.I_sq, ← Complex.ofReal_pow, hSq]
  have h : (-1 : ℂ) * ((c + L : ℝ) : ℂ) + (c : ℂ) = ((-L : ℝ) : ℂ) := by
    simp only [Complex.ofReal_add, Complex.ofReal_neg]
    ring
  rw [h, Complex.norm_real, Real.norm_eq_abs, abs_neg, abs_of_nonneg hL]

/-- Two quadratic levels with different polynomial shifts give a genuinely
non-nested comparison. The witnesses lie on the real axis and the equator. -/
theorem quadraticCassini_crossing_example :
    ¬ quadraticCassini 1 4 ⊆ quadraticCassini 2 4 ∧
      ¬ quadraticCassini 2 4 ⊆ quadraticCassini 1 4 := by
  have hAxisOne : (3 / 2 : ℂ) ∈ quadraticCassini 1 4 := by
    change ‖(3 / 2 : ℂ) ^ 2 + (1 : ℝ)‖ < 4
    have h : (3 / 2 : ℂ) ^ 2 + (1 : ℝ) = ((13 / 4 : ℝ) : ℂ) := by norm_num
    rw [h, Complex.norm_real, Real.norm_eq_abs]
    norm_num
  have hAxisTwo : (3 / 2 : ℂ) ∉ quadraticCassini 2 4 := by
    change ¬ ‖(3 / 2 : ℂ) ^ 2 + (2 : ℝ)‖ < 4
    have h : (3 / 2 : ℂ) ^ 2 + (2 : ℝ) = ((17 / 4 : ℝ) : ℂ) := by norm_num
    rw [h, Complex.norm_real, Real.norm_eq_abs]
    norm_num
  have hEqOne : Complex.I * (7 / 3) ∉ quadraticCassini 1 4 := by
    change ¬ ‖(Complex.I * (7 / 3)) ^ 2 + (1 : ℝ)‖ < 4
    have h : (Complex.I * (7 / 3)) ^ 2 + (1 : ℝ) = ((-40 / 9 : ℝ) : ℂ) := by
      rw [mul_pow, Complex.I_sq]
      norm_num
    rw [h, Complex.norm_real, Real.norm_eq_abs]
    norm_num
  have hEqTwo : Complex.I * (7 / 3) ∈ quadraticCassini 2 4 := by
    change ‖(Complex.I * (7 / 3)) ^ 2 + (2 : ℝ)‖ < 4
    have h : (Complex.I * (7 / 3)) ^ 2 + (2 : ℝ) = ((-31 / 9 : ℝ) : ℂ) := by
      rw [mul_pow, Complex.I_sq]
      norm_num
    rw [h, Complex.norm_real, Real.norm_eq_abs]
    norm_num
  exact ⟨fun h => hAxisTwo (h hAxisOne), fun h => hEqOne (h hEqTwo)⟩

end InverseScattering
