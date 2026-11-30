module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-! # Independence of the mixed even and odd angular columns

The two physical two-column independence statements are inputs to this
algebraic step. Their derivation from exterior fields remains a paper argument.
-/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- Two angular columns on a real set, the second with a coordinate factor. -/
@[expose] def mixedParityPair (S : Set ℝ) (F G : ℝ → ℂ) : Fin 2 → (S → ℂ) :=
  ![fun x => F x, fun x => ((x : ℝ) : ℂ) * G x]

/-- The angular columns in coefficient order `a,b,c,d`. -/
@[expose] def mixedParityColumns (S : Set ℝ) (E O : ℝ → ℂ) : Fin 4 → (S → ℂ) :=
  ![fun x => E x, fun x => ((x : ℝ) : ℂ) * E x,
    fun x => O x, fun x => ((x : ℝ) : ℂ) * O x]

private theorem mixedParityPair_coefficients_eq_zero {S : Set ℝ} {F G : ℝ → ℂ}
    (hLI : LinearIndependent ℂ (mixedParityPair S F G)) {u v : ℂ}
    (h : ∀ x ∈ S, u * F x + v * ((x : ℂ) * G x) = 0) :
    u = 0 ∧ v = 0 := by
  let coef : Fin 2 → ℂ := ![u, v]
  have hRel : ∑ j, coef j • mixedParityPair S F G j = 0 := by
    rw [Fin.sum_univ_two]
    funext x
    simpa [coef, mixedParityPair, smul_eq_mul] using h x x.property
  have hc := Fintype.linearIndependent_iff.mp hLI coef hRel
  exact ⟨hc 0, hc 1⟩

/-- Reflection separates the even pair `E, μ O` and the odd pair `O, μ E`.
Their independence forces all coefficients of the mixed relation to vanish. -/
theorem mixedParity_coefficients_eq_zero {S : Set ℝ} {E O : ℝ → ℂ}
    (hS : ∀ x ∈ S, -x ∈ S)
    (hE : ∀ x ∈ S, E (-x) = E x)
    (hO : ∀ x ∈ S, O (-x) = -O x)
    (hEven : LinearIndependent ℂ (mixedParityPair S E O))
    (hOdd : LinearIndependent ℂ (mixedParityPair S O E))
    {a b c d : ℂ}
    (hRel : ∀ x ∈ S, (a + b * (x : ℂ)) * E x + (c + d * (x : ℂ)) * O x = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  have hSplit (x : ℝ) (hx : x ∈ S) :
      (a * E x + d * ((x : ℂ) * O x) = 0) ∧
        (c * O x + b * ((x : ℂ) * E x) = 0) := by
    have hp := hRel x hx
    have hn := hRel (-x) (hS x hx)
    rw [hE x hx, hO x hx, Complex.ofReal_neg] at hn
    have htwo : (2 : ℂ) ≠ 0 := by norm_num
    have he : 2 * (a * E x + d * ((x : ℂ) * O x)) = 0 := by
      linear_combination hp + hn
    have ho : 2 * (c * O x + b * ((x : ℂ) * E x)) = 0 := by
      linear_combination hp - hn
    exact ⟨(mul_eq_zero.mp he).resolve_left htwo, (mul_eq_zero.mp ho).resolve_left htwo⟩
  obtain ⟨ha, hd⟩ := mixedParityPair_coefficients_eq_zero hEven
    (fun x hx => (hSplit x hx).1)
  obtain ⟨hc, hb⟩ := mixedParityPair_coefficients_eq_zero hOdd
    (fun x hx => (hSplit x hx).2)
  exact ⟨ha, hb, hc, hd⟩

/-- The concrete full observation interval is closed under reflection. -/
theorem mixedParity_coefficients_eq_zero_on_unitInterval {E O : ℝ → ℂ}
    (hE : ∀ x ∈ Set.Icc (-1 : ℝ) 1, E (-x) = E x)
    (hO : ∀ x ∈ Set.Icc (-1 : ℝ) 1, O (-x) = -O x)
    (hEven : LinearIndependent ℂ (mixedParityPair (Set.Icc (-1 : ℝ) 1) E O))
    (hOdd : LinearIndependent ℂ (mixedParityPair (Set.Icc (-1 : ℝ) 1) O E))
    {a b c d : ℂ}
    (hRel : ∀ x ∈ Set.Icc (-1 : ℝ) 1,
      (a + b * (x : ℂ)) * E x + (c + d * (x : ℂ)) * O x = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  apply mixedParity_coefficients_eq_zero _ hE hO hEven hOdd hRel
  intro x hx
  exact ⟨by simpa using neg_le_neg hx.2, by simpa using neg_le_neg hx.1⟩

/-- The four columns are independent exactly when both parity pairs
are independent. The reverse direction simply selects subfamilies. -/
theorem linearIndependent_mixedParityColumns_iff {S : Set ℝ} {E O : ℝ → ℂ}
    (hS : ∀ x ∈ S, -x ∈ S)
    (hE : ∀ x ∈ S, E (-x) = E x)
    (hO : ∀ x ∈ S, O (-x) = -O x) :
    LinearIndependent ℂ (mixedParityColumns S E O) ↔
      LinearIndependent ℂ (mixedParityPair S E O) ∧
        LinearIndependent ℂ (mixedParityPair S O E) := by
  constructor
  · intro hLI
    let evenIndices : Fin 2 → Fin 4 := ![0, 3]
    let oddIndices : Fin 2 → Fin 4 := ![2, 1]
    have he : Function.Injective evenIndices := by
      change ∀ i j, (![0, 3] : Fin 2 → Fin 4) i = (![0, 3] : Fin 2 → Fin 4) j → i = j
      decide
    have ho : Function.Injective oddIndices := by
      change ∀ i j, (![2, 1] : Fin 2 → Fin 4) i = (![2, 1] : Fin 2 → Fin 4) j → i = j
      decide
    have heq : mixedParityColumns S E O ∘ evenIndices = mixedParityPair S E O := by
      funext i
      fin_cases i <;> rfl
    have hoq : mixedParityColumns S E O ∘ oddIndices = mixedParityPair S O E := by
      funext i
      fin_cases i <;> rfl
    exact ⟨heq ▸ hLI.comp evenIndices he, hoq ▸ hLI.comp oddIndices ho⟩
  · rintro ⟨hEven, hOdd⟩
    apply Fintype.linearIndependent_iff.mpr
    intro coeff hRel
    have hf (x : ℝ) (hx : x ∈ S) :
        (coeff 0 + coeff 1 * (x : ℂ)) * E x + (coeff 2 + coeff 3 * (x : ℂ)) * O x = 0 := by
      have he := congrFun hRel ⟨x, hx⟩
      simp only [Fin.sum_univ_four, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at he
      change coeff 0 * E x + coeff 1 * ((x : ℂ) * E x) +
        coeff 2 * O x + coeff 3 * ((x : ℂ) * O x) = 0 at he
      linear_combination he
    obtain ⟨ha, hb, hc, hd⟩ := mixedParity_coefficients_eq_zero hS hE hO hEven hOdd hf
    intro i
    fin_cases i <;> assumption

end InverseScattering
