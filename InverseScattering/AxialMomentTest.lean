module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Finite estimates for testing a wall with zero axial moments

The two real coordinates are the real and imaginary parts of a complex
test measure. Analytic kernel bounds and the construction of the measures
are external to this finite calculation.
-/

public section
set_option autoImplicit false

namespace InverseScattering.AxialMomentTest
variable {ι κ : Type*}

/-- Cancellation of both signs of the axial phase gives the same test
on a difference quotient as on the original incident wave up to scale. -/
theorem probe (s : Finset ι) (x y a b c d r t : ι → ℝ) (h : ℝ)
    (plus : ∑ i ∈ s, (x i * c i + y i * d i) = 0)
    (minus : ∑ i ∈ s, (x i * c i - y i * d i) = 0)
    (response : ∑ i ∈ s, (x i * r i + y i * t i) = 1)
    (hx : ∀ i ∈ s, a i = c i + h * r i)
    (hy : ∀ i ∈ s, b i = d i + h * t i) (u v : ℝ) :
    (∑ i ∈ s, (x i * (a i - (u+v)*c i) + y i * (b i - (u-v)*d i))) = h := by
  calc
    _ = ∑ i ∈ s, (h * (x i * r i + y i * t i) +
        (1-u) * (x i * c i + y i * d i) - v * (x i * c i - y i * d i)) := by
      refine Finset.sum_congr rfl ?_
      intro i hi
      rw [hx i hi, hy i hi]
      ring
    _ = _ := by
      rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
          ← Finset.mul_sum, ← Finset.mul_sum, response, plus, minus]
      ring

/-- The row estimate from a weighted sum of squares. -/
theorem row (s : Finset ι) (w x : ι → ℝ) (R : ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hR : ∑ i ∈ s, w i ≤ R) (h : 0 < R) :
    (∑ i ∈ s, w i * x i)^2 ≤ R * ∑ i ∈ s, w i * x i ^ 2 := by
  let a := ∑ i ∈ s, w i * x i
  have hp : 0 ≤ ∑ i ∈ s, (R^2 * (w i * x i^2) - (2*R*a) * (w i * x i) +
      a^2 * w i) := by
    apply Finset.sum_nonneg
    intro i hi
    nlinarith only [mul_nonneg (hw i hi) (sq_nonneg (R*x i-a))]
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
      ← Finset.mul_sum, ← Finset.mul_sum] at hp
  change a^2 ≤ _
  apply le_of_mul_le_mul_left _ h
  have ha : ∑ i ∈ s, w i * x i = a := rfl
  rw [ha] at hp
  linarith only [hp, mul_le_mul_of_nonneg_left hR (sq_nonneg a)]

/-- A two-sided sum bound, uniform in the finite set of tested windows. -/
theorem windows (s : Finset ι) (t : Finset κ) (w : ι → κ → ℝ) (x : κ → ℝ)
    (R C : ℝ) (hw : ∀ i ∈ s, ∀ j ∈ t, 0 ≤ w i j)
    (hr : ∀ i ∈ s, ∑ j ∈ t, w i j ≤ R)
    (hc : ∀ j ∈ t, ∑ i ∈ s, w i j ≤ C) (h : 0 < R) :
    (∑ i ∈ s, (∑ j ∈ t, w i j * x j)^2) ≤ R * (C * ∑ j ∈ t, x j^2) := by
  calc
    _ ≤ ∑ i ∈ s, R * ∑ j ∈ t, w i j * x j^2 := by
      exact Finset.sum_le_sum fun i hi => row t (w i) x R (hw i hi) (hr i hi) h
    _ ≤ _ := by
      rw [← Finset.mul_sum]
      apply mul_le_mul_of_nonneg_left _ h.le
      rw [Finset.sum_comm, Finset.mul_sum]
      refine Finset.sum_le_sum ?_
      intro j hj
      rw [← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right (hc j hj) (sq_nonneg _)

end InverseScattering.AxialMomentTest
