module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Angular energy outside resonant spherical modes -/

public section

open Finset
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- Charge every resonant mode to a different missing mode with sufficient weight.
The sets need only include the indices used by the charging map. -/
theorem shellAngular_weight_le_missing {ι : Type*} [DecidableEq ι]
    (resonant missing : Finset ι) (choose : ι → ι) (w : ι → ℝ) {C : ℝ}
    (hC : 0 ≤ C) (hw : ∀ i, 0 ≤ w i)
    (hChoose : ∀ i ∈ resonant, choose i ∈ missing)
    (hInject : Set.InjOn choose (resonant : Set ι))
    (hBound : ∀ i ∈ resonant, w i ≤ C * w (choose i)) :
    ∑ i ∈ resonant, w i ≤ C * ∑ j ∈ missing, w j := by
  calc
    ∑ i ∈ resonant, w i ≤ ∑ i ∈ resonant, C * w (choose i) := sum_le_sum hBound
    _ = C * ∑ i ∈ resonant, w (choose i) := by rw [Finset.mul_sum]
    _ = C * ∑ j ∈ resonant.image choose, w j := by
      rw [Finset.sum_image hInject]
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_left _ hC
      apply sum_le_sum_of_subset_of_nonneg
      · intro j hj
        obtain ⟨i, hi, rfl⟩ := mem_image.mp hj
        exact hChoose i hi
      · exact fun i _ _ => hw i

/-- At index zero charge upward; elsewhere charge to the preceding angular order. -/
def shellAngularNeighbor (j : ℕ) : ℕ := if j = 0 then 1 else j - 1

theorem shellAngularNeighbor_missing {S : Set ℕ}
    (hGap : ∀ i ∈ S, ∀ j ∈ S, i < j → i + 3 ≤ j) {i : ℕ} (hi : i ∈ S) :
    shellAngularNeighbor i ∉ S := by
  intro h
  by_cases hz : i = 0
  · subst i
    have := hGap 0 hi 1 (by simpa [shellAngularNeighbor] using h) (by decide)
    omega
  · simp [shellAngularNeighbor, hz] at h
    have := hGap (i - 1) h i hi (by omega)
    omega

theorem shellAngularNeighbor_injective {S : Set ℕ}
    (hGap : ∀ i ∈ S, ∀ j ∈ S, i < j → i + 3 ≤ j) :
    Set.InjOn shellAngularNeighbor S := by
  intro i hi j hj heq
  by_cases hzero : i = 0
  · subst i
    by_cases hj₀ : j = 0
    · exact hj₀.symm
    · have := hGap 0 hi j hj (by omega)
      simp [shellAngularNeighbor, hj₀] at heq
      omega
  · by_cases hj₀ : j = 0
    · subst j
      have := hGap 0 hj i hi (by omega)
      simp [shellAngularNeighbor, hzero] at heq
      omega
    · simp [shellAngularNeighbor, hzero, hj₀] at heq
      omega

/-- A factor three charging estimate leaves at least one fourth of the energy. -/
theorem shellAngular_quarter_energy {total kept lost : ℝ} (hsplit : total = kept + lost)
    (hcharge : kept ≤ 3 * lost) : total / 4 ≤ lost := by linarith

/-- The imaginary part of the degree-three Hankel envelope product factors
by the radius difference and by a polynomial in the gap and radius product. -/
theorem shellAngular_degree_three_cross (s t : ℝ) :
    (6 * t ^ 2 - 15) * (s ^ 3 - 15 * s) - (t ^ 3 - 15 * t) * (6 * s ^ 2 - 15) =
    3 * (s - t) * (2 * (s * t) ^ 2 + 15 * (s * t) + 75 - 5 * (t - s) ^ 2) := by
  ring

end InverseScattering
