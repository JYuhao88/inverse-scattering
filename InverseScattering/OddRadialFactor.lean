module

public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! The three-dimensional radial factor on a homogeneous polyharmonic chain.
The analytic input is the one-step commutator and the chain of Laplacians. -/

public section
set_option autoImplicit false
namespace InverseScattering.OddRadialFactor

variable {M : Type*} [AddCommGroup M] [Module ℝ M]
variable (L R : M →ₗ[ℝ] M) (u : ℕ → M) (b : ℤ)

def coeff (b : ℤ) (n : ℕ) : ℝ :=
  2 * ((n : ℝ) + 1) * (2 * (b : ℝ) + 3 - 2 * n)

theorem coeff_ne_zero (n : ℕ) : coeff b n ≠ 0 := by
  have ho : 2 * b + 3 - 2 * (n : ℤ) ≠ 0 := by omega
  have hr : 2 * (b : ℝ) + 3 - 2 * (n : ℝ) ≠ 0 := by exact_mod_cast ho
  have hn : (n : ℝ) + 1 ≠ 0 := (add_pos_of_nonneg_of_pos (Nat.cast_nonneg n) zero_lt_one).ne'
  exact mul_ne_zero (mul_ne_zero (by norm_num) hn) hr

theorem commute_iterate
    (step : ∀ n, L (u n) = u (n + 1))
    (comm : ∀ n, L (R (u n)) = R (u (n + 1)) +
      (4 * ((b : ℝ) - 2 * n) + 6) • u n) (n : ℕ) :
    L^[n + 1] (R (u 0)) = R (u (n + 1)) + coeff b n • u n := by
  induction n with
  | zero =>
    rw [Function.iterate_one, comm]
    have h : 4 * ((b : ℝ) - 2 * (0 : ℕ)) + 6 = coeff b 0 := by
      unfold coeff
      push_cast
      ring
    rw [h]
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, map_add, map_smul, comm, step,
      add_assoc, ← add_smul]
    have h : 4 * ((b : ℝ) - 2 * ((n + 1 : ℕ) : ℝ)) + 6 + coeff b n =
        coeff b (n + 1) := by
      unfold coeff
      push_cast
      ring
    rw [h]

/-- A nonzero last term in the chain precludes annihilation by the radial factor. -/
theorem radial_nonzero
    (step : ∀ n, L (u n) = u (n + 1))
    (comm : ∀ n, L (R (u n)) = R (u (n + 1)) +
      (4 * ((b : ℝ) - 2 * n) + 6) • u n) (n : ℕ)
    (last : u n ≠ 0) (stop : u (n + 1) = 0) : R (u 0) ≠ 0 := by
  intro h
  have eq := commute_iterate L R u b step comm n
  rw [h, stop, map_zero, zero_add] at eq
  have hz : ∀ k : ℕ, L^[k] (0 : M) = 0 := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => rw [Function.iterate_succ_apply', ih, map_zero]
  rw [hz] at eq
  exact (smul_ne_zero (coeff_ne_zero b n) last) eq.symm

end InverseScattering.OddRadialFactor
