module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Factorial decay for the spheroidal angular tail recurrence -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- A tail estimate stepping by two with an inverse square gain gives factorial decay.
The first \(N+2\) terms only require an upper bound of one, and \(B^2\) bounds the
recurrence numerator. -/
theorem factorial_bound_of_two_step_tail {E : ℕ → ℝ} {A B : ℝ} (N : ℕ)
    (hA : 0 ≤ A) (hB : 1 ≤ B) (hAB : A ≤ B ^ 2)
    (hBound : ∀ d, E d ≤ 1)
    (hStep : ∀ d, N ≤ d + 2 → E (d + 2) ≤ A / ((d : ℝ) + 2) ^ 2 * E d)
    (d : ℕ) :
    E d ≤ ((N + 1).factorial : ℝ) * B ^ d / (d.factorial : ℝ) := by
  have hScaled (m : ℕ) : E m * (m.factorial : ℝ) ≤ ((N + 1).factorial : ℝ) * B ^ m := by
    induction m using Nat.strong_induction_on with
    | h m ih =>
      by_cases hm : m ≤ N + 1
      · have hfac : (m.factorial : ℝ) ≤ ((N + 1).factorial : ℝ) := by
          exact_mod_cast Nat.factorial_le hm
        have hpow : 1 ≤ B ^ m := one_le_pow₀ hB
        calc
          E m * (m.factorial : ℝ) ≤ (m.factorial : ℝ) := by
            simpa using mul_le_mul_of_nonneg_right (hBound m) (by positivity : 0 ≤ (m.factorial : ℝ))
          _ ≤ ((N + 1).factorial : ℝ) := hfac
          _ ≤ ((N + 1).factorial : ℝ) * B ^ m := by
            simpa using mul_le_mul_of_nonneg_left hpow (by positivity :
              0 ≤ ((N + 1).factorial : ℝ))
      · obtain ⟨j, rfl⟩ : ∃ j : ℕ, m = j + 2 := ⟨m - 2, by omega⟩
        have hj : (0 : ℝ) < (j : ℝ) + 2 := by positivity
        have hfactorial : ((j + 2).factorial : ℝ) =
            ((j : ℝ) + 2) * ((j : ℝ) + 1) * (j.factorial : ℝ) := by
          rw [Nat.factorial_succ, Nat.factorial_succ]
          push_cast
          ring
        have hGain : A * (((j : ℝ) + 1) / ((j : ℝ) + 2)) ≤ B ^ 2 := by
          have hQuot : ((j : ℝ) + 1) / ((j : ℝ) + 2) ≤ 1 :=
            (div_le_iff₀ hj).2 (by simp)
          calc
            A * (((j : ℝ) + 1) / ((j : ℝ) + 2)) ≤ A * 1 :=
              mul_le_mul_of_nonneg_left hQuot hA
            _ = A := mul_one A
            _ ≤ B ^ 2 := hAB
        calc
          E (j + 2) * ((j + 2).factorial : ℝ) ≤
              (A / ((j : ℝ) + 2) ^ 2 * E j) * ((j + 2).factorial : ℝ) :=
            mul_le_mul_of_nonneg_right (hStep j (by omega)) (by positivity)
          _ = (A * (((j : ℝ) + 1) / ((j : ℝ) + 2))) * (E j * (j.factorial : ℝ)) := by
            rw [hfactorial]
            field_simp
          _ ≤ (A * (((j : ℝ) + 1) / ((j : ℝ) + 2))) *
              (((N + 1).factorial : ℝ) * B ^ j) :=
            mul_le_mul_of_nonneg_left (ih j (by omega)) (by positivity)
          _ ≤ B ^ 2 * (((N + 1).factorial : ℝ) * B ^ j) :=
            mul_le_mul_of_nonneg_right hGain (by positivity)
          _ = ((N + 1).factorial : ℝ) * B ^ (j + 2) := by
            rw [pow_add]
            ring
  exact (le_div_iff₀ (by exact_mod_cast Nat.factorial_pos d)).2 (hScaled d)

/-- An explicit choice of exponential base for an arbitrary nonnegative numerator. -/
theorem factorial_bound_of_two_step_tail_explicit {E : ℕ → ℝ} {A : ℝ} (N : ℕ)
    (hA : 0 ≤ A) (hBound : ∀ d, E d ≤ 1)
    (hStep : ∀ d, N ≤ d + 2 → E (d + 2) ≤ A / ((d : ℝ) + 2) ^ 2 * E d)
    (d : ℕ) :
    E d ≤ ((N + 1).factorial : ℝ) * (A + 1) ^ d / (d.factorial : ℝ) :=
  factorial_bound_of_two_step_tail N hA (by linarith) (by nlinarith [sq_nonneg A])
    hBound hStep d

end InverseScattering
