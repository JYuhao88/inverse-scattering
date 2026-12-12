module

public import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Ring

/-! # Extinction in a region of vanishing volume density

In the application a(j)^n is a rescaled supremum at the j-th radius.
The submean inequality and the Taylor sublevel bound supply the recurrence.
-/

public section
open Filter Topology
set_option autoImplicit false

namespace InverseScattering

/-- Dyadic iteration at an arbitrary finite order n.
The factors b and r are reciprocal, typically 8 and 1/8. -/
theorem chamberThin_geometric {n : ℕ} (hn : n ≠ 0) (a : ℕ → ℝ)
    {A B b r : ℝ} (hA : 0 ≤ A) (hB : 0 ≤ B) (hb : 0 ≤ b) (hr : 0 ≤ r)
    (hbr : b * r = 1) (hsmall : A * B ≤ r ^ n)
    (ha : ∀ j, 0 ≤ a j) (h₀ : a 0 ≤ B)
    (hstep : ∀ j : ℕ, a (j+1) ^ n ≤ A * b ^ j * a j ^ (n+1)) :
    ∀ j : ℕ, a j ≤ B * r ^ j := by
  intro j
  induction j with
  | zero => simpa using h₀
  | succ j ih =>
    have hcancel : b ^ j * r ^ j = 1 := by rw [← mul_pow, hbr, one_pow]
    apply le_of_pow_le_pow_left₀ hn (mul_nonneg hB (pow_nonneg hr _))
    calc
      a (j+1) ^ n ≤ A * b ^ j * a j ^ (n+1) := hstep j
      _ ≤ A * b ^ j * (B * r ^ j) ^ (n+1) :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (ha j) ih _) (mul_nonneg hA (pow_nonneg hb _))
      _ = (A * B) * (b ^ j * r ^ j) * (B * r ^ j) ^ n := by rw [pow_succ]; ring
      _ ≤ r ^ n * (B * r ^ j) ^ n := by
        rw [hcancel, mul_one]
        exact mul_le_mul_of_nonneg_right hsmall (pow_nonneg (mul_nonneg hB (pow_nonneg hr _)) _)
      _ = (B * r ^ (j+1)) ^ n := by rw [← mul_pow, pow_succ]; ring

/-- A common lower bound from the limiting inner ball has to vanish. -/
theorem chamberThin_extinction {n : ℕ} (hn : n ≠ 0) (a : ℕ → ℝ)
    {A B b r : ℝ} (hA : 0 ≤ A) (hB : 0 ≤ B) (hb : 0 ≤ b) (hr : 0 ≤ r)
    (hr1 : r < 1) (hbr : b * r = 1) (hsmall : A * B ≤ r ^ n)
    (ha : ∀ j, 0 ≤ a j) (h₀ : a 0 ≤ B)
    (hstep : ∀ j : ℕ, a (j+1) ^ n ≤ A * b ^ j * a j ^ (n+1))
    {m : ℝ} (hm : 0 ≤ m) (hl : ∀ j, m ≤ a j) :
    m = 0 := by
  have h := chamberThin_geometric hn a hA hB hb hr hbr hsmall ha h₀ hstep
  have ht : Tendsto (fun j : ℕ => B * r ^ j) atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_pow_atTop_nhds_zero_of_lt_one hr hr1).const_mul B
  exact le_antisymm (le_of_tendsto_of_tendsto' tendsto_const_nhds ht
    (fun j => (hl j).trans (h j))) hm

end InverseScattering
