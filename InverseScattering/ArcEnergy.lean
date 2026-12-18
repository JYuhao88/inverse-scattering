module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! Finite consequences of the combined energy identity and of
the angular averages. PDE estimates and convergence are not formalized. -/

public section
set_option autoImplicit false

namespace InverseScattering.ArcEnergy

/-- Weights are squared coefficient moduli times positive output masses.
The coercivity bound is supplied by the weak compactness argument. -/
theorem coefficient_control {ι : Type*} [Fintype ι]
    (s mass a : ι → ℝ) (c lam x : ℝ)
    (hs : ∀ j, 0 < s j) (hm : ∀ j, 0 < mass j) (hc : 0 < c)
    (control : c * (∑ j, s j * (mass j * (a j)^2)) ≤ lam * x)
    (zero : x = 0) : ∀ j, a j = 0 := by
  intro j
  have h : ∀ i, 0 ≤ s i * (mass i * (a i)^2) := fun i =>
    mul_nonneg (hs i).le (mul_nonneg (hm i).le (sq_nonneg _))
  have hj : s j * (mass j * (a j)^2) ≤ ∑ i, s i * (mass i * (a i)^2) :=
    Finset.single_le_sum (fun i _ => h i) (Finset.mem_univ j)
  by_contra bad
  have pos := mul_pos hc (lt_of_lt_of_le
    (mul_pos (hs j) (mul_pos (hm j) (sq_pos_of_ne_zero bad))) hj)
  rw [zero, mul_zero] at control
  exact (not_lt_of_ge control) pos

/-- Squaring the spectral multipliers costs at most the largest root. -/
theorem weighted_output {ι : Type*} [Fintype ι]
    (s w : ι → ℝ) (upper energy : ℝ)
    (hs : ∀ i, 0 ≤ s i) (hw : ∀ i, 0 ≤ w i)
    (hu : ∀ i, s i ≤ upper) (hp : 0 ≤ upper)
    (control : ∑ i, s i * w i ≤ energy) :
    ∑ i, (s i)^2 * w i ≤ upper * energy := by
  calc
    _ ≤ ∑ i, upper * (s i * w i) := by
      apply Finset.sum_le_sum
      intro i _
      rw [sq, mul_assoc]
      exact mul_le_mul_of_nonneg_right (hu i) (mul_nonneg (hs i) (hw i))
    _ = upper * ∑ i, s i * w i := (Finset.mul_sum _ _ _).symm
    _ ≤ _ := mul_le_mul_of_nonneg_left control hp

/-- Directional second derivative of a real multiple of a complex field.
The skew pairing cancels the zeroth and second derivatives of the ratio. -/
theorem angular_pair (a b ax bx axx bxx r rx rxx : ℝ) :
    a * (rxx*b + 2*rx*bx + r*bxx) - b * (rxx*a + 2*rx*ax + r*axx)
      + (axx*(r*b) - bxx*(r*a)) = 2*rx*(a*bx - b*ax) := by
  ring

/-- Two independent directions and their sum give a mixed test. -/
theorem mixed_test (r t p q : ℝ) (hp : p ≠ 0)
    (a : r*p = 0) (b : t*q = 0) (d : (r+t)*(p+q) = 0) :
    r = 0 ∧ t = 0 := by
  have hr := (mul_eq_zero.mp a).resolve_right hp
  subst r
  rw [zero_add, mul_add, b, add_zero] at d
  exact ⟨rfl, (mul_eq_zero.mp d).resolve_right hp⟩

end InverseScattering.ArcEnergy
