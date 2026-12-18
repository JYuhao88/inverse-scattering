module

public import InverseScattering.AdaptiveSign
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Costs of crossing levels in an exceptional set

The lower bound on total length and the trace estimates are analytic inputs.
The weight in the first theorem is the square root of the moment weight.
-/

public section

set_option autoImplicit false
namespace InverseScattering.PocketVolume

theorem weightedCost {ι : Type*} (s : Finset ι) (w l : ι → ℝ) (t : ℝ)
    (ht : 0 ≤ t) (hw : ∀ i ∈ s, 0 < w i) (hl : ∀ i ∈ s, 0 ≤ l i) :
    3 * t^2 * (∑ i ∈ s, l i) ≤
      (∑ i ∈ s, (w i)^2 * (l i)^3) + 2 * t^3 * (∑ i ∈ s, (w i)⁻¹) := by
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i hi
  have hp := hw i hi
  have hc := AdaptiveSign.tangent (w i * l i) t (mul_nonneg hp.le (hl i hi)) ht
  apply le_of_mul_le_mul_left _ hp
  rw [mul_add, mul_left_comm (w i) (2 * t^3), mul_inv_cancel₀ hp.ne', mul_one]
  linarith only [hc]

/-- Every traversal of length at least b costs at least b^3 / S^2,
where S is the sum of reciprocal square roots of the moment weights. -/
theorem crossingCost {ι : Type*} (s : Finset ι) (w l : ι → ℝ) (b S : ℝ)
    (hb : 0 ≤ b) (hS : 0 < S)
    (hw : ∀ i ∈ s, 0 < w i) (hl : ∀ i ∈ s, 0 ≤ l i)
    (hlen : b ≤ ∑ i ∈ s, l i) (hsum : (∑ i ∈ s, (w i)⁻¹) ≤ S) :
    b^3 ≤ S^2 * (∑ i ∈ s, (w i)^2 * (l i)^3) := by
  let t := b / S
  have ht : 0 ≤ t := div_nonneg hb hS.le
  have he : t * S = b := div_mul_cancel₀ _ hS.ne'
  have h1 := weightedCost s w l t ht hw hl
  have h2 := mul_le_mul_of_nonneg_left hlen (show 0 ≤ 3 * t^2 by positivity)
  have h3 := mul_le_mul_of_nonneg_left hsum (show 0 ≤ 2 * t^3 by positivity)
  rw [← he] at h2 ⊢
  have h4 : t^3 * S ≤ ∑ i ∈ s, (w i)^2 * (l i)^3 := by
    linarith only [h1, h2, h3]
  calc
    _ = S^2 * (t^3 * S) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h4 (sq_nonneg S)

/-- Absorb a small trace error before squaring. The variables x and y
represent the square roots of the energy and the weighted volume. -/
theorem traceCharge (x y c C err : ℝ) (hx : 0 < x) (hc : 0 ≤ c)
    (hsmall : 2 * err ≤ c * x^2)
    (htrace : c * x^2 ≤ err + C * x * y) :
    c^2 * x^2 ≤ 4 * C^2 * y^2 := by
  have h : c * x ≤ 2 * C * y := by
    apply le_of_mul_le_mul_left _ hx
    linarith only [hsmall, htrace]
  have hp := mul_nonneg hc hx.le
  nlinarith only [mul_self_le_mul_self hp h]

end InverseScattering.PocketVolume
