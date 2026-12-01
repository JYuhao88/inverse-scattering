module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Ring

/-! # The exact trace-free decomposition of a symmetric cubic tensor in three dimensions -/

public noncomputable section
open Finset
open scoped BigOperators
set_option autoImplicit false

namespace InverseScattering

abbrev Cubic3 := Fin 3 → Fin 3 → Fin 3 → ℝ

def cubicTrace (T : Cubic3) (i : Fin 3) : ℝ :=
  ∑ j : Fin 3, T i j j

def cubicTracePart (v : Fin 3 → ℝ) (i j k : Fin 3) : ℝ :=
  ((if k = j then v i else 0) + (if k = i then v j else 0) +
    (if j = i then v k else 0)) / 5

def cubicPair (T U : Cubic3) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, T i j k * U i j k

theorem cubicTracePart_trace (v : Fin 3 → ℝ) : cubicTrace (cubicTracePart v) = v := by
  funext i
  simp only [cubicTrace, cubicTracePart, ite_true, ← Finset.sum_div, Finset.sum_add_distrib,
    sum_const, card_univ, Fintype.card_fin, sum_ite_eq', mem_univ, nsmul_eq_mul]
  simp only [Nat.cast_ofNat]
  ring

theorem cubicPair_tracePart (T : Cubic3) (v : Fin 3 → ℝ)
    (h12 : ∀ i j k, T i j k = T j i k)
    (h23 : ∀ i j k, T i j k = T i k j) :
    cubicPair T (cubicTracePart v) = (3 / 5 : ℝ) * ∑ i : Fin 3, v i * cubicTrace T i := by
  let m := ∑ i : Fin 3, v i * cubicTrace T i
  have hFirst :
      (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        T i j k * (if k = j then v i else 0)) = m := by
    simp only [mul_ite, mul_zero, sum_ite_eq', mem_univ, ite_true, m, cubicTrace,
      mul_sum, mul_comm]
  have hSecond :
      (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        T i j k * (if k = i then v j else 0)) = m := by
    simp only [mul_ite, mul_zero, sum_ite_eq', mem_univ, ite_true]
    rw [sum_comm]
    simp only [h12 _ _ _, m, cubicTrace, mul_sum, mul_comm]
  have hThird :
      (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        T i j k * (if j = i then v k else 0)) = m := by
    have hh (i k : Fin 3) : T i i k = T k i i := (h23 i i k).trans (h12 i k i)
    have hSelect (i : Fin 3) :
        (∑ j : Fin 3, ∑ k : Fin 3, T i j k * (if j = i then v k else 0)) =
          ∑ k : Fin 3, T i i k * v k := by
      rw [sum_comm]
      simp only [mul_ite, mul_zero, sum_ite_eq', mem_univ, ite_true]
    simp_rw [hSelect]
    rw [sum_comm]
    simp only [hh, m, cubicTrace, mul_sum, mul_comm]
  change _ = (3 / 5 : ℝ) * m
  unfold cubicPair cubicTracePart
  simp only [← mul_div_assoc, mul_add, ← sum_div, sum_add_distrib]
  rw [hFirst, hSecond, hThird]
  ring

/-- Subtracting the symmetric trace component leaves exactly the cubic
energy minus three fifths of the squared trace-vector norm. -/
theorem cubicTraceFree_energy (T : Cubic3)
    (h12 : ∀ i j k, T i j k = T j i k)
    (h23 : ∀ i j k, T i j k = T i k j) :
    let v := cubicTrace T
    let U := cubicTracePart v
    let Z := fun i j k => T i j k - U i j k
    cubicPair Z Z = cubicPair T T - (3 / 5 : ℝ) * ∑ i : Fin 3, (v i)^2 := by
  dsimp only
  let v := cubicTrace T
  let U := cubicTracePart v
  have hU12 : ∀ i j k, U i j k = U j i k := by
    intro i j k
    by_cases hij : i = j
    · subst j
      rfl
    · have hji := Ne.symm hij
      simp only [U, cubicTracePart, hji, hij, ite_false, add_comm]
  have hU23 : ∀ i j k, U i j k = U i k j := by
    intro i j k
    by_cases hjk : j = k
    · subst k
      rfl
    · have hkj := Ne.symm hjk
      simp only [U, cubicTracePart, hkj, hjk, ite_false, zero_add, add_comm]
  have hCross : cubicPair T U = (3 / 5 : ℝ) * ∑ i : Fin 3, (v i)^2 := by
    simpa only [U, v, pow_two] using cubicPair_tracePart T v h12 h23
  have hUH : cubicPair U U = (3 / 5 : ℝ) * ∑ i : Fin 3, (v i)^2 := by
    simpa only [U, cubicTracePart_trace, pow_two] using cubicPair_tracePart U v hU12 hU23
  have hPoint (a b : ℝ) : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by ring
  change cubicPair (fun i j k => T i j k - U i j k)
    (fun i j k => T i j k - U i j k) = cubicPair T T - _
  simp only [cubicPair, hPoint, sum_add_distrib, sum_sub_distrib, ← mul_sum]
  change cubicPair T T - 2 * cubicPair T U + cubicPair U U =
    cubicPair T T - (3 / 5 : ℝ) * ∑ i : Fin 3, (v i)^2
  rw [hCross, hUH]
  ring

end InverseScattering
