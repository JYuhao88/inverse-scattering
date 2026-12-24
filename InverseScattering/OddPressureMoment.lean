module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Odd moments for the simultaneous boundary tests in round 1522.
The input consists of positive log-convex moments with no factorial bound. -/
public section
set_option autoImplicit false
namespace InverseScattering.OddPressureMoment
noncomputable section

def weight (b : ℝ) (n : ℕ) : ℝ := b^n * (n.factorial : ℝ)

theorem weightPos {b : ℝ} (hb : 0 < b) (n : ℕ) : 0 < weight b n := by
  unfold weight
  have h : 0 < n.factorial := Nat.factorial_pos n
  positivity

theorem weightSucc (b : ℝ) (n : ℕ) :
    weight b (n+1) = b * ((n : ℝ) + 1) * weight b n := by
  simp only [weight, pow_succ, Nat.factorial_succ, Nat.cast_mul, Nat.cast_add,
    Nat.cast_one]
  ring

theorem finitePrefix (p : ℕ → ℝ) {b : ℝ} (hb : 0 < b) (N : ℕ) :
    ∃ A : ℝ, 1 ≤ A ∧ ∀ n ≤ N, p n ≤ A * weight b n := by
  induction N with
  | zero =>
    refine ⟨max 1 (p 0), le_max_left _ _, ?_⟩
    intro n hn
    have he : n = 0 := by omega
    rw [he]
    simp [weight]
  | succ N ih =>
    obtain ⟨A,hA,ha⟩ := ih
    let B := max A (p (N+1) / weight b (N+1))
    have hab : A ≤ B := le_max_left _ _
    refine ⟨B,hA.trans hab,?_⟩
    intro n hn
    by_cases h : n ≤ N
    · exact (ha n h).trans (mul_le_mul_of_nonneg_right hab (weightPos hb n).le)
    · have he : n = N+1 := by omega
      rw [he]
      exact (div_le_iff₀ (weightPos hb (N+1))).mp (le_max_right _ _)

theorem oddEscape (p : ℕ → ℝ) (hp : ∀ n, 0 < p n)
    (hlc : ∀ n, p (n+1)^2 ≤ p n * p (n+2))
    (hfast : ∀ A b : ℝ, 1 ≤ A → 0 < b → ∃ n, A * weight b n < p n)
    {c : ℝ} (hc : 0 < c) (N : ℕ) :
    ∃ n : ℕ, N < n+1 ∧ (n+1) % 2 = 1 ∧
          weight c (n+1) < p (n+1) ∧
          c * ((n : ℝ)+1) * p n < p (n+1) := by
  classical
  have hb : 0 < 2*c := by positivity
  obtain ⟨A,hA,ha⟩ := finitePrefix p hb N
  have hs := hfast A (2*c) hA hb
  obtain ⟨n,he⟩ : ∃ n, Nat.find hs = n+1 := by
    have hn : Nat.find hs ≠ 0 := by
      intro h
      exact not_lt_of_ge (ha (Nat.find hs) (by omega)) (Nat.find_spec hs)
    exact ⟨Nat.find hs - 1, by omega⟩
  have hbig := Nat.find_spec hs
  rw [he] at hbig
  have hN : N < n+1 := by
    by_contra! h
    exact not_lt_of_ge (ha (n+1) h) hbig
  have hsmall : p n ≤ A * weight (2*c) n :=
    le_of_not_gt (Nat.find_min hs (show n < Nat.find hs by omega))
  have hratio : 2*c * ((n : ℝ)+1) * p n < p (n+1) := by
    calc
      _ ≤ 2*c * ((n : ℝ)+1) * (A * weight (2*c) n) :=
        mul_le_mul_of_nonneg_left hsmall (by positivity)
      _ = A * weight (2*c) (n+1) := by rw [weightSucc]; ring
      _ < _ := hbig
  have hsize : weight c (n+1) < p (n+1) := by
    calc
      _ ≤ weight (2*c) (n+1) :=
        mul_le_mul_of_nonneg_right
          (pow_le_pow_left₀ hc.le (by linarith) (n+1)) (by positivity)
      _ ≤ A * weight (2*c) (n+1) := le_mul_of_one_le_left (weightPos hb _).le hA
      _ < _ := hbig
  by_cases hodd : (n+1) % 2 = 1
  · refine ⟨n,hN,hodd,hsize,?_⟩
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (show c ≤ 2*c by linarith) (by positivity))
        (hp n).le) hratio
  · have hnext : 2*c * ((n : ℝ)+1) * p (n+1) < p (n+2) := by
      apply lt_of_mul_lt_mul_left _ (hp n).le
      calc
        _ = (2*c * ((n : ℝ)+1) * p n) * p (n+1) := by ring
        _ < p (n+1)^2 := by rw [sq]; exact mul_lt_mul_of_pos_right hratio (hp _)
        _ ≤ _ := hlc n
    have hcoeff : c * (((n+1 : ℕ) : ℝ)+1) ≤ 2*c * ((n : ℝ)+1) := by
      rw [Nat.cast_add, Nat.cast_one]
      nlinarith [mul_nonneg hc.le (Nat.cast_nonneg (α := ℝ) n)]
    have hstep := lt_of_le_of_lt (mul_le_mul_of_nonneg_right hcoeff (hp (n+1)).le) hnext
    refine ⟨n+1,by omega,by omega,?_,hstep⟩
    rw [weightSucc c (n+1)]
    exact lt_trans (mul_lt_mul_of_pos_left hsize (by positivity)) hstep

end
end InverseScattering.OddPressureMoment
