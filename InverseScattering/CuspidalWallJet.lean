module

public import Mathlib.Algebra.Polynomial.Div
public import Mathlib.Algebra.Polynomial.Expand
import Mathlib.Algebra.Polynomial.Roots
import Lean.Elab.Tactic.Omega

/-! # Polynomial vanishing on the local cusp \(s=t^2,\ y=t^3\) -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open Polynomial
open scoped Polynomial

variable {R : Type*} [CommRing R]

/-- In the iterated polynomial ring the coefficient variable is \(s\) and
the outer variable is \(y\). This map substitutes \(s=t^2\) and \(y=t^3\). -/
@[expose] def cuspRestriction : R[X][X] →+* R[X] :=
  Polynomial.eval₂RingHom (Polynomial.expand R 2).toRingHom (X ^ 3)

/-- The cusp equation in the iterated polynomial ring. -/
@[expose] def cuspPolynomial : R[X][X] :=
  X ^ 2 - C (X ^ 3 : R[X])

/-- The two terms in a remainder of normal degree at most one have disjoint
even and odd supports after the cusp substitution. -/
theorem cuspRestriction_remainder_eq_zero_iff (a b : R[X]) :
    cuspRestriction (C a + C b * X) = 0 ↔ a = 0 ∧ b = 0 := by
  have hmap : cuspRestriction (C a + C b * X) =
      expand R 2 a + expand R 2 b * X ^ 3 := by
    simp [cuspRestriction]
  rw [hmap]
  constructor
  · intro h
    have hb : b = 0 := by
      ext n
      have hc := congrArg (fun p : R[X] => p.coeff (2 * n + 3)) h
      have hodd : ¬ 2 ∣ 2 * n + 3 := by
        rintro ⟨m, hm⟩
        omega
      rw [coeff_add, coeff_expand (by decide : 0 < (2 : ℕ)) a, ite_eq_right hodd,
        zero_add, coeff_mul_X_pow' _ _ _,
        ite_eq_left (by omega : 3 ≤ 2 * n + 3),
        Nat.add_sub_cancel, coeff_expand_mul' (by decide : 0 < (2 : ℕ))] at hc
      exact hc
    refine ⟨expand_injective (R := R) (by decide : 0 < (2 : ℕ)) ?_, hb⟩
    simpa [hb] using h
  · rintro ⟨rfl, rfl⟩
    simp

@[simp] theorem cuspRestriction_cuspPolynomial :
    cuspRestriction (cuspPolynomial (R := R)) = 0 := by
  change eval₂ (Polynomial.expand R 2).toRingHom (X ^ 3)
    (X ^ 2 - C (X ^ 3 : R[X])) = 0
  rw [eval₂_sub, eval₂_X_pow, eval₂_C]
  change ((X : R[X]) ^ 3) ^ 2 - expand R 2 (X ^ 3) = 0
  rw [map_pow, expand_X, ← pow_mul, ← pow_mul]
  exact sub_self _

/-- Vanishing after cusp substitution is exactly divisibility by the cusp
equation. The coefficient ring can itself carry the free tangential variables. -/
theorem cuspRestriction_eq_zero_iff_dvd (p : R[X][X]) :
    cuspRestriction p = 0 ↔ cuspPolynomial ∣ p := by
  nontriviality R
  have hmonic : (cuspPolynomial (R := R)).Monic :=
    monic_X_pow_sub_C _ (by decide)
  have hdegree : (cuspPolynomial (R := R)).degree ≤ 2 :=
    (degree_X_pow_sub_C (by decide : 0 < (2 : ℕ)) (X ^ 3 : R[X])).le
  constructor
  · intro hp
    let r := p %ₘ cuspPolynomial
    have hr : r = C (r.coeff 0) + C (r.coeff 1) * X := by
      have hs := (sum_modByMonic_coeff (p := p) (n := 2) hmonic hdegree).symm
      simpa [r, Fin.sum_univ_two, ← C_mul_X_pow_eq_monomial] using hs
    have hz : cuspRestriction r = 0 := by
      have h := congrArg cuspRestriction (modByMonic_add_div p cuspPolynomial)
      simpa [r, hp] using h
    rw [hr, cuspRestriction_remainder_eq_zero_iff] at hz
    exact (modByMonic_eq_zero_iff_dvd hmonic).mp (by simpa [hz.1, hz.2] using hr)
  · rintro ⟨q, rfl⟩
    simp

/-- Evaluation of the substituted polynomial agrees with evaluating the
original two variables at (s=t^2) and (y=t^3). -/
theorem eval_cuspRestriction (p : R[X][X]) (t : R) :
    (cuspRestriction p).eval t = p.eval₂ (Polynomial.evalRingHom (t ^ 2)) (t ^ 3) := by
  have hcoeff : (Polynomial.evalRingHom t).comp (expand R 2).toRingHom =
      Polynomial.evalRingHom (t ^ 2) := by
    apply RingHom.ext
    intro a
    change (expand R 2 a).eval t = a.eval (t ^ 2)
    rw [expand_eq_comp_X_pow, eval_comp, eval_pow, eval_X]
  change Polynomial.evalRingHom t (p.eval₂ (expand R 2).toRingHom (X ^ 3)) = _
  rw [hom_eval₂, hcoeff]
  simp

/-- A polynomial that vanishes pointwise on infinitely many parameters of
the cusp is divisible by its defining equation. -/
theorem cuspPolynomial_dvd_of_eval_eq_zero [IsDomain R] (p : R[X][X])
    {s : Set R} (hs : s.Infinite)
    (hp : ∀ t ∈ s, p.eval₂ (Polynomial.evalRingHom (t ^ 2)) (t ^ 3) = 0) :
    cuspPolynomial ∣ p := by
  apply (cuspRestriction_eq_zero_iff_dvd p).mp
  apply (cuspRestriction p).eq_zero_of_infinite_isRoot
  apply hs.mono
  intro t ht
  change (cuspRestriction p).eval t = 0
  rw [eval_cuspRestriction]
  exact hp t ht

end InverseScattering
