module

public import InverseScattering.WallIntersectionAngle
public import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Tactic.FinCases
import Lean.Elab.Tactic.Omega

/-! # The weighted leading-jet obstruction at a characteristic fold -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open MvPolynomial

/-- The mixed derivative kills every monomial involving both characteristic
coordinates in the leading weighted jet. -/
theorem weightedFoldJet_coeff_axis {P : MvPolynomial (Fin 2) ℂ} {d : Fin 2 →₀ ℕ}
    (hMix : pderiv 1 (pderiv 0 P) = 0) (h : P.coeff d ≠ 0) :
    d 0 = 0 ∨ d 1 = 0 := by
  classical
  by_contra! hBoth
  have h0 : 0 < d 0 := Nat.pos_of_ne_zero hBoth.1
  have h1 : 0 < d 1 := Nat.pos_of_ne_zero hBoth.2
  let oneAt₀ : Fin 2 →₀ ℕ := Finsupp.single 0 1
  let oneAt₁ : Fin 2 →₀ ℕ := Finsupp.single 1 1
  let e := d - (oneAt₁ + oneAt₀)
  have hle : oneAt₁ + oneAt₀ ≤ d := by
    intro j
    fin_cases j
    · simpa [oneAt₀, oneAt₁, Finsupp.add_apply, Finsupp.single_apply] using (Nat.succ_le_iff.mpr h0)
    · simpa [oneAt₀, oneAt₁, Finsupp.add_apply, Finsupp.single_apply] using (Nat.succ_le_iff.mpr h1)
  have he : e + oneAt₁ + oneAt₀ = d := by
    rw [add_assoc]
    exact tsub_add_cancel_of_le hle
  have hc := congrArg (fun Q : MvPolynomial (Fin 2) ℂ => Q.coeff e) hMix
  simp only [coeff_pderiv, AddMonoidAlgebra.coeff_zero] at hc
  change P.coeff (e + oneAt₁ + oneAt₀) *
    (↑((e + oneAt₁ : Fin 2 →₀ ℕ) 0) + 1) * (↑(e 1) + 1) = 0 at hc
  rw [he] at hc
  have hCast (n : ℕ) : (↑n + 1 : ℂ) ≠ 0 := by
    exact_mod_cast Nat.succ_ne_zero n
  exact (mul_ne_zero (mul_ne_zero h (hCast _)) (hCast _)) hc

/-- For arbitrary positive integer weights, a weighted homogeneous jet
whose mixed derivative vanishes is supported at its two allowed pure powers. -/
theorem weightedFoldJet_support {P : MvPolynomial (Fin 2) ℂ} {m n L : ℕ}
    (hm : 0 < m) (hn : 0 < n)
    (hWeight : ∀ d : Fin 2 →₀ ℕ, P.coeff d ≠ 0 → m * d 0 + n * d 1 = L)
    (hMix : pderiv 1 (pderiv 0 P) = 0)
    {d : Fin 2 →₀ ℕ} (hd : P.coeff d ≠ 0) :
    (d = Finsupp.single 0 (L / m) ∧ m * (L / m) = L) ∨
      (d = Finsupp.single 1 (L / n) ∧ n * (L / n) = L) := by
  have hw := hWeight d hd
  rcases weightedFoldJet_coeff_axis hMix hd with h0 | h1
  · right
    have he : n * d 1 = L := by simpa [h0] using hw
    have hdiv : L / n = d 1 := by rw [← he, Nat.mul_div_cancel_left _ hn]
    rw [hdiv]
    refine ⟨?_, he⟩
    ext j
    fin_cases j
    · simpa [Finsupp.single_apply] using h0
    · simp
  · left
    have he : m * d 0 = L := by simpa [h1] using hw
    have hdiv : L / m = d 0 := by rw [← he, Nat.mul_div_cancel_left _ hm]
    rw [hdiv]
    refine ⟨?_, he⟩
    ext j
    fin_cases j
    · simp
    · simpa [Finsupp.single_apply] using h1

/-- An actual positive-weight leading polynomial is the sum of its two pure
characteristic monomials. Either coefficient may vanish before imposing a wall. -/
theorem weightedFoldJet_eq_axis_powers {P : MvPolynomial (Fin 2) ℂ} {m n L : ℕ}
    (hm : 0 < m) (hn : 0 < n) (hL : 0 < L)
    (hWeight : ∀ d : Fin 2 →₀ ℕ, P.coeff d ≠ 0 → m * d 0 + n * d 1 = L)
    (hMix : pderiv 1 (pderiv 0 P) = 0) :
    P = C (P.coeff (Finsupp.single 0 (L / m))) * X 0 ^ (L / m) +
      C (P.coeff (Finsupp.single 1 (L / n))) * X 1 ^ (L / n) := by
  classical
  rw [C_mul_X_pow_eq_monomial, C_mul_X_pow_eq_monomial]
  ext d
  simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, coeff_monomial]
  let d₀ : Fin 2 →₀ ℕ := Finsupp.single 0 (L / m)
  let d₁ : Fin 2 →₀ ℕ := Finsupp.single 1 (L / n)
  change P.coeff d = (if d₀ = d then P.coeff d₀ else 0) +
    (if d₁ = d then P.coeff d₁ else 0)
  by_cases h0 : d₀ = d <;> by_cases h1 : d₁ = d
  · have hd : d = 0 := by
      ext j
      fin_cases j
      · rw [← h1]
        simp [d₁]
      · rw [← h0]
        simp [d₀]
    have hz : P.coeff d = 0 := by
      by_contra h
      have hw := hWeight d h
      have hzero : 0 = L := by simpa [hd] using hw
      omega
    simp [h0, h1, hz]
  · simp [h0, h1]
  · simp [h0, h1]
  · have hz : P.coeff d = 0 := by
      by_contra h
      rcases weightedFoldJet_support hm hn hWeight hMix h with hs | hs
      · exact h0 hs.1.symm
      · exact h1 hs.1.symm
    simp [h0, h1, hz]

/-- A wall with strictly higher order in the folded variable gives
the vanishing pure-t coefficient, incompatible with the lower folded wall. -/
theorem weightedFoldJet_no_higher_contact {A B a : ℂ} {p : ℕ}
    (hJet : A ≠ 0 ∨ B ≠ 0) (ha : a ≠ 0)
    (hLower : A * a ^ p + B = 0) (hHigher : B = 0) : False := by
  have hA : A ≠ 0 := hJet.resolve_right (fun hB => hB hHigher)
  rw [hHigher, add_zero] at hLower
  exact mul_ne_zero hA (pow_ne_zero p ha) hLower

/-- Nonzero leading coefficients of two folds of one order have a quotient
that is a root of unity. These are the evaluations of the same pure jet. -/
theorem weightedFoldJet_equal_order_ratio_pow {A B a b : ℂ} {p : ℕ}
    (hJet : A ≠ 0 ∨ B ≠ 0) (hb : b ≠ 0)
    (h₁ : A * a ^ p + B = 0) (h₂ : A * b ^ p + B = 0) :
    (a / b) ^ p = 1 :=
  pure_power_zero_slopes_ratio_pow hJet.symm hb (by rwa [add_comm]) (by rwa [add_comm])

/-- A finite common cover preserves the root-of-unity restriction on the
projected leading coefficients. -/
theorem weightedFoldJet_projected_ratio_pow {a b : ℂ} {p q : ℕ}
    (h : (a / b) ^ p = 1) : (a ^ q / b ^ q) ^ p = 1 := by
  rw [← div_pow, pow_right_comm, h, one_pow]

end InverseScattering
