module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination

/-! # Three phases of the two normalized outgoing expansions

The input at step n represents the degree n+1 coefficients at phases
1, -1 and i, after the degree zero equations have been removed.
The common-variable holomorphic extension is an analytic input.
-/

public section

set_option autoImplicit false

namespace InverseScattering.PhaseSampling

open Complex

/-- The variables x, y, z are the height changes multiplied by the nonzero
leading incidence derivative. They need not agree across the samples. -/
theorem separate {f p m x y z : ℂ}
    (a : x - f + p = 0) (b : -x - f + m = 0)
    (c : y - f - p = 0) (d : -y - f - m = 0)
    (e : z - f + I * p = 0) (g : -z - f - I * m = 0) :
    f = 0 ∧ p = 0 ∧ m = 0 ∧ x = 0 ∧ y = 0 ∧ z = 0 := by
  have hf : f = 0 := by
    linear_combination -(a + b + c + d) / 4
  have he : I * (p - m) = 0 := by
    linear_combination e + g + 2 * hf
  have hpm := (mul_eq_zero.mp he).resolve_left I_ne_zero
  have hp : p = 0 := by
    linear_combination (a + b + 2 * hf + hpm) / 2
  have hm : m = 0 := by
    linear_combination hp - hpm
  exact ⟨hf, hp, hm, by simpa [hf, hp] using a, by simpa [hf, hp] using c,
    by simpa [hf, hp] using e⟩

/-- Vanishing of all residual, outgoing and height coefficients at the samples.
The factor u on the scattered terms makes the hypotheses triangular. -/
theorem all_orders (f p m x y z : ℕ → ℂ)
    (step : ∀ n : ℕ,
      (∀ j < n, f j = 0 ∧ x j = 0 ∧ y j = 0 ∧ z j = 0) →
        x n - f n + p n = 0 ∧ -x n - f n + m n = 0 ∧
        y n - f n - p n = 0 ∧ -y n - f n - m n = 0 ∧
        z n - f n + I * p n = 0 ∧ -z n - f n - I * m n = 0) :
    ∀ n, f n = 0 ∧ p n = 0 ∧ m n = 0 ∧ x n = 0 ∧ y n = 0 ∧ z n = 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    obtain ⟨a, b, c, d, e, g⟩ := step n fun j hj => by
      obtain ⟨hf, _, _, hx, hy, hz⟩ := ih j hj
      exact ⟨hf, hx, hy, hz⟩
    exact separate a b c d e g

end InverseScattering.PhaseSampling
