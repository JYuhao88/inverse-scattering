module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-! # Concentration, exterior energy and a radial current test

Finite inequalities only. The Helmholtz limits, cutoffs, capacity duality
and trace hypotheses are not formalized here.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- The wall term after taking a radial multiplier. a+ib is the
normal derivative multiplied by the conjugate incident wave. -/
theorem radial_current_wall (a b δ ρ : ℝ) (hρ : 0 < ρ) :
    -ρ * (a^2+b^2) + 2*a - 2*δ*b ≤ (1+δ^2)/ρ := by
  apply (le_div_iff₀ hρ).mpr
  linarith only [sq_nonneg (ρ*a-1), sq_nonneg (ρ*b+δ)]

/-- Norm bound for the anisotropic curl, with
h = λ² u² / (ρ² + λ² u²). -/
theorem radial_current_curl (h t : ℝ) (h0 : 0 ≤ h) (h1 : h ≤ 1) (ht : t ≤ 1) :
    (1+h)^2+t*h*(1-h) ≤ 4 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ht) (mul_nonneg h0 (sub_nonneg.mpr h1))]

/-- Numerator of the contraction with the prescribed phase gradient. -/
theorem radial_current_direction (r t l : ℝ) (ht : -1 ≤ t) (hu : t ≤ 1)
    (hl : 0 ≤ l) (hb : l ≤ 1/4) :
    7/8 * ((1-t^2)*r^2) ≤ (1-t^2)*r^2 - l*t*(1-t)*r^2 := by
  have k : 0 ≤ 1+t-8*l*t := by
    rcases le_total t 0 with h | h
    · nlinarith [mul_nonpos_of_nonneg_of_nonpos hl h]
    · nlinarith [mul_le_mul_of_nonneg_right hb h]
  linarith only [mul_nonneg (mul_nonneg (sub_nonneg.mpr hu) k) (sq_nonneg r)]

/-- Integrating the projected current across an annulus. F is the upper
bound on the sixth-power tail outside the conductor. -/
theorem radial_current_shell (m L F r Y N : ℝ)
    (hL : 0 < L) (hr : 0 < r) (hN : 0 < N)
    (dist : 64*L*F ≤ 3*m*r)
    (current : m/(8*L) - (4/3)*F/r ≤ Y*N) :
    m/(16*L*N) ≤ Y := by
  rw [← div_div]
  apply (div_le_iff₀ hN).mpr
  have he : m/(16*L) ≤ m/(8*L) - (4/3)*F/r := by
    field_simp
    linarith
  exact he.trans current

/-- If x is the cube root of a cube's occupied volume, a uniform
bound on the sum of x forces concentration of any fixed mass. -/
theorem radial_current_concentration {ι : Type*} (s : Finset ι)
    (x : ι → ℝ) (B δ : ℝ) (hδ : 0 ≤ δ) (hx : ∀ j ∈ s, 0 ≤ x j)
    (energy : ∑ j ∈ s, x j ≤ B)
    (mass : δ^2 * B < ∑ j ∈ s, (x j)^3) :
    ∃ j ∈ s, δ < x j := by
  by_contra h
  apply (not_le.mpr mass)
  calc
    ∑ j ∈ s, (x j)^3 ≤ ∑ j ∈ s, δ^2 * x j := by
      refine Finset.sum_le_sum ?_
      intro j hj
      have hle : x j ≤ δ := le_of_not_gt (fun hg => h ⟨j,hj,hg⟩)
      have he : (x j)^2 ≤ δ^2 := by nlinarith [hx j hj]
      rw [pow_succ (x j) 2]
      exact mul_le_mul_of_nonneg_right he (hx j hj)
    _ ≤ δ^2 * B := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left energy (sq_nonneg δ)

/-- If every copied probability measure has energy at most A and each
off-diagonal row sums to at most L, bound the energy of their average. -/
theorem radial_current_copies {ι : Type*} (s : Finset ι)
    (K : ι → ι → ℝ) (A L : ℝ) (hs : 0 < (s.card : ℝ))
    (row : ∀ i ∈ s, ∑ j ∈ s, K i j ≤ A+L) :
    (∑ i ∈ s, ∑ j ∈ s, K i j) / (s.card : ℝ)^2 ≤ (A+L)/(s.card : ℝ) := by
  have ht : (∑ i ∈ s, ∑ j ∈ s, K i j) ≤ (s.card : ℝ)*(A+L) := by
    simpa [Finset.sum_const, nsmul_eq_mul] using Finset.sum_le_sum row
  field_simp
  linarith

end InverseScattering
