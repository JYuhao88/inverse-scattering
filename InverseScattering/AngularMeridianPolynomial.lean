module

public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

/-! # A coefficient criterion for angular polynomial meridians -/

public section

open Finset
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- A finite even polynomial on the continued meridian. -/
@[expose] def angularMeridianPolynomial (s : Finset ℕ) (c : ℕ → ℝ) (t : ℝ) : ℝ :=
  ∑ j ∈ s, c j * t ^ (2 * j)

/-- The coefficient formula for the first derivative. -/
@[expose] def angularMeridianPolynomialFirst (s : Finset ℕ) (c : ℕ → ℝ) (t : ℝ) : ℝ :=
  ∑ j ∈ s, c j * (((2 * j : ℕ) : ℝ) * t ^ (2 * j - 1))

/-- The coefficient formula for the second derivative. -/
@[expose] def angularMeridianPolynomialSecond (s : Finset ℕ) (c : ℕ → ℝ) (t : ℝ) : ℝ :=
  ∑ j ∈ s, c j * (((2 * j : ℕ) : ℝ) * (((2 * j - 1 : ℕ) : ℝ) * t ^ (2 * j - 1 - 1)))

/-- The first coefficient formula computes the actual real derivative. -/
theorem hasDerivAt_angularMeridianPolynomial (s : Finset ℕ) (c : ℕ → ℝ) (t : ℝ) :
    HasDerivAt (angularMeridianPolynomial s c) (angularMeridianPolynomialFirst s c t) t := by
  unfold angularMeridianPolynomial angularMeridianPolynomialFirst
  exact HasDerivAt.fun_sum (fun j _ => (hasDerivAt_pow (2 * j) t).const_mul (c j))

theorem deriv_angularMeridianPolynomial (s : Finset ℕ) (c : ℕ → ℝ) :
    deriv (angularMeridianPolynomial s c) = angularMeridianPolynomialFirst s c :=
  funext fun t => (hasDerivAt_angularMeridianPolynomial s c t).deriv

/-- The second coefficient formula computes the derivative of the actual first derivative. -/
theorem hasDerivAt_deriv_angularMeridianPolynomial (s : Finset ℕ) (c : ℕ → ℝ) (t : ℝ) :
    HasDerivAt (deriv (angularMeridianPolynomial s c)) (angularMeridianPolynomialSecond s c t) t := by
  rw [deriv_angularMeridianPolynomial]
  unfold angularMeridianPolynomialFirst angularMeridianPolynomialSecond
  exact HasDerivAt.fun_sum (fun j _ =>
    ((hasDerivAt_pow (2 * j - 1) t).const_mul ((2 * j : ℕ) : ℝ)).const_mul (c j))

/-- Nonnegative even coefficients imply `R'(t) ≤ t R''(t)` for every `t ≥ 0`. -/
theorem angularMeridianPolynomial_deriv_le_mul_deriv_deriv
    {s : Finset ℕ} {c : ℕ → ℝ} {t : ℝ}
    (hc : ∀ j ∈ s, 0 ≤ c j) (ht : 0 ≤ t) :
    deriv (angularMeridianPolynomial s c) t ≤
      t * deriv (deriv (angularMeridianPolynomial s c)) t := by
  rw [(hasDerivAt_deriv_angularMeridianPolynomial s c t).deriv,
    (hasDerivAt_angularMeridianPolynomial s c t).deriv]
  unfold angularMeridianPolynomialFirst angularMeridianPolynomialSecond
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j hj
  by_cases hj₀ : j = 0
  · simp [hj₀]
  have hExponent : 1 ≤ 2 * j - 1 := by omega
  have hCast : (1 : ℝ) ≤ ((2 * j - 1 : ℕ) : ℝ) := by exact_mod_cast hExponent
  have hPower : t ^ (2 * j - 1 - 1) * t = t ^ (2 * j - 1) := by
    rw [← pow_succ, Nat.sub_add_cancel hExponent]
  calc
    c j * (((2 * j : ℕ) : ℝ) * t ^ (2 * j - 1))
        = c j * (((2 * j : ℕ) : ℝ) * (1 * t ^ (2 * j - 1))) := by rw [one_mul]
    _ ≤ c j * (((2 * j : ℕ) : ℝ) * (((2 * j - 1 : ℕ) : ℝ) * t ^ (2 * j - 1))) :=
      mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hCast (pow_nonneg ht _))
          (Nat.cast_nonneg _))
        (hc j hj)
    _ = t * (c j * (((2 * j : ℕ) : ℝ) * (((2 * j - 1 : ℕ) : ℝ) * t ^ (2 * j - 1 - 1)))) := by
      rw [← hPower]
      ring

/-- A positive coefficient of any nonconstant term forces a positive first derivative
at positive arguments, provided all coefficients are nonnegative. -/
theorem angularMeridianPolynomial_deriv_pos_of_coefficient
    {s : Finset ℕ} {c : ℕ → ℝ} {t : ℝ} {j : ℕ}
    (hc : ∀ i ∈ s, 0 ≤ c i) (ht : 0 < t) (hj : j ∈ s) (hj₀ : 0 < j) (hjc : 0 < c j) :
    0 < deriv (angularMeridianPolynomial s c) t := by
  rw [(hasDerivAt_angularMeridianPolynomial s c t).deriv]
  unfold angularMeridianPolynomialFirst
  refine Finset.sum_pos' (fun i hi => mul_nonneg (hc i hi)
    (mul_nonneg (Nat.cast_nonneg _) (pow_nonneg ht.le _))) ?_
  refine ⟨j, hj, mul_pos hjc (mul_pos ?_ (pow_pos ht _))⟩
  exact_mod_cast Nat.mul_pos (by decide : 0 < 2) hj₀

/-- The strict characteristic curvature inequality, in terms of the actual
first and second derivatives of the real polynomial. -/
theorem angularMeridianPolynomial_characteristicCurvature_pos
    {s : Finset ℕ} {c : ℕ → ℝ} {t : ℝ}
    (hc : ∀ j ∈ s, 0 ≤ c j) (ht : 0 < t)
    (hFirst : 0 < deriv (angularMeridianPolynomial s c) t) :
    0 < Real.sqrt (1 + t ^ 2) * deriv (deriv (angularMeridianPolynomial s c)) t -
      (1 - t / Real.sqrt (1 + t ^ 2)) * deriv (angularMeridianPolynomial s c) t := by
  have hBound := angularMeridianPolynomial_deriv_le_mul_deriv_deriv hc ht.le
  have hSecond : 0 < deriv (deriv (angularMeridianPolynomial s c)) t :=
    pos_of_mul_pos_right (hFirst.trans_le hBound) ht.le
  have hRoot : t < Real.sqrt (1 + t ^ 2) := calc
    t = Real.sqrt (t ^ 2) := (Real.sqrt_sq ht.le).symm
    _ < Real.sqrt (1 + t ^ 2) := Real.sqrt_lt_sqrt (sq_nonneg t) (by linarith)
  have hRealRoot : 0 < Real.sqrt (1 + t ^ 2) := ht.trans hRoot
  have hLeft := mul_lt_mul_of_pos_right hRoot hSecond
  have hRight := mul_lt_mul_of_pos_right
    (sub_lt_self (1 : ℝ) (div_pos ht hRealRoot)) hFirst
  rw [one_mul] at hRight
  exact sub_pos.mpr (hRight.trans_le (hBound.trans hLeft.le))

/-- The function whose sign determines the derivative of the first characteristic coordinate. -/
@[expose] noncomputable def angularMeridianPolynomialFoldFunction (s : Finset ℕ) (c : ℕ → ℝ) (t : ℝ) : ℝ :=
  Real.sqrt (1 + t ^ 2) * deriv (angularMeridianPolynomial s c) t -
    angularMeridianPolynomial s c t

/-- The strict curvature expression is the actual derivative of the fold function. -/
theorem hasDerivAt_angularMeridianPolynomialFoldFunction (s : Finset ℕ) (c : ℕ → ℝ) (t : ℝ) :
    HasDerivAt (angularMeridianPolynomialFoldFunction s c)
      (Real.sqrt (1 + t ^ 2) * deriv (deriv (angularMeridianPolynomial s c)) t -
        (1 - t / Real.sqrt (1 + t ^ 2)) * deriv (angularMeridianPolynomial s c) t) t := by
  have hq : HasDerivAt (fun x : ℝ => 1 + x ^ 2) (2 * t) t := by
    simpa using (hasDerivAt_pow 2 t).const_add 1
  have hpos : 0 < 1 + t ^ 2 := by positivity
  have hroot : HasDerivAt (fun x : ℝ => Real.sqrt (1 + x ^ 2))
      (t / Real.sqrt (1 + t ^ 2)) t := by
    apply ((Real.hasDerivAt_sqrt hpos.ne').comp t hq).congr_deriv
    field_simp [(Real.sqrt_pos.2 hpos).ne']
  have hFirst := hasDerivAt_angularMeridianPolynomial s c t
  have hSecond := hasDerivAt_deriv_angularMeridianPolynomial s c t
  apply ((hroot.mul hSecond).sub hFirst).congr_deriv
  rw [← hFirst.deriv, ← hSecond.deriv]
  ring

/-- One positive nonconstant coefficient makes the fold function strictly
increasing on the nonnegative half-line. -/
theorem strictMonoOn_angularMeridianPolynomialFoldFunction
    {s : Finset ℕ} {c : ℕ → ℝ} {j : ℕ}
    (hc : ∀ i ∈ s, 0 ≤ c i) (hj : j ∈ s) (hj₀ : 0 < j) (hjc : 0 < c j) :
    StrictMonoOn (angularMeridianPolynomialFoldFunction s c) (Set.Ici 0) := by
  refine strictMonoOn_of_deriv_pos (convex_Ici _)
    (fun t _ => (hasDerivAt_angularMeridianPolynomialFoldFunction s c t).continuousAt.continuousWithinAt)
    ?_
  intro t h
  have ht : 0 < t := by simpa only [interior_Ici, Set.mem_Ioi] using h
  rw [(hasDerivAt_angularMeridianPolynomialFoldFunction s c t).deriv]
  exact angularMeridianPolynomial_characteristicCurvature_pos hc ht
    (angularMeridianPolynomial_deriv_pos_of_coefficient hc ht hj hj₀ hjc)

end InverseScattering
