module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith

/-! # Two independent incident phases modulo the sine layer

The analytic input is independence of the two plane-wave phases
modulo the decaying fields. The final bound uses real norms for the
two columns jointly, with a common lower bound for the complex map.
-/

public section
set_option autoImplicit false

namespace InverseScattering.PhaseQuotient

variable {P H : Type*} [AddCommGroup P] [Module ℝ P] [AddCommGroup H] [Module ℝ H]

/-- A real combination of the two columns in the kernel of the
quotient must have both coefficients zero. -/
theorem phasePair (C J : P →ₗ[ℝ] H) (a b : P) (f g : H)
    (hf : C a = f + J b) (hg : C b = g - J a)
    (sep : ∀ (x y : ℝ) (w : P), x • f + y • g = J w → x = 0 ∧ y = 0)
    (x y : ℝ) (w : P) (h : C (x • a + y • b) = J w) :
    x = 0 ∧ y = 0 := by
  apply sep x y (w - x • b + y • a)
  rw [map_add, map_sub, map_smul, map_smul, ← h, map_add, map_smul, map_smul, hf, hg]
  module

/-- No nonzero imaginary part of a coefficient vector in this plane
can produce a real field. -/
theorem realColumn (C J : P →ₗ[ℝ] H) (a b : P) (f g : H)
    (hf : C a = f + J b) (hg : C b = g - J a)
    (sep : ∀ (x y : ℝ) (w : P), x • f + y • g = J w → x = 0 ∧ y = 0)
    (u v : P) (hv : ∃ x y : ℝ, v = x • a + y • b)
    (hreal : C v + J u = 0) : v = 0 := by
  obtain ⟨x, y, rfl⟩ := hv
  have hh : C (x • a + y • b) = J (-u) := by
    rw [map_neg]
    exact eq_neg_of_add_eq_zero_left hreal
  obtain ⟨rfl, rfl⟩ := phasePair C J a b f g hf hg sep x y (-u) hh
  simp

/-- Eliminate the coefficient norm N from the two error estimates.
The separation δ is the distance of a real phase from the nuisance
space, s bounds the projected remainder, and V is the wave norm. -/
theorem residual (α δ s V N r : ℝ) (ha : 0 < α) (hs : 0 ≤ s)
    (hN : α * N ≤ V + r) (hδ : δ ≤ r + s * N) :
    α * δ - s * V ≤ (α + s) * r := by
  linarith only [mul_le_mul_of_nonneg_left hN hs, mul_le_mul_of_nonneg_left hδ ha.le]

end InverseScattering.PhaseQuotient

