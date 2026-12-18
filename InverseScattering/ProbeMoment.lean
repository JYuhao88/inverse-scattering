module

public import Mathlib.Basic.Complex.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Local pressure moments of one spherical probe

The spherical expansion and the jet identities are analytic inputs.
These lemmas check the correction and the last rank-one obstruction.
-/

public section

set_option autoImplicit false

namespace InverseScattering.ProbeMoment

theorem correction {l : ℝ} (hl : 1 ≤ l) :
    -(2*l+1) / (2*(2*l-1)) + (2*l+5) / (2*(2*l+3)) =
      -4 / ((2*l-1)*(2*l+3)) := by
  have h₁ : 0 < 2*l-1 := by linarith
  have h₂ : 0 < 2*l+3 := by linarith
  field_simp
  ring

/-- The parameter w denotes the power of 1-t^2. -/
theorem kernel {t w : ℝ} (ht : 0 < t) (hu : t ≤ 1) (hw : w ≤ 1) :
    0 ≤ (t^2 - 1/t^2) * (w-1) := by
  apply mul_nonneg_of_nonpos_of_nonpos _ (by linarith)
  have h : t^2 ≤ 1 := by nlinarith
  have h' : t^2 ≤ 1/t^2 := by
    rw [le_div_iff₀ (by positivity : 0 < t^2)]
    nlinarith [sq_nonneg t]
  linarith

theorem evenFactor {l c p : ℝ} (hl : 0 ≤ l) (hc : 0 < c) (hp : 0 < p) :
    0 < 2 * (c + 2*l*p) := by positivity

/-- A real symmetric traceless simple tensor with a nonzero first factor
has vanishing second factor. -/
theorem lastLayer {ι : Type*} [Fintype ι] (a b : ι → ℝ)
    (symm : ∀ i j, a i * b j = a j * b i)
    (tr : ∑ i, a i * b i = 0) (ha : 0 < ∑ i, (a i)^2) (j : ι) :
    b j = 0 := by
  have h : (∑ i, (a i)^2) * b j = a j * ∑ i, a i * b i := by
    rw [Finset.sum_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [sq, mul_assoc, symm i j]
    ring
  rw [tr, mul_zero] at h
  exact (mul_eq_zero.mp h).resolve_left ha.ne'

end InverseScattering.ProbeMoment
