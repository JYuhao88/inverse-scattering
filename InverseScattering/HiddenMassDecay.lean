module

public import InverseScattering.ChamberThin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Coupled local extinction

The decay step for a root of the hidden mass is valid only while the
error of the local homogeneous replacement stays small. The error grows
at a different geometric rate. The first two lemmas close this loop.
The last lemma then rules out a fixed positive occupied volume.
-/

public section
open Filter Topology
set_option autoImplicit false

namespace InverseScattering

theorem hidden_error_step {n j : ℕ} {C D E B r x e f : ℝ}
    (hc : 0 ≤ C) (hd : 0 ≤ D) (hr : 0 ≤ r)
    (budget : C * B ^ n ≤ E * (1 - D * r ^ n))
    (hx : 0 ≤ x) (small : x ≤ B * r ^ j)
    (start : e ≤ E * (1 - (D * r ^ n) ^ j))
    (inc : f ≤ e + C * D ^ j * x ^ n) :
    f ≤ E * (1 - (D * r ^ n) ^ (j + 1)) := by
  have grow : C * D ^ j * x ^ n ≤ E * (1 - D * r ^ n) * (D * r ^ n) ^ j := by
    calc
      _ ≤ C * D ^ j * (B * r ^ j) ^ n :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hx small _)
          (mul_nonneg hc (pow_nonneg hd _))
      _ = C * B ^ n * (D * r ^ n) ^ j := by
        rw [mul_pow, mul_pow, ← pow_mul, Nat.mul_comm j n, pow_mul]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_right budget
        (pow_nonneg (mul_nonneg hd (pow_nonneg hr _)) _)
  rw [pow_succ]
  linarith only [inc, start, grow]

theorem hidden_coupled {n : ℕ} (hn : n ≠ 0) (a e : ℕ → ℝ)
    {A B C D E b r : ℝ} (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hD : 0 ≤ D) (hE : 0 ≤ E) (hb : 0 ≤ b) (hr : 0 ≤ r)
    (hbr : b * r = 1) (hsmall : A * B ≤ r ^ n)
    (budget : C * B ^ n ≤ E * (1 - D * r ^ n))
    (ha : ∀ j, 0 ≤ a j) (h₀ : a 0 ≤ B) (he : e 0 ≤ 0)
    (step : ∀ j : ℕ, e j ≤ E → a (j + 1) ^ n ≤ A * b ^ j * a j ^ (n + 1))
    (loss : ∀ j : ℕ, e (j + 1) ≤ e j + C * D ^ j * a j ^ n) :
    ∀ j, a j ≤ B * r ^ j ∧ e j ≤ E * (1 - (D * r ^ n) ^ j) := by
  intro j
  induction j with
  | zero => simpa using And.intro h₀ he
  | succ j ih =>
    have good : e j ≤ E := by
      have s := pow_nonneg (mul_nonneg hD (pow_nonneg hr n)) j
      linarith only [ih.2, mul_nonneg hE s]
    refine ⟨?_, hidden_error_step hC hD hr budget (ha j) ih.1 ih.2 (loss j)⟩
    have hcancel : b ^ j * r ^ j = 1 := by rw [← mul_pow, hbr, one_pow]
    apply le_of_pow_le_pow_left₀ hn (mul_nonneg hB (pow_nonneg hr _))
    calc
      _ ≤ A * b ^ j * a j ^ (n + 1) := step j good
      _ ≤ A * b ^ j * (B * r ^ j) ^ (n + 1) :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (ha j) ih.1 _)
          (mul_nonneg hA (pow_nonneg hb _))
      _ = (A * B) * (b ^ j * r ^ j) * (B * r ^ j) ^ n := by rw [pow_succ]; ring
      _ ≤ r ^ n * (B * r ^ j) ^ n := by
        rw [hcancel, mul_one]
        exact mul_le_mul_of_nonneg_right hsmall (pow_nonneg (mul_nonneg hB (pow_nonneg hr _)) _)
      _ = (B * r ^ (j + 1)) ^ n := by rw [← mul_pow, pow_succ]; ring

theorem hidden_volume_decay {a : ℕ → ℝ} {B r F q m : ℝ}
    (bound : ∀ j, a j ≤ B * r ^ j)
    (hf : 0 ≤ F) (hq : 0 ≤ q)
    (sub : ∀ j, m ≤ F * q ^ j * a j) :
    ∀ j : ℕ, m ≤ (F * B) * (q * r) ^ j := by
  intro j
  calc
    _ ≤ F * q ^ j * a j := sub j
    _ ≤ F * q ^ j * (B * r ^ j) :=
      mul_le_mul_of_nonneg_left (bound j) (mul_nonneg hf (pow_nonneg hq _))
    _ = _ := by rw [mul_pow]; ring

theorem hidden_extinction {n : ℕ} {a e : ℕ → ℝ} {B r D E F q m : ℝ}
    (bound : ∀ j : ℕ, a j ≤ B * r ^ j ∧ e j ≤ E * (1 - (D * r ^ n) ^ j))
    (hD : 0 ≤ D) (hE : 0 ≤ E) (hr : 0 ≤ r)
    (hf : 0 ≤ F) (hq : 0 ≤ q) (ratio : q * r < 1)
    (hm : 0 ≤ m) (sub : ∀ j, e j ≤ E → m ≤ F * q ^ j * a j) :
    m = 0 := by
  have small (j : ℕ) : e j ≤ E := by
    have s := pow_nonneg (mul_nonneg hD (pow_nonneg hr n)) j
    linarith only [(bound j).2, mul_nonneg hE s]
  have cap := hidden_volume_decay (fun j => (bound j).1) hf hq
    (fun j => sub j (small j))
  have ht : Tendsto (fun j : ℕ => F * B * (q * r) ^ j) atTop (𝓝 0) := by
    simpa only [mul_zero] using
      (tendsto_pow_atTop_nhds_zero_of_lt_one (mul_nonneg hq hr) ratio).const_mul (F * B)
  exact le_antisymm (le_of_tendsto_of_tendsto' tendsto_const_nhds ht cap) hm

end InverseScattering
