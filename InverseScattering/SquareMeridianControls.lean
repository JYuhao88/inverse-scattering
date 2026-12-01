module

public import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.GCongr

/-! # Exact finite arithmetic for the two square-meridian doublets -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

private theorem squareMeridian_index_le_eight {p q : ℕ} (h : p ^ 2 + q ^ 2 = 65) :
    p ≤ 8 := by
  by_contra! hp
  have h9 : 9 ≤ p := by omega
  have hsq : (9 : ℕ) ^ 2 ≤ p ^ 2 := by gcongr
  norm_num at hsq
  omega

/-- Exactly four positive integer separated indices occur at energy 65. -/
theorem squareMeridian_modes_of_energy_sixtyFive {p q : ℕ}
    (hp : 0 < p) (hq : 0 < q) :
    p ^ 2 + q ^ 2 = 65 ↔
      (p, q) = (8, 1) ∨ (p, q) = (4, 7) ∨ (p, q) = (7, 4) ∨ (p, q) = (1, 8) := by
  constructor
  · intro h
    have hp8 := squareMeridian_index_le_eight h
    have hq8 := squareMeridian_index_le_eight (q := p) (by simpa only [add_comm] using h)
    interval_cases p <;> interval_cases q <;> norm_num at *
  · rintro (h | h | h | h) <;> rcases Prod.mk.inj h with ⟨rfl, rfl⟩ <;> decide

/-- The vertical frequencies 1 and 7 give the two mirror-even square modes. -/
theorem squareMeridian_even_modes_of_energy_sixtyFive {p q : ℕ}
    (hp : 0 < p) (hq : 0 < q) :
    p ^ 2 + q ^ 2 = 65 ∧ q % 2 = 1 ↔ (p, q) = (8, 1) ∨ (p, q) = (4, 7) := by
  rw [squareMeridian_modes_of_energy_sixtyFive hp hq]
  constructor
  · rintro ⟨h | h | h | h, hParity⟩ <;> rcases Prod.mk.inj h with ⟨rfl, rfl⟩ <;>
      norm_num at *
  · rintro (h | h) <;> rcases Prod.mk.inj h with ⟨rfl, rfl⟩ <;> decide

/-- The vertical frequencies 4 and 8 give the two mirror-odd square modes. -/
theorem squareMeridian_odd_modes_of_energy_sixtyFive {p q : ℕ}
    (hp : 0 < p) (hq : 0 < q) :
    p ^ 2 + q ^ 2 = 65 ∧ q % 2 = 0 ↔ (p, q) = (7, 4) ∨ (p, q) = (1, 8) := by
  rw [squareMeridian_modes_of_energy_sixtyFive hp hq]
  constructor
  · rintro ⟨h | h | h | h, hParity⟩ <;> rcases Prod.mk.inj h with ⟨rfl, rfl⟩ <;>
      norm_num at *
  · rintro (h | h) <;> rcases Prod.mk.inj h with ⟨rfl, rfl⟩ <;> decide

/-- Cosine coefficients of the six normalized Neumann products on the
vertical side of the square, in even-diagonal, even off-diagonal,
odd-diagonal, odd off-diagonal order. -/
@[expose] def squareMeridianCosineCoefficients (K : Type*) [Ring K] :
    Fin 6 → ℕ → K :=
  ![fun n => (if n = 0 then 1 else 0) - (if n = 2 then 1 else 0),
    fun n => (if n = 0 then 1 else 0) - (if n = 14 then 1 else 0),
    fun n => (if n = 6 then 1 else 0) - (if n = 8 then 1 else 0),
    fun n => (if n = 0 then 1 else 0) - (if n = 8 then 1 else 0),
    fun n => (if n = 0 then 1 else 0) - (if n = 16 then 1 else 0),
    fun n => (if n = 4 then 1 else 0) - (if n = 12 then 1 else 0)]

/-- Frequencies 2, 14, 6, 16, 12, then 8 successively detect all six
coefficients. No constant-frequency test is needed. -/
theorem squareMeridianCosineCoefficients_linearIndependent (K : Type*) [Ring K] :
    LinearIndependent K (squareMeridianCosineCoefficients K) := by
  apply Fintype.linearIndependent_iff.mpr
  intro c hc
  have hEval (n : ℕ) : ∑ i, c i * squareMeridianCosineCoefficients K i n = 0 := by
    have h := congrFun hc n
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] using h
  have h0 : c 0 = 0 := by simpa [squareMeridianCosineCoefficients, Fin.sum_univ_succ] using hEval 2
  have h1 : c 1 = 0 := by simpa [squareMeridianCosineCoefficients, Fin.sum_univ_succ] using hEval 14
  have h2 : c 2 = 0 := by simpa [squareMeridianCosineCoefficients, Fin.sum_univ_succ] using hEval 6
  have h4 : c 4 = 0 := by simpa [squareMeridianCosineCoefficients, Fin.sum_univ_succ] using hEval 16
  have h5 : c 5 = 0 := by simpa [squareMeridianCosineCoefficients, Fin.sum_univ_succ] using hEval 12
  have h3 : c 3 = 0 := by
    simpa [squareMeridianCosineCoefficients, Fin.sum_univ_succ, h2] using hEval 8
  intro i
  fin_cases i <;> assumption

end InverseScattering
