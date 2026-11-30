module

public import InverseScattering.SphericalRayBounds
import Mathlib.Tactic.FieldSimp

/-! # Signed-mode margin for the odd equatorial derivative -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The odd equatorial derivative carries a squared radius ratio. A bound
on the sum of the order-specific negative-mode losses gives a positive
margin, including arbitrarily close to the inner wall. -/
theorem spherical_odd_ray_margin_of_mode_bounds (N : Finset ℕ)
    {b t : ℝ} (hb : 0 < b) (hbt : b < t)
    {w q Γ : ℕ → ℝ} {P H : ℂ}
    (hw : ∀ j, 0 ≤ w j) (hq : ∀ j ∈ N, 0 ≤ q j)
    (hm : HasSum w (1 + ∑ j ∈ N, q j))
    (hP : HasSum (fun j => (w j : ℂ) * sphericalTransfer j b t) P)
    (hH : (t : ℂ) ^ 2 * H = (t : ℂ) ^ 2 - (b : ℂ) ^ 2 *
      (P - ∑ j ∈ N, (q j : ℂ) * sphericalTransfer j b t))
    (hLoss : ∀ j ∈ N, 1 - (sphericalTransfer j b t).re ≤ (t - b) * Γ j)
    (hBudget : b * (∑ j ∈ N, q j * Γ j) ≤ 39 / 20) :
    (1 - b / t) / 20 ≤ H.re := by
  have hRay := equatorial_ray_real_lower_bound N (b := b ^ 2) (t := t ^ 2)
    (sq_nonneg b) hw (fun j => norm_normalized_outgoingSphericalHankel_le_one j hb hbt.le)
    hm hP (by exact_mod_cast hH)
  have hSum : (∑ j ∈ N, q j * (1 - (sphericalTransfer j b t).re)) ≤
      (∑ j ∈ N, q j * Γ j) * (t - b) := by
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun j hj => ?_
    have := mul_le_mul_of_nonneg_left (hLoss j hj) (hq j hj)
    linarith only [this, show q j * ((t - b) * Γ j) = q j * Γ j * (t - b) by ring]
  have hScaled := mul_le_mul_of_nonneg_left hSum (sq_nonneg b)
  have hB := mul_le_mul_of_nonneg_right hBudget (mul_nonneg hb.le (sub_nonneg.mpr hbt.le))
  have ht := hb.trans hbt
  have ht2 : 0 < t ^ 2 := by positivity
  apply (le_of_mul_le_mul_left (a := t ^ 2) _ ht2)
  have hRatio : t ^ 2 * ((1 - b / t) / 20) = (t - b) * (t / 20) := by
    field_simp [ht.ne']
  rw [hRatio]
  have hGap := mul_nonneg (sub_nonneg.mpr hbt.le)
    (show 0 ≤ (19 / 20 : ℝ) * (t - b) by positivity)
  nlinarith only [hRay, hScaled, hB, hGap]

/-- A lower sample bound for a Bessel coefficient and an upper sample bound
for its loss weight give the corresponding upper bound on one frequency cell. -/
theorem negativeMode_weightedLoss_le_of_cell_bounds
    {c j lower ε Γ Γ₀ : ℝ} (hc : 0 ≤ c) (hΓ : 0 ≤ Γ)
    (hj : lower - ε ≤ j) (hΓ₀ : Γ ≤ Γ₀) :
    c * max 0 (-j) * Γ ≤ c * max 0 (-lower + ε) * Γ₀ := by
  have hNeg : max 0 (-j) ≤ max 0 (-lower + ε) :=
    max_le_max_left 0 (by linarith)
  calc
    _ ≤ c * max 0 (-lower + ε) * Γ :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hNeg hc) hΓ
    _ ≤ _ := mul_le_mul_of_nonneg_left hΓ₀ (mul_nonneg hc (le_max_left _ _))

end InverseScattering
