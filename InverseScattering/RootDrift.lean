module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Bounded oscillation of increments confines selected heights to a tube. -/

public section
set_option autoImplicit false
namespace InverseScattering.RootDrift

theorem multiples (b : ℕ → ℝ) (C : ℝ) (hz : b 0 = 0)
    (hd : ∀ j m, |b (j + m) - b j - b m| ≤ C) (m n : ℕ) :
    |b (m * n) - (m : ℝ) * b n| ≤ (m : ℝ) * C := by
  induction m with
  | zero => simp [hz]
  | succ m ih =>
    rw [Nat.succ_mul, Nat.cast_succ]
    have h := abs_le.mp (hd (m * n) n)
    have t := abs_le.mp ih
    apply abs_le.mpr
    constructor <;> linarith

theorem slope (b : ℕ → ℝ) (C : ℝ) (hz : b 0 = 0)
    (hd : ∀ j m, |b (j + m) - b j - b m| ≤ C) :
    ∃ c : ℝ, ∀ n : ℕ, |b n - (n : ℝ) * c| ≤ C := by
  let S : Set ℝ := {r | ∃ n : ℕ, 0 < n ∧ r = (b n - C) / (n : ℝ)}
  have ne : S.Nonempty := ⟨_, 1, Nat.zero_lt_one, rfl⟩
  have ub (m : ℕ) (hm : 0 < m) : ∀ r ∈ S, r ≤ (b m + C) / (m : ℝ) := by
    rintro _ ⟨n, hn, rfl⟩
    have h := (abs_le.mp (multiples b C hz hd m n)).1
    have t := (abs_le.mp (multiples b C hz hd n m)).2
    rw [Nat.mul_comm n m] at t
    apply (div_le_div_iff₀ (by positivity : (0 : ℝ) < n) (by positivity : (0 : ℝ) < m)).mpr
    linarith
  have hb : BddAbove S := ⟨_, ub 1 Nat.zero_lt_one⟩
  refine ⟨sSup S, ?_⟩
  intro n
  by_cases hn : n = 0
  · subst n
    simpa [hz] using hd 0 0
  have hp := Nat.pos_of_ne_zero hn
  have hr : (0 : ℝ) < n := by positivity
  have h := (le_div_iff₀ hr).mp (csSup_le ne (ub n hp))
  have t := (div_le_iff₀ hr).mp (le_csSup hb (show (b n - C) / (n : ℝ) ∈ S from ⟨n, hp, rfl⟩))
  apply abs_le.mpr
  constructor <;> linarith

end InverseScattering.RootDrift
