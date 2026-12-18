module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two observations and three receivers

These finite identities check the normalization of the phase variance
and the affine recovery of planar coordinates from squared ranges.
They do not formalize the potential theory or compactness arguments.
-/

public section
set_option autoImplicit false

namespace InverseScattering.WallVariance

variable {ι : Type*}

/-- The one-sided variance of a circle-valued family about a point on the circle. -/
theorem onePoint (s : Finset ι) (w x y : ι → ℝ)
    (hw : ∑ i ∈ s, w i = 1) (h : ∀ i ∈ s, x i ^ 2 + y i ^ 2 = 1)
    (a b : ℝ) (hab : a^2 + b^2 = 1) :
    (∑ i ∈ s, w i * ((a - x i)^2 + (b - y i)^2)) =
      2 - (2*a)*(∑ i ∈ s, w i * x i) - (2*b)*(∑ i ∈ s, w i * y i) := by
  calc
    _ = ∑ i ∈ s, (2*w i - (2*a)*(w i*x i) - (2*b)*(w i*y i)) := by
      refine Finset.sum_congr rfl ?_
      intro i hi
      have he : (a - x i)^2 + (b - y i)^2 = 2 - 2*a*x i - 2*b*y i := by
        linarith [h i hi]
      rw [he]
      ring
    _ = _ := by
      simp only [Finset.sum_sub_distrib, ← Finset.mul_sum, hw, mul_one]

/-- With probability weights the double average is twice the variance. -/
theorem twoPoints (s : Finset ι) (w x y : ι → ℝ)
    (hw : ∑ i ∈ s, w i = 1) (h : ∀ i ∈ s, x i ^ 2 + y i ^ 2 = 1) :
    (∑ i ∈ s, w i * (∑ j ∈ s, w j * ((x i - x j)^2 + (y i - y j)^2))) =
      2*(1 - (∑ i ∈ s, w i*x i)^2 - (∑ i ∈ s, w i*y i)^2) := by
  let X := ∑ i ∈ s, w i*x i
  let Y := ∑ i ∈ s, w i*y i
  calc
    _ = ∑ i ∈ s, (2*w i - (2*X)*(w i*x i) - (2*Y)*(w i*y i)) := by
      refine Finset.sum_congr rfl ?_
      intro i hi
      rw [onePoint s w x y hw h (x i) (y i) (h i hi)]
      dsimp only [X,Y]
      ring
    _ = _ := by
      simp only [Finset.sum_sub_distrib, ← Finset.mul_sum, hw, mul_one]
      dsimp only [X,Y]
      ring

/-- A range-difference error gives an exact affine projection residual. -/
theorem rangeResidual (r t b d e p : ℝ)
    (dist : t^2 = r^2 + d^2 - 2*p) (shift : t = r+b+e) :
    2*p - (d^2-b^2-2*r*b) = -e*(t+r+b) := by
  rw [shift] at dist ⊢
  linarith

end InverseScattering.WallVariance
