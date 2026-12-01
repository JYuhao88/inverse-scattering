module

public import Mathlib.Algebra.Polynomial.Degree.Lemmas
public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Polynomial square obstruction for a distance from an axial focus -/

public section

open Polynomial

set_option autoImplicit false

namespace InverseScattering

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

/-- Adding a nonzero quadratic-or-lower term with no linear coefficient to
the square of a polynomial of degree at least two cannot give a second
square if the original polynomial has nonzero linear coefficient. -/
theorem not_isSquare_add_of_natDegree_ge_two_of_coeff_one_ne_zero
    {A D : K[X]} (hA : 2 ≤ A.natDegree) (hA₁ : A.coeff 1 ≠ 0)
    (hD : D ≠ 0) (hDdeg : D.natDegree ≤ 2) (hD₁ : D.coeff 1 = 0) :
    ¬ IsSquare (A ^ 2 + D) := by
  rintro ⟨B, hB⟩
  let p := B - A
  let q := B + A
  have hprod : p * q = D := by
    dsimp [p, q]
    calc
      (B - A) * (B + A) = B * B - A ^ 2 := by ring
      _ = D := by rw [← hB, add_sub_cancel_left]
  have hp : p ≠ 0 := fun hz => hD (by simpa [hz] using hprod.symm)
  have hq : q ≠ 0 := fun hz => hD (by simpa [hz] using hprod.symm)
  have hsum : p.natDegree + q.natDegree ≤ 2 := by
    rw [← natDegree_mul hp hq, hprod]
    exact hDdeg
  have hdiff : q - p = C (2 : K) * A := by
    dsimp [p, q]
    rw [map_ofNat]
    ring
  have hmax : 2 ≤ max q.natDegree p.natDegree := by
    calc
      2 ≤ A.natDegree := hA
      _ = (q - p).natDegree := by rw [hdiff, natDegree_C_mul (by norm_num : (2 : K) ≠ 0)]
      _ ≤ max q.natDegree p.natDegree := natDegree_sub_le q p
  have hconst : p.natDegree = 0 ∨ q.natDegree = 0 := by omega
  have hleft {P Q : K[X]} (hP : P ≠ 0) (hPdeg : P.natDegree = 0)
      (hPQ : P * Q = D) : P.coeff 1 = 0 ∧ Q.coeff 1 = 0 := by
    have heq : P = C (P.coeff 0) := eq_C_of_natDegree_eq_zero hPdeg
    have hc : P.coeff 0 ≠ 0 := by
      intro hz
      exact hP (by simpa [hz] using heq)
    have hcoeff := congrArg (fun r : K[X] => r.coeff 1) hPQ
    rw [heq, coeff_C_mul, hD₁] at hcoeff
    exact ⟨coeff_eq_zero_of_natDegree_lt (by omega), (mul_eq_zero.mp hcoeff).resolve_left hc⟩
  have hpq : p.coeff 1 = 0 ∧ q.coeff 1 = 0 := by
    rcases hconst with hc | hc
    · exact hleft hp hc hprod
    · exact (hleft hq hc (by rwa [mul_comm])).symm
  have hz := congrArg (fun r : K[X] => r.coeff 1) hdiff
  rw [coeff_sub, hpq.1, hpq.2, sub_zero, coeff_C_mul] at hz
  exact hA₁ ((mul_eq_zero.mp hz.symm).resolve_left (by norm_num))

/-- The focal squared distance is nonsquare whenever the shift does not
cancel the radial polynomial’s linear coefficient. -/
theorem focalDistancePolynomial_not_isSquare_of_coeff_one_ne
    {R : K[X]} {c : K} (hR : 2 ≤ R.natDegree) (hR₁ : R.coeff 1 ≠ c) (hc : c ≠ 0) :
    ¬ IsSquare ((R - C c * X) ^ 2 + C (c ^ 2) * (1 - X ^ 2)) := by
  apply not_isSquare_add_of_natDegree_ge_two_of_coeff_one_ne_zero
  · have hlt : (C c * X).natDegree < R.natDegree := by
      rw [natDegree_C_mul_X _ hc]
      omega
    exact (natDegree_sub_eq_left_of_natDegree_lt hlt).symm ▸ hR
  · simpa [coeff_sub, coeff_C_mul_X, sub_ne_zero] using hR₁
  · have hn : (1 - X ^ 2 : K[X]) ≠ 0 := by
      intro heq
      have hz := congrArg (fun p : K[X] => p.coeff 2) heq
      change (1 - X ^ 2 : K[X]).coeff 2 = (0 : K[X]).coeff 2 at hz
      rw [coeff_sub, coeff_one, coeff_X_pow_self, coeff_zero] at hz
      norm_num at hz
    exact mul_ne_zero (C_ne_zero.mpr (pow_ne_zero _ hc)) hn
  · apply (natDegree_C_mul_le _ _).trans
    exact (natDegree_sub_le _ _).trans (by simp [natDegree_pow])
  · rw [coeff_C_mul, coeff_sub, coeff_one, coeff_X_pow]
    norm_num

/-- A radial polynomial with vanishing linear coefficient has a nonsquare
squared distance to any nonzero axial focus. -/
theorem focalDistancePolynomial_not_isSquare
    {R : K[X]} {c : K} (hR : 2 ≤ R.natDegree) (hR₁ : R.coeff 1 = 0) (hc : c ≠ 0) :
    ¬ IsSquare ((R - C c * X) ^ 2 + C (c ^ 2) * (1 - X ^ 2)) :=
  focalDistancePolynomial_not_isSquare_of_coeff_one_ne hR (by rw [hR₁]; exact hc.symm) hc

/-- For distinct nonzero shifts, at least one squared focal distance is
nonsquare. There is no parity requirement on the radial polynomial. -/
theorem focalDistancePolynomial_pair_not_isSquare
    {R : K[X]} {a b : K} (hR : 2 ≤ R.natDegree) (ha : a ≠ 0) (hb : b ≠ 0)
    (hab : a ≠ b) :
    (¬ IsSquare ((R - C a * X) ^ 2 + C (a ^ 2) * (1 - X ^ 2))) ∨
      (¬ IsSquare ((R - C b * X) ^ 2 + C (b ^ 2) * (1 - X ^ 2))) := by
  by_cases hRa : R.coeff 1 = a
  · exact Or.inr (focalDistancePolynomial_not_isSquare_of_coeff_one_ne hR
      (hRa.trans_ne hab) hb)
  · exact Or.inl (focalDistancePolynomial_not_isSquare_of_coeff_one_ne hR hRa ha)

end InverseScattering
