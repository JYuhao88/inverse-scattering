module

public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow

/-! # Critical algebraic branches and the elimination polynomial -/

public section

open Filter Polynomial
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- Along a stationary branch, differentiating the bivariate polynomial
only differentiates the horizontal polynomial variable. -/
theorem hasDerivAt_meridian_polynomial_of_stationary
    (H : Polynomial (Polynomial ℝ)) {x : ℝ → ℝ} {h : ℝ}
    (hx : HasDerivAt x 0 h) :
    HasDerivAt (fun t => H.eval₂ (evalRingHom (x t)) t)
      (H.derivative.eval₂ (evalRingHom (x h)) h) h := by
  induction H using Polynomial.induction_on' with
  | add P Q hP hQ =>
    simpa only [eval₂_add, derivative_add] using hP.fun_add hQ
  | monomial n P =>
    have hP : HasDerivAt (fun t => P.eval (x t)) 0 h := by
      simpa only [Function.comp_def, mul_zero] using (P.hasDerivAt (x h)).comp h hx
    simpa only [derivative_monomial, eval₂_monomial, map_mul, map_natCast, coe_evalRingHom,
      zero_mul, zero_add, mul_assoc] using hP.fun_mul (hasDerivAt_pow n h)

/-- At a stationary point of a local algebraic branch, the frozen horizontal
polynomial and its first derivative vanish at the parameter of the point. -/
theorem meridian_polynomial_common_root_of_stationary
    (H : Polynomial (Polynomial ℝ)) {x : ℝ → ℝ} {h : ℝ}
    (hx : HasDerivAt x 0 h)
    (hRelation : (fun t => H.eval₂ (evalRingHom (x t)) t) =ᶠ[𝓝 h] 0) :
    H.eval₂ (evalRingHom (x h)) h = 0 ∧
      H.derivative.eval₂ (evalRingHom (x h)) h = 0 := by
  have hd := HasDerivAt.congr_of_eventuallyEq
    (hasDerivAt_meridian_polynomial_of_stationary H hx) hRelation.symm
  exact ⟨hRelation.self_of_nhds, hd.deriv.symm.trans
    (congrFun (deriv_zero : deriv (0 : ℝ → ℝ) = 0) h)⟩

/-- A stationary branch value must vanish in the horizontal resultant.
The degree bounds are those of the unspecialized polynomials. -/
theorem meridian_polynomial_resultant_eval_eq_zero_of_stationary
    (H : Polynomial (Polynomial ℝ)) {x : ℝ → ℝ} {h : ℝ} {m n : ℕ}
    (hx : HasDerivAt x 0 h)
    (hRelation : (fun t => H.eval₂ (evalRingHom (x t)) t) =ᶠ[𝓝 h] 0)
    (hH : H.natDegree ≤ m) (hD : H.derivative.natDegree ≤ n) (hDeg : m ≠ 0 ∨ n ≠ 0) :
    (H.resultant H.derivative m n).eval (x h) = 0 := by
  obtain ⟨hRoot, hCrit⟩ := meridian_polynomial_common_root_of_stationary H hx hRelation
  obtain ⟨P, Q, -, -, he⟩ := exists_mul_add_mul_eq_C_resultant H H.derivative hH hD hDeg
  have hEval := congrArg (fun p : Polynomial (Polynomial ℝ) => p.eval₂ (evalRingHom (x h)) h) he
  simpa only [eval₂_add, eval₂_mul, eval₂_C, hRoot, hCrit, zero_mul, add_zero,
    coe_evalRingHom] using hEval.symm

/-- A stationary value lies on the leading coefficient or discriminant
locus. Thus the discriminant vanishes whenever the leading coefficient at
that value is nonzero. -/
theorem meridian_polynomial_lead_or_discr_eval_eq_zero_of_stationary
    (H : Polynomial (Polynomial ℝ)) {x : ℝ → ℝ} {h : ℝ}
    (hx : HasDerivAt x 0 h)
    (hRelation : (fun t => H.eval₂ (evalRingHom (x t)) t) =ᶠ[𝓝 h] 0)
    (hDegree : 0 < H.degree) :
    H.leadingCoeff.eval (x h) = 0 ∨ H.discr.eval (x h) = 0 := by
  have hn : 0 < H.natDegree := natDegree_pos_iff_degree_pos.mpr hDegree
  have hz := meridian_polynomial_resultant_eval_eq_zero_of_stationary H hx hRelation
    le_rfl (natDegree_derivative_le H) (Or.inl hn.ne')
  rw [resultant_deriv hDegree] at hz
  simp only [eval_mul, eval_pow, eval_neg, eval_one] at hz
  have hsign : (-1 : ℝ) ^ (H.natDegree * (H.natDegree - 1) / 2) ≠ 0 :=
    pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)
  rcases mul_eq_zero.mp hz with h | h
  · exact Or.inl ((mul_eq_zero.mp h).resolve_left hsign)
  · exact Or.inr h

end InverseScattering
