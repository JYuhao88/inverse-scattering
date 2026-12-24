module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! Real finite differences used to reject a nonzero constant reflection
order at grazing incidence. No assumptions on solutions of the PDE here. -/
public section
set_option autoImplicit false
namespace InverseScattering.GrazingPhase

def diff (f : ℝ → ℝ) : ℕ → ℝ → ℝ
  | 0, x => f x
  | n+1, x => diff f n x - diff f n (x+1)

noncomputable def response (x : ℝ) := 1/x

theorem ratio (n : ℕ) (x : ℝ) (hx : 0 < x) :
    diff response n (x+1) = x/(x+(n:ℝ)+1) * diff response n x := by
  induction n generalizing x with
  | zero =>
    simp only [diff, response, Nat.cast_zero, add_zero]
    field_simp
  | succ n ih =>
    have h := ih x hx
    have h' := ih (x+1) (by linarith)
    simp only [diff, h', h, Nat.cast_succ]
    field_simp
    ring

theorem positive (n : ℕ) (x : ℝ) (hx : 0 < x) :
    0 < diff response n x := by
  induction n with
  | zero => simp only [diff, response]; positivity
  | succ n ih =>
    rw [diff, ratio n x hx, ← one_sub_mul]
    apply mul_pos _ ih
    have h : x / (x+(n:ℝ)+1) < 1 := by
      rw [div_lt_iff₀ (by positivity : 0 < x+(n:ℝ)+1)]
      linarith [Nat.cast_nonneg (α := ℝ) n]
    exact sub_pos.mpr h

theorem error_bound (f : ℝ → ℝ) (m δ x : ℝ) (n : ℕ)
    (h : ∀ j : ℕ, j ≤ n → |f (x+j) - m * response (x+j)| ≤ δ) :
    |diff f n x - m * diff response n x| ≤ 2^n * δ := by
  induction n generalizing x with
  | zero =>
    simpa [diff] using h 0 (le_refl 0)
  | succ n ih =>
    have a := ih x (fun j hj => h j (Nat.le.step hj))
    have b := ih (x+1) (by
      intro j hj
      have u := h (j+1) (Nat.succ_le_succ hj)
      rw [Nat.cast_succ, show x + ((j:ℝ)+1) = x+1+j by ring] at u
      exact u)
    rw [diff, diff, mul_sub, sub_sub_sub_comm, pow_succ]
    exact (abs_sub _ _).trans ((add_le_add a b).trans (le_of_eq (by ring)))

end InverseScattering.GrazingPhase
