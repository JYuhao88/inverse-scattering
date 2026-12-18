module

public import Mathlib.Analysis.Normed.Field.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! Finite real identities in the two-wall radial flux estimate. -/

public section
set_option autoImplicit false
namespace InverseScattering.RadialTraceFlux

/-- Derivative of r²(1-c) along a ray, with c the radial cosine. -/
theorem ray (r c : ℝ) :
    2*r*c*(1-c) - r*(1-c^2) = -r*(1-c)^2 := by ring

/-- The diagonal remainder for j ≥ 2 after cancelling 2(Q+1)Q^(j-2)/r. -/
theorem mode (q j : ℝ) :
    q+(q-1)*(j-1)-j*q = -(j-1) := by ring

/-- Weighted adjacent-pair inequality before summing. -/
theorem pair (m t q d x y : ℝ) (hm : 0 < m)
    (h : t^2 ≤ m*(d-q*m)) :
    2*t*x*y ≤ m*x^2 + (d-q*m)*y^2 := by
  apply le_of_mul_le_mul_left _ hm
  linarith only [sq_nonneg (m*x-t*y), mul_le_mul_of_nonneg_right h (sq_nonneg y)]

/-- The final endpoint term has a favourable sign. -/
theorem weighted (a : ℕ → ℝ) (m t q d : ℝ) (hm : 0 < m) (hq : 0 ≤ q)
    (h : t^2 ≤ m*(d-q*m)) (N : ℕ) :
    (∑ j ∈ Finset.range N, q^j*(2*t*a j*a (j+1)-d*a (j+1)^2)) +
      q^N*m*a N^2 ≤ m*a 0^2 := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, pow_succ q N]
    have hh := mul_le_mul_of_nonneg_left
      (pair m t q d (a N) (a (N+1)) hm h) (pow_nonneg hq N)
    linarith only [ih, hh]

/-- Penalty sufficient to compare both radial area elements with the same constant. -/
theorem inner (m q : ℝ) (h : (1+q)*m = 1-q) :
    m^2 = m*((1-q)-q*m) ∧ (1+q)*(1+m) = 2 := by
  constructor
  · linarith only [congrArg (fun z : ℝ => z*m) h]
  · linarith only [h]

theorem outer (m q : ℝ) (h : 2*q*m = q-1) :
    4*q*(m*((q-1)-q*m)) = (q-1)^2 ∧
      2*q*((1+q)*(1-m)-2) = (q-1)^2 := by
  constructor
  · linear_combination -(2*q*m-(q-1))*h
  · linear_combination -(1+q)*h

end InverseScattering.RadialTraceFlux
