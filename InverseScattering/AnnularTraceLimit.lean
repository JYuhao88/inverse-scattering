module

public import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Dyadic annulus bounds and the mass in a shrinking ball -/

public section

open Filter
open scoped Topology

namespace InverseScattering

/-- Finite telescope from radius index `j` through the next `N` annuli. -/
theorem dyadic_annular_mass_sub_le {m : ℕ → ℝ} {ε : ℝ}
    (h : ∀ n, m n - m (n + 1) ≤ ε * (1 / 4 : ℝ) ^ n) (j N : ℕ) :
    m j - m (j + N) ≤ (4 / 3 : ℝ) * ε * (1 / 4 : ℝ) ^ j *
      (1 - (1 / 4 : ℝ) ^ N) := by
  induction N with
  | zero => simp
  | succ N hN =>
    calc
      m j - m (j + (N + 1)) =
          (m j - m (j + N)) + (m (j + N) - m (j + N + 1)) := by
            rw [Nat.add_assoc]
            ring
      _ ≤ (4 / 3 : ℝ) * ε * (1 / 4 : ℝ) ^ j * (1 - (1 / 4 : ℝ) ^ N) +
            ε * (1 / 4 : ℝ) ^ (j + N) := add_le_add hN (h (j + N))
      _ = _ := by rw [pow_add, pow_succ]; ring

/-- At a nonatom the mass of the shrinking balls tends to zero. An upper bound on
the dyadic annulus masses then controls every ball, with the geometric factor `4/3`. -/
theorem dyadic_annular_mass_le {m : ℕ → ℝ} {ε : ℝ}
    (hm : Tendsto m atTop (𝓝 0))
    (h : ∀ n, m n - m (n + 1) ≤ ε * (1 / 4 : ℝ) ^ n) (j : ℕ) :
    m j ≤ (4 / 3 : ℝ) * ε * (1 / 4 : ℝ) ^ j := by
  have hshift : Tendsto (fun n : ℕ => m (j + n)) atTop (𝓝 0) := by
    simpa only [Function.comp_def, add_comm j] using hm.comp (tendsto_add_atTop_nat j)
  have hpow : Tendsto (fun n : ℕ => (1 / 4 : ℝ) ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_abs_lt_one (by norm_num)
  have hleft : Tendsto (fun n : ℕ => m j - m (j + n)) atTop (𝓝 (m j)) := by
    simpa only [sub_zero] using tendsto_const_nhds.sub hshift
  have hright : Tendsto
      (fun n : ℕ => (4 / 3 : ℝ) * ε * (1 / 4 : ℝ) ^ j * (1 - (1 / 4 : ℝ) ^ n))
      atTop (𝓝 ((4 / 3 : ℝ) * ε * (1 / 4 : ℝ) ^ j)) := by
    simpa only [sub_zero, mul_one] using
      (tendsto_const_nhds (x := (4 / 3 : ℝ) * ε * (1 / 4 : ℝ) ^ j)).mul
        ((tendsto_const_nhds (x := (1 : ℝ))).sub hpow)
  exact le_of_tendsto_of_tendsto' hleft hright (dyadic_annular_mass_sub_le h j)

/-- Whole-ball mass bound at the original radius. -/
theorem dyadic_annular_mass_zero_le {m : ℕ → ℝ} {ε : ℝ}
    (hm : Tendsto m atTop (𝓝 0))
    (h : ∀ n, m n - m (n + 1) ≤ ε * (1 / 4 : ℝ) ^ n) :
    m 0 ≤ (4 / 3 : ℝ) * ε := by
  simpa only [pow_zero, mul_one] using dyadic_annular_mass_le hm h 0

end InverseScattering
