module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Isolation of a tuned angular order in a radial shell band -/

public section

set_option autoImplicit false

namespace InverseScattering

open scoped BigOperators

private theorem distinct_nat_cast_abs_sub_ge_one {l l₀ : ℕ} (hne : l ≠ l₀) :
    1 ≤ |(l : ℝ) - (l₀ : ℝ)| := by
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h : (l : ℝ) + 1 ≤ l₀ := by exact_mod_cast Nat.succ_le_of_lt hlt
    rw [abs_of_nonpos (by linarith)]
    linarith
  · have h : (l₀ : ℝ) + 1 ≤ l := by exact_mod_cast Nat.succ_le_of_lt hgt
    rw [abs_of_nonneg (by linarith)]
    linarith

/-- When one angular order is within one quarter of the target index,
every other angular order is at least three quarters away. After squaring
the spectral profile this gives a gap proportional to the inverse radius. -/
theorem shell_band_model_gap {R α : ℝ} {l l₀ : ℕ} (hR : 0 < R) (hα : 0 < α)
    (hcenter : |(l₀ : ℝ) + 1 / 2 - R * α| ≤ 1 / 4) (hne : l ≠ l₀) :
    3 * α / (4 * R) ≤ |(((l : ℝ) + 1 / 2) / R) ^ 2 - α ^ 2| := by
  let u : ℝ := (l : ℝ) + 1 / 2
  let u₀ : ℝ := (l₀ : ℝ) + 1 / 2
  have hdiff : 1 ≤ |u - u₀| := by
    have heq : u - u₀ = (l : ℝ) - (l₀ : ℝ) := by dsimp [u, u₀]; ring
    rw [heq]
    exact distinct_nat_cast_abs_sub_ge_one hne
  have hquarter : 3 / 4 ≤ |u - R * α| := by
    have htri := abs_sub_le u (R * α) u₀
    rw [abs_sub_comm (R * α) u₀] at htri
    change |u₀ - R * α| ≤ 1 / 4 at hcenter
    linarith
  have hrate : (3 / 4 : ℝ) / R ≤ |u / R - α| := by
    have heq : u / R - α = (u - R * α) / R := by
      apply (eq_div_iff hR.ne').2
      rw [sub_mul, div_mul_cancel₀ _ hR.ne', mul_comm R α]
    rw [heq, abs_div, abs_of_pos hR]
    exact div_le_div_of_nonneg_right hquarter hR.le
  have hsum : α ≤ u / R + α := by
    have hu : 0 ≤ u := by dsimp [u]; positivity
    linarith [div_nonneg hu hR.le]
  have habs :
      |(u / R) ^ 2 - α ^ 2| = |u / R - α| * (u / R + α) := by
    rw [show (u / R) ^ 2 - α ^ 2 = (u / R - α) * (u / R + α) by ring,
      abs_mul, abs_of_nonneg (hα.le.trans hsum)]
  change 3 * α / (4 * R) ≤ |(u / R) ^ 2 - α ^ 2|
  rw [habs]
  calc
    3 * α / (4 * R) = ((3 / 4 : ℝ) / R) * α := by ring
    _ ≤ |u / R - α| * (u / R + α) :=
      mul_le_mul hrate hsum hα.le (abs_nonneg _)

/-- A bounded remainder in the radial-band approximation preserves an
explicit external gap. This uses the same baseline for the target and band. -/
theorem shell_band_gap_of_model_error {R α μ eigenvalue C : ℝ} {l l₀ : ℕ}
    (hR : 0 < R) (hα : 0 < α)
    (hcenter : |(l₀ : ℝ) + 1 / 2 - R * α| ≤ 1 / 4) (hne : l ≠ l₀)
    (herror : |eigenvalue - (μ + (((l : ℝ) + 1 / 2) / R) ^ 2)| ≤ C)
    (hC : C ≤ α / (4 * R)) :
    α / (2 * R) ≤ |eigenvalue - (μ + α ^ 2)| := by
  let E : ℝ := μ + (((l : ℝ) + 1 / 2) / R) ^ 2
  let T : ℝ := μ + α ^ 2
  have hm : 3 * α / (4 * R) ≤ |E - T| := by
    have heq : E - T = (((l : ℝ) + 1 / 2) / R) ^ 2 - α ^ 2 := by
      dsimp [E, T]
      ring
    rw [heq]
    exact shell_band_model_gap hR hα hcenter hne
  have htri := abs_sub_le E eigenvalue T
  rw [abs_sub_comm E eigenvalue] at htri
  change |eigenvalue - E| ≤ C at herror
  have hid : 3 * α / (4 * R) = α / (2 * R) + α / (4 * R) := by ring
  rw [hid] at hm
  change α / (2 * R) ≤ |eigenvalue - T|
  linarith

/-- The selected angular order inherits the smaller detuning rate when
the index error tends to zero and the radial-profile error is quadratic
in inverse radius. -/
theorem shell_band_center_detuning {R α ε μ eigenvalue C : ℝ} {l : ℕ}
    (hR : 0 < R) (hα : 0 ≤ α)
    (hcenter : |(l : ℝ) + 1 / 2 - R * α| ≤ ε)
    (herror : |eigenvalue - (μ + (((l : ℝ) + 1 / 2) / R) ^ 2)| ≤ C) :
    |eigenvalue - (μ + α ^ 2)| ≤ C + (ε / R) * (2 * α + ε / R) := by
  let u : ℝ := ((l : ℝ) + 1 / 2) / R
  have hu : 0 ≤ u := by dsimp [u]; positivity
  have hc : |u - α| ≤ ε / R := by
    have heq : u - α = ((l : ℝ) + 1 / 2 - R * α) / R := by
      apply (eq_div_iff hR.ne').2
      dsimp only [u]
      rw [sub_mul, div_mul_cancel₀ _ hR.ne', mul_comm R α]
    rw [heq, abs_div, abs_of_pos hR]
    exact div_le_div_of_nonneg_right hcenter hR.le
  have hsum : u + α ≤ 2 * α + ε / R := by
    linarith [(le_abs_self (u - α)).trans hc]
  have harith : |u ^ 2 - α ^ 2| ≤ (ε / R) * (2 * α + ε / R) := by
    rw [show u ^ 2 - α ^ 2 = (u - α) * (u + α) by ring,
      abs_mul, abs_of_nonneg (add_nonneg hu hα)]
    exact mul_le_mul hc hsum (add_nonneg hu hα) ((abs_nonneg _).trans hc)
  have heq : (μ + u ^ 2) - (μ + α ^ 2) = u ^ 2 - α ^ 2 := by ring
  change |eigenvalue - (μ + u ^ 2)| ≤ C at herror
  calc
    _ ≤ |eigenvalue - (μ + u ^ 2)| + |(μ + u ^ 2) - (μ + α ^ 2)| :=
      abs_sub_le _ _ _
    _ ≤ _ := by rw [heq]; exact add_le_add herror harith

/-- On any finite family of distinct nodes, the first `card ι` moments
determine the coefficient vector. -/
theorem finite_vandermonde_moments_eq_zero_iff {ι K : Type*} [Fintype ι]
    [CommRing K] [IsDomain K] {x c : ι → K} (hx : Function.Injective x) :
    (∀ j : Fin (Fintype.card ι), (∑ i : ι, c i * x i ^ (j : ℕ)) = 0) ↔ c = 0 := by
  constructor
  · intro hm
    let e := Fintype.equivFin ι
    have hc : (c ∘ e.symm) = 0 := by
      apply Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero (hx.comp e.symm.injective)
      intro j
      rw [← hm j]
      exact (Equiv.sum_comp e.symm (fun i => c i * x i ^ (j : ℕ)))
    ext i
    have hi := congrFun hc (e i)
    simpa only [Function.comp_apply, Equiv.symm_apply_apply, Pi.zero_apply] using hi
  · rintro rfl j
    simp

/-- The square nodes of distinct nonnegative radial indices are distinct.
Consequently the first `card ι` moments at these nodes eliminate every
possible coefficient of a relation among the angular speeds. -/
theorem shell_sq_moments_eq_zero {ι : Type*} [Fintype ι] {index : ι → ℕ}
    {c : ι → ℝ} (hi : Function.Injective index)
    (hm : ∀ j : Fin (Fintype.card ι), (∑ i : ι, c i * ((index i : ℝ) ^ 2) ^ (j : ℕ)) = 0) :
    c = 0 := by
  apply (finite_vandermonde_moments_eq_zero_iff
    (x := fun i => (index i : ℝ) ^ 2) (fun i j hij => hi ?_)).mp hm
  have heq : (index i : ℝ) = (index j : ℝ) :=
    (sq_eq_sq₀ (Nat.cast_nonneg _) (Nat.cast_nonneg _)).mp hij
  exact_mod_cast heq

end InverseScattering
