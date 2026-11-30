module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Trigonometric
public import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # Radial energy of the outgoing spherical Hankel mode

In the inverse-radius coordinate, the outgoing envelope is a polynomial. Its product
with the conjugate envelope solves a third-order equation whose coefficient recurrence
has nonnegative real terms. This gives the radial modulus bound without assuming the
classical sum-of-squares formula.
-/

public section

namespace InverseScattering

open Polynomial

set_option autoImplicit false

/-- The operator corresponding to (d/dx) on polynomials in (1/x). -/
@[expose] noncomputable def inverseRadialDerivative (p : ℂ[X]) : ℂ[X] :=
  -(X ^ 2 * p.derivative)

private theorem inverseRadialDerivative_add (p q : ℂ[X]) :
    inverseRadialDerivative (p + q) = inverseRadialDerivative p + inverseRadialDerivative q := by
  simp only [inverseRadialDerivative, derivative_add, mul_add]
  ring

private theorem inverseRadialDerivative_sub (p q : ℂ[X]) :
    inverseRadialDerivative (p - q) = inverseRadialDerivative p - inverseRadialDerivative q := by
  simp only [inverseRadialDerivative, derivative_sub, mul_sub]
  ring

private theorem inverseRadialDerivative_mul (p q : ℂ[X]) :
    inverseRadialDerivative (p * q) = inverseRadialDerivative p * q + p * inverseRadialDerivative q := by
  simp only [inverseRadialDerivative, derivative_mul]
  ring

private theorem inverseRadialDerivative_C_mul (a : ℂ) (p : ℂ[X]) :
    inverseRadialDerivative (C a * p) = C a * inverseRadialDerivative p := by
  simp only [inverseRadialDerivative, derivative_mul, derivative_C, zero_mul, zero_add]
  ring

private theorem inverseRadialDerivative_one :
    inverseRadialDerivative (1 : ℂ[X]) = 0 := by
  simp [inverseRadialDerivative]

private theorem inverseRadialDerivative_X_sq :
    inverseRadialDerivative (X ^ 2 : ℂ[X]) = -(C 2 * X ^ 3) := by
  simp [inverseRadialDerivative, derivative_pow]
  ring

/-- The squared outgoing amplitude satisfies the symmetric-square equation
after changing variables to the inverse radius. -/
theorem inverseRadialDerivative_product_equation
    (a : ℂ) (p q : ℂ[X])
    (hp : inverseRadialDerivative (inverseRadialDerivative p) +
        C (2 * Complex.I) * inverseRadialDerivative p - C a * X ^ 2 * p = 0)
    (hq : inverseRadialDerivative (inverseRadialDerivative q) -
        C (2 * Complex.I) * inverseRadialDerivative q - C a * X ^ 2 * q = 0) :
    inverseRadialDerivative (inverseRadialDerivative (inverseRadialDerivative (p * q))) +
      C 4 * (1 - C a * X ^ 2) * inverseRadialDerivative (p * q) +
      C 4 * C a * X ^ 3 * (p * q) = 0 := by
  set V : ℂ[X] := C a * X ^ 2 - 1 with hV_def
  set dp : ℂ[X] := inverseRadialDerivative p + C Complex.I * p with hdp_def
  set dq : ℂ[X] := inverseRadialDerivative q - C Complex.I * q with hdq_def
  have hi : C Complex.I ^ 2 = (-1 : ℂ[X]) := by
    rw [← map_pow, Complex.I_sq, map_neg, map_one]
  have hi' : C (2 * Complex.I) = C 2 * C Complex.I := map_mul C _ _
  have hdV : inverseRadialDerivative V = -(C 2 * C a * X ^ 3) := by
    rw [hV_def, inverseRadialDerivative_sub, inverseRadialDerivative_C_mul,
      inverseRadialDerivative_X_sq, inverseRadialDerivative_one, sub_zero]
    ring
  have hdp : inverseRadialDerivative dp = V * p - C Complex.I * dp := by
    rw [hi', show C (2 : ℂ) = (2 : ℂ[X]) from map_ofNat C 2] at hp
    rw [hdp_def, hV_def, inverseRadialDerivative_add, inverseRadialDerivative_C_mul]
    linear_combination hp + p * hi
  have hdq : inverseRadialDerivative dq = V * q + C Complex.I * dq := by
    rw [hi', show C (2 : ℂ) = (2 : ℂ[X]) from map_ofNat C 2] at hq
    rw [hdq_def, hV_def, inverseRadialDerivative_sub, inverseRadialDerivative_C_mul]
    linear_combination hq + q * hi
  have hfirst : inverseRadialDerivative (p * q) = dp * q + p * dq := by
    rw [inverseRadialDerivative_mul, hdp_def, hdq_def]
    ring
  have hsecond : inverseRadialDerivative (inverseRadialDerivative (p * q)) =
      C 2 * (V * (p * q) + dp * dq) := by
    conv_lhs => arg 1; rw [hfirst]
    rw [inverseRadialDerivative_add, inverseRadialDerivative_mul, inverseRadialDerivative_mul,
      hdp, hdq]
    have h₂ : C (2 : ℂ) = (2 : ℂ[X]) := map_ofNat C 2
    rw [h₂, hdp_def, hdq_def]
    ring
  have hthird : inverseRadialDerivative (inverseRadialDerivative (inverseRadialDerivative (p * q))) =
      C 2 * inverseRadialDerivative V * (p * q) + C 4 * V * inverseRadialDerivative (p * q) := by
    rw [hsecond, inverseRadialDerivative_C_mul, inverseRadialDerivative_add,
      inverseRadialDerivative_mul V (p * q), inverseRadialDerivative_mul dp dq, hdp, hdq, hfirst]
    have h₂ : C (2 : ℂ) = (2 : ℂ[X]) := map_ofNat C 2
    have h₄ : C (4 : ℂ) = (4 : ℂ[X]) := map_ofNat C 4
    rw [h₂, h₄]
    ring
  have h₂ : C (2 : ℂ) = (2 : ℂ[X]) := map_ofNat C 2
  have h₄ : C (4 : ℂ) = (4 : ℂ[X]) := map_ofNat C 4
  rw [hthird, hdV, hV_def, h₂, h₄]
  ring

private theorem coeff_inverseRadialDerivative_succ (p : ℂ[X]) (n : ℕ) :
    (inverseRadialDerivative p).coeff (n + 1) = -(n : ℂ) * p.coeff n := by
  cases n with
  | zero => simp [inverseRadialDerivative, coeff_X_pow_mul']
  | succ n =>
    rw [inverseRadialDerivative, coeff_neg, coeff_X_pow_mul (p.derivative) 2 n,
      coeff_derivative]
    push_cast
    ring

private theorem coeff_inverseRadialDerivative_zero (p : ℂ[X]) :
    (inverseRadialDerivative p).coeff 0 = 0 := by
  simp [inverseRadialDerivative]

/-- Coefficient form of the symmetric-square equation. -/
theorem sphericalHankelEnergy_coeff_recurrence
    (a : ℂ) (S : ℂ[X])
    (hS : inverseRadialDerivative (inverseRadialDerivative (inverseRadialDerivative S)) +
        C 4 * (1 - C a * X ^ 2) * inverseRadialDerivative S +
        C 4 * C a * X ^ 3 * S = 0) :
    S.coeff 1 = 0 ∧
      ∀ n : ℕ, 4 * (n + 2 : ℂ) * S.coeff (n + 2) =
        (n + 1 : ℂ) * (4 * a - n * (n + 2)) * S.coeff n := by
  simp only [mul_sub, mul_one, sub_mul, mul_assoc] at hS
  constructor
  · have h := congrArg (fun p : ℂ[X] => p.coeff 2) hS
    simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_zero] at h
    rw [coeff_inverseRadialDerivative_succ _ 1, coeff_inverseRadialDerivative_succ _ 0,
      coeff_inverseRadialDerivative_succ S 1, coeff_X_pow_mul _ 2 0,
      coeff_inverseRadialDerivative_zero, coeff_X_pow_mul'] at h
    norm_num at h
    exact h
  · intro n
    have h := congrArg (fun p : ℂ[X] => p.coeff (n + 3)) hS
    simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_zero] at h
    rw [coeff_inverseRadialDerivative_succ _ (n + 2),
      coeff_inverseRadialDerivative_succ _ (n + 1),
      coeff_inverseRadialDerivative_succ S n,
      coeff_inverseRadialDerivative_succ S (n + 2),
      coeff_X_pow_mul _ 2 (n + 1), coeff_inverseRadialDerivative_succ S n,
      coeff_X_pow_mul S 3 n] at h
    push_cast at h
    linear_combination -h

/-- The symmetric-square recurrence with (a=l(l+1)) propagates
nonnegative real coefficients from the constant term. -/
theorem sphericalHankelEnergy_coeff_re_nonneg
    (l : ℕ) (S : ℂ[X]) (h0 : 0 ≤ (S.coeff 0).re) (h1 : S.coeff 1 = 0)
    (hrec : ∀ n : ℕ, 4 * (n + 2 : ℂ) * S.coeff (n + 2) =
        (n + 1 : ℂ) * (4 * ((l : ℂ) * (l + 1)) - n * (n + 2)) * S.coeff n)
    (n : ℕ) : 0 ≤ (S.coeff n).re := by
  have hne (n : ℕ) : 4 * (n + 2 : ℂ) ≠ 0 := by
    exact mul_ne_zero (by norm_num) (by exact_mod_cast (show n + 2 ≠ 0 by omega))
  have hOdd (j : ℕ) : S.coeff (2 * j + 1) = 0 := by
    induction j with
    | zero => simpa using h1
    | succ j ih =>
      rw [show 2 * (j + 1) + 1 = (2 * j + 1) + 2 by omega]
      have h := hrec (2 * j + 1)
      rw [ih, mul_zero] at h
      exact (mul_eq_zero.mp h).resolve_left (hne _)
  have hEven (j : ℕ) : 0 ≤ (S.coeff (2 * j)).re ∧
      (l < j → S.coeff (2 * j) = 0) := by
    induction j with
    | zero =>
      exact ⟨by simpa using h0, fun hj => by omega⟩
    | succ j ih =>
      rw [show 2 * (j + 1) = 2 * j + 2 by omega]
      have h := hrec (2 * j)
      by_cases hj : j < l
      · refine ⟨?_, fun hj' => by omega⟩
        have hre : 4 * ((2 * j : ℝ) + 2) * (S.coeff (2 * j + 2)).re =
            ((2 * j : ℝ) + 1) * (4 * ((l : ℝ) * (l + 1)) -
              (2 * j : ℝ) * ((2 * j : ℝ) + 2)) * (S.coeff (2 * j)).re := by
          simpa [Complex.mul_re, Complex.mul_im, Complex.sub_re, Complex.sub_im,
            Complex.add_re, Complex.add_im] using congrArg Complex.re h
        have hjr : (j : ℝ) ≤ l := by exact_mod_cast hj.le
        have hfactor : 0 ≤ 4 * ((l : ℝ) * (l + 1)) -
            (2 * j : ℝ) * ((2 * j : ℝ) + 2) := by
          nlinarith [mul_nonneg (sub_nonneg.mpr hjr) (show 0 ≤ (j : ℝ) + l + 1 by positivity)]
        have hnonneg : 0 ≤ ((2 * j : ℝ) + 1) * (4 * ((l : ℝ) * (l + 1)) -
              (2 * j : ℝ) * ((2 * j : ℝ) + 2)) * (S.coeff (2 * j)).re :=
          mul_nonneg (mul_nonneg (by positivity) hfactor) ih.1
        rw [← hre] at hnonneg
        exact nonneg_of_mul_nonneg_right hnonneg (by positivity)
      · have hz : S.coeff (2 * j + 2) = 0 := by
          have hright : (↑(2 * j) + 1 : ℂ) *
              (4 * ((l : ℂ) * (l + 1)) - ↑(2 * j) * (↑(2 * j) + 2)) *
                S.coeff (2 * j) = 0 := by
            by_cases heq : j = l
            · subst j
              push_cast
              ring
            · rw [ih.2 (by omega), mul_zero]
          rw [hright] at h
          exact (mul_eq_zero.mp h).resolve_left (hne _)
        exact ⟨by simp [hz], fun _ => hz⟩
  obtain ⟨j, hj | hj⟩ : ∃ j, n = 2 * j ∨ n = 2 * j + 1 := ⟨n / 2, by omega⟩
  · simpa only [hj] using (hEven j).1
  · simp [hj, hOdd]

private theorem inverseRadialDerivative_map (p : ℂ[X]) (f : ℂ →+* ℂ) :
    inverseRadialDerivative (p.map f) = (inverseRadialDerivative p).map f := by
  simp [inverseRadialDerivative, derivative_map, Polynomial.map_neg, Polynomial.map_mul,
    Polynomial.map_pow, map_X]

/-- The modulus of an outgoing spherical envelope increases with the nonnegative
inverse radius, as a consequence of its differential equation. -/
theorem norm_outgoingEnvelopeEval_monotoneOn_of_ode
    (l : ℕ) (p : ℂ[X])
    (hp : inverseRadialDerivative (inverseRadialDerivative p) +
        C (2 * Complex.I) * inverseRadialDerivative p -
        C ((l : ℂ) * (l + 1)) * X ^ 2 * p = 0) :
    MonotoneOn (fun t : ℝ => ‖p.eval (t : ℂ)‖) (Set.Ici 0) := by
  let q := p.map (starRingEnd ℂ)
  have hq : inverseRadialDerivative (inverseRadialDerivative q) -
      C (2 * Complex.I) * inverseRadialDerivative q -
      C ((l : ℂ) * (l + 1)) * X ^ 2 * q = 0 := by
    have H := congrArg (Polynomial.map (starRingEnd ℂ)) hp
    simp only [q, Polynomial.map_sub, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow,
      map_C, map_X, Polynomial.map_zero, Polynomial.map_one, Polynomial.map_natCast,
      Polynomial.map_ofNat, ← inverseRadialDerivative_map,
      map_mul, map_add, map_one, map_ofNat, map_natCast, Complex.conj_I, mul_neg,
      map_neg, neg_mul, ← sub_eq_add_neg] at H ⊢
    exact H
  let S := p * q
  obtain ⟨h1, hrec⟩ := sphericalHankelEnergy_coeff_recurrence
    ((l : ℂ) * (l + 1)) S (inverseRadialDerivative_product_equation _ p q hp hq)
  have heval (t : ℝ) : (S.eval (t : ℂ)).re = ‖p.eval (t : ℂ)‖ ^ 2 := by
    have hconj : (starRingEnd ℂ) (t : ℂ) = (t : ℂ) := Complex.conj_ofReal t
    have hEvalQ : q.eval (t : ℂ) = (starRingEnd ℂ) (p.eval (t : ℂ)) := by
      rw [show q = _ from rfl, eval_map, ← hconj, eval₂_hom, hconj]
    rw [show S = _ from rfl, eval_mul, hEvalQ, Complex.mul_conj, Complex.ofReal_re,
      Complex.normSq_eq_norm_sq]
  have h0 : 0 ≤ (S.coeff 0).re := by
    rw [coeff_zero_eq_eval_zero, ← Complex.ofReal_zero, heval]
    positivity
  have hpos := sphericalHankelEnergy_coeff_re_nonneg l S h0 h1 hrec
  have hsum (t : ℝ) : (S.eval (t : ℂ)).re =
      ∑ n ∈ Finset.range (S.natDegree + 1), (S.coeff n).re * t ^ n := by
    rw [eval_eq_sum_range, Complex.re_sum]
    simp [Complex.mul_re, ← Complex.ofReal_pow]
  intro x hx y _ hxy
  have hsq : ‖p.eval (x : ℂ)‖ ^ 2 ≤ ‖p.eval (y : ℂ)‖ ^ 2 := by
    rw [← heval, ← heval, hsum, hsum]
    exact Finset.sum_le_sum fun n _ =>
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hx hxy _) (hpos n)
  exact le_of_pow_le_pow_left₀ two_ne_zero (norm_nonneg _) hsq

/-- Coefficients of the outgoing spherical envelope, normalized to constant
coefficient one. The recurrence terminates at degree `l`. -/
@[expose] noncomputable def outgoingSphericalEnvelopeCoeff (l : ℕ) : ℕ → ℂ
  | 0 => 1
  | n + 1 =>
    (((n : ℂ) * (n + 1) - (l : ℂ) * (l + 1)) /
      (2 * Complex.I * (n + 1))) * outgoingSphericalEnvelopeCoeff l n

private theorem outgoingSphericalEnvelopeCoeff_zero_of_lt (l n : ℕ) (h : l < n) :
    outgoingSphericalEnvelopeCoeff l n = 0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [outgoingSphericalEnvelopeCoeff]
    by_cases hnl : n = l
    · subst n
      simp
    · rw [ih (by omega), mul_zero]

/-- The outgoing envelope as a polynomial in the inverse radius. Multiplying
its evaluation by `exp(ix) (-i)^(l+1) / x` gives the spherical Hankel convention. -/
@[expose] noncomputable def outgoingSphericalEnvelope (l : ℕ) : ℂ[X] :=
  ∑ n ∈ Finset.range (l + 1), monomial n (outgoingSphericalEnvelopeCoeff l n)

theorem outgoingSphericalEnvelope_coeff (l n : ℕ) :
    (outgoingSphericalEnvelope l).coeff n = outgoingSphericalEnvelopeCoeff l n := by
  classical
  rw [outgoingSphericalEnvelope, finsetSum_coeff]
  simp only [coeff_monomial]
  by_cases hn : n < l + 1
  · rw [Finset.sum_eq_single_of_mem n (Finset.mem_range.mpr hn)]
    · simp
    · intro i hi hne
      simp [hne]
  · rw [outgoingSphericalEnvelopeCoeff_zero_of_lt l n (by omega)]
    refine Finset.sum_eq_zero fun i hi => ?_
    have hne : i ≠ n := by
      intro heq
      subst i
      exact hn (Finset.mem_range.mp hi)
    simp [hne]

theorem outgoingSphericalEnvelope_ode (l : ℕ) :
    inverseRadialDerivative (inverseRadialDerivative (outgoingSphericalEnvelope l)) +
        C (2 * Complex.I) * inverseRadialDerivative (outgoingSphericalEnvelope l) -
        C ((l : ℂ) * (l + 1)) * X ^ 2 * outgoingSphericalEnvelope l = 0 := by
  ext n
  simp only [coeff_sub, coeff_add, coeff_C_mul, mul_assoc, coeff_zero]
  rcases n with _ | _ | n
  · simp [coeff_inverseRadialDerivative_zero]
  · simp [coeff_inverseRadialDerivative_succ, coeff_X_pow_mul']
  · rw [coeff_inverseRadialDerivative_succ _ (n + 1),
      coeff_inverseRadialDerivative_succ _ n,
      coeff_inverseRadialDerivative_succ _ (n + 1),
      coeff_X_pow_mul _ 2 n, outgoingSphericalEnvelope_coeff, outgoingSphericalEnvelope_coeff]
    simp only [outgoingSphericalEnvelopeCoeff]
    have hN : (n + 1 : ℂ) ≠ 0 :=
      by exact_mod_cast (show n + 1 ≠ 0 by omega)
    push_cast
    field_simp [Complex.I_ne_zero, hN]
    ring

/-- The normalized finite outgoing mode has nonincreasing modulus as a
function of the positive radius. -/
theorem outgoingSphericalEnvelope_norm_antitoneOn (l : ℕ) :
    AntitoneOn (fun x : ℝ => ‖(outgoingSphericalEnvelope l).eval ((x⁻¹ : ℝ) : ℂ)‖)
      (Set.Ioi 0) := by
  intro x hx y hy hxy
  exact norm_outgoingEnvelopeEval_monotoneOn_of_ode l _ (outgoingSphericalEnvelope_ode l)
    (inv_nonneg.mpr hy.le) (inv_nonneg.mpr hx.le) (inv_anti₀ hx hxy)

/-- The spherical Hankel function of the first kind, in the finite outgoing
representation (DLMF 10.49.6 with 10.49.1). -/
@[expose] noncomputable def outgoingSphericalHankel (l : ℕ) (x : ℝ) : ℂ :=
  (-Complex.I) ^ (l + 1) * Complex.exp ((x : ℂ) * Complex.I) *
    (outgoingSphericalEnvelope l).eval ((x⁻¹ : ℝ) : ℂ) / (x : ℂ)

theorem norm_outgoingSphericalHankel (l : ℕ) {x : ℝ} (hx : 0 < x) :
    ‖outgoingSphericalHankel l x‖ =
      ‖(outgoingSphericalEnvelope l).eval ((x⁻¹ : ℝ) : ℂ)‖ / x := by
  simp [outgoingSphericalHankel, Complex.norm_exp_ofReal_mul_I, Real.norm_eq_abs, abs_of_pos hx]

/-- The physical outgoing radial mode (r|h_l^{(1)}(kr)|) is nonincreasing
in (r>0), with no positivity hypothesis on its squared norm polynomial. -/
theorem mul_norm_outgoingSphericalHankel_antitoneOn (l : ℕ) {k : ℝ} (hk : 0 < k) :
    AntitoneOn (fun r : ℝ => r * ‖outgoingSphericalHankel l (k * r)‖) (Set.Ioi 0) := by
  intro r hr s hs hrs
  have hkr : 0 < k * r := mul_pos hk hr
  have hks : 0 < k * s := mul_pos hk hs
  have hscale (a b : ℝ) (ha : 0 < a) : a * (b / (k * a)) = b / k := by
    field_simp
  change s * ‖outgoingSphericalHankel l (k * s)‖ ≤ r * ‖outgoingSphericalHankel l (k * r)‖
  rw [norm_outgoingSphericalHankel l hkr, norm_outgoingSphericalHankel l hks,
    hscale r _ hr, hscale s _ hs]
  exact div_le_div_of_nonneg_right
    (outgoingSphericalEnvelope_norm_antitoneOn l hkr hks (mul_le_mul_of_nonneg_left hrs hk.le)) hk.le

theorem one_le_norm_outgoingSphericalEnvelope_eval (l : ℕ) {t : ℝ} (ht : 0 ≤ t) :
    1 ≤ ‖(outgoingSphericalEnvelope l).eval (t : ℂ)‖ := by
  have h0 : (outgoingSphericalEnvelope l).eval 0 = 1 := by
    rw [← coeff_zero_eq_eval_zero, outgoingSphericalEnvelope_coeff]
    rfl
  have H := norm_outgoingEnvelopeEval_monotoneOn_of_ode l _ (outgoingSphericalEnvelope_ode l)
    (Set.mem_Ici.mpr (le_refl 0)) (Set.mem_Ici.mpr ht) ht
  simpa [h0] using H

theorem outgoingSphericalHankel_ne_zero (l : ℕ) {x : ℝ} (hx : 0 < x) :
    outgoingSphericalHankel l x ≠ 0 := by
  apply norm_pos_iff.mp
  rw [norm_outgoingSphericalHankel l hx]
  exact div_pos (zero_lt_one.trans_le
    (one_le_norm_outgoingSphericalEnvelope_eval l (inv_nonneg.mpr hx.le))) hx

/-- The normalized transfer from radius `b` to radius `t ≥ b` has modulus at most one. -/
theorem norm_normalized_outgoingSphericalHankel_le_one
    (l : ℕ) {b t : ℝ} (hb : 0 < b) (hbt : b ≤ t) :
    ‖((t / b : ℝ) : ℂ) * (outgoingSphericalHankel l t / outgoingSphericalHankel l b)‖ ≤ 1 := by
  have ht := hb.trans_le hbt
  have H := mul_norm_outgoingSphericalHankel_antitoneOn l (k := 1) zero_lt_one
    (Set.mem_Ioi.mpr hb) (Set.mem_Ioi.mpr ht) hbt
  simp only [one_mul] at H
  rw [Complex.norm_mul, Complex.norm_div, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (div_nonneg ht.le hb.le), ← mul_div_assoc,
    div_le_one (norm_pos_iff.mpr (outgoingSphericalHankel_ne_zero l hb)), div_mul_eq_mul_div,
    div_le_iff₀ hb]
  simpa only [mul_comm _ b] using H

end InverseScattering
