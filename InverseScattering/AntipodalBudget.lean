module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two antipodal atoms and an optical bound

The addition formula and the projection errors are inputs. We sum
the full spherical bands, allowing the real phase to vary with the
band limit. The optical estimate uses the norm of the real evaluation
functional on the antisymmetric subspace.
-/

public section
open Finset
set_option autoImplicit false
namespace InverseScattering.AntipodalBudget

/-- n is the number of degrees 0,...,n-1. The phase parameter is
the real part of the squared unit phase. -/
theorem bandSum (n : ℕ) (c : ℝ) :
    (∑ l ∈ range n, (2 * (l : ℝ) + 1) * (1 + (-1 : ℝ)^l * c)) =
      (n : ℝ)^2 - (-1 : ℝ)^n * n * c := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, ih, pow_succ]
    push_cast
    ring

theorem bandBounds (n : ℕ) (c : ℝ) (hc : |c| ≤ 1) :
    let s := ∑ l ∈ range n, (2 * (l : ℝ) + 1) * (1 + (-1 : ℝ)^l * c)
    (n : ℝ) * (n - 1 : ℝ) ≤ s ∧ s ≤ (n : ℝ) * (n + 1 : ℝ) := by
  dsimp only
  rw [bandSum]
  have h : |(-1 : ℝ)^n * n * c| ≤ (n : ℝ) := by
    rw [abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
      abs_of_nonneg (Nat.cast_nonneg n)]
    exact mul_le_of_le_one_right (Nat.cast_nonneg n) hc
  obtain ⟨h₁,h₂⟩ := abs_le.mp h
  constructor <;> linarith

/-- If the measured density cancels all low bands to error E,
the mass in the bands cannot exceed the available norm plus E. -/
theorem projectionCost (n : ℕ) (c s a E : ℝ) (hc : |c| ≤ 1)
    (hs : s = ∑ l ∈ range n, (2 * (l : ℝ) + 1) * (1 + (-1 : ℝ)^l * c))
    (ht : 2 * Real.pi * s ≤ (a + E)^2) :
    2 * Real.pi * (n : ℝ) * (n - 1 : ℝ) ≤ (a + E)^2 := by
  rw [mul_assoc]
  apply le_trans _ ht
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg (by norm_num) Real.pi_pos.le)
  rw [hs]
  exact (bandBounds n c hc).1

/-- An optical quadratic inequality with an evaluation error d². -/
theorem opticalBound (a b d : ℝ) (hb : 0 ≤ b) (hd : 0 ≤ d)
    (h : a^2 ≤ b * a + d^2) : a ≤ b + d := by
  by_contra! hf
  have h₁ : 0 < a * (a - b - d) := mul_pos (by linarith) (by linarith)
  have h₂ : 0 ≤ d * (a - d) := mul_nonneg hd (by linarith)
  nlinarith only [h, h₁, h₂]

end InverseScattering.AntipodalBudget
